const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Services = require("@s/services")
const Tasks = require("@s/core/tasks")
const Integrations = require("@s/integrations")
const Locale = require("@s/locale/ru")
const Format = require("@s/utils/format")

const HttpService = Services.HttpService
const Player = Services.LocalPlayer

const timers: { [number]: number? } = {}

const function is_enabled(): boolean
	return StateConfig.extras_webhook_enabled == true
end

const function get_url(): string?
	const url = StateConfig.extras_webhook_url
	if type(url) == "string" then
		const trimmed = string.match(url, "^%s*(.-)%s*$")
		if trimmed and trimmed ~= "" and (string.find(trimmed, "discord.com/api/webhooks", 1, true) or string.find(trimmed, "discordapp.com/api/webhooks", 1, true)) then
			return trimmed
		end
	end
	return nil
end

const function build_stats_text(): string
	const snapshot = (State :: any).Stats
	const lines = {}

	if type(snapshot) == "table" then
		table.insert(lines, `Аптайм: {Format.FormatTime(snapshot.Uptime or 0)}`)
		table.insert(lines, `Мёд за сессию: {Format.FormatNum(snapshot.SessionHoney or 0)}`)
		table.insert(lines, `Мёд в час: {Format.FormatNum(snapshot.HoneyPerHour or 0)}`)
		table.insert(lines, `Снежинки: {snapshot.Snowflakes or 0}`)
		table.insert(lines, `Жала: {snapshot.Stingers or 0}`)
		table.insert(lines, `Осколки рун: {snapshot.RuneShards or 0}`)
	end

	table.insert(lines, `Поле: {State.FarmingFieldName or State.FieldName or "—"}`)

	const ok, backpack = pcall(function()
		const stats = Player.CoreStats
		const capacity = stats.Capacity.Value
		if capacity > 0 then
			return `{math.floor(stats.Pollen.Value / capacity * 100)}%`
		end
		return "—"
	end)
	table.insert(lines, `Рюкзак: {if ok then backpack else "—"}`)

	return table.concat(lines, "\n")
end

const function send(title: string, description: string, color: number?): (boolean, string?)
	const url = get_url()
	if not url then
		return false, "URL вебхука не указан или неверный"
	end

	const payload = {
		username = "Atlas 1.3 RU",
		embeds = {
			{
				title = Locale.t(title),
				description = description,
				color = color or 0x46B9FF,
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			},
		},
	}

	const ok, body = pcall(function()
		return HttpService:JSONEncode(payload)
	end)
	if not ok then
		return false, "Не удалось собрать JSON"
	end

	const res = Integrations.Req({
		Url = url,
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = body,
	}, "Webhook")

	if res ~= nil then
		return true, nil
	end

	-- Fallback for executors where Integrations request helper is unavailable.
	const fallback_ok, fallback = pcall(function()
		const request_fn = request or http_request
		return request_fn({
			Url = url,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = body,
		})
	end)

	if fallback_ok and fallback and fallback.Success and (fallback.StatusCode == 200 or fallback.StatusCode == 204) then
		return true, nil
	end

	return false, "Discord не принял сообщение"
end

const function notify_result(ok: boolean, message: string?)
	const notify = State.Notify
	if not notify then
		return
	end
	pcall(notify, "Discord Webhook", message or (if ok then "Отправлено" else "Ошибка отправки"), {
		Type = if ok then "success" else "error",
	})
end

const function Event(title: string, text: string, color: number?)
	if not is_enabled() or StateConfig.extras_webhook_events ~= true then
		return
	end
	if not get_url() then
		return
	end
	task.spawn(function()
		pcall(send, title, text, color)
	end)
end

const function schedule(interval: number, enabled: boolean)
	if enabled then
		timers[interval] = os.clock() + interval * 60
	else
		timers[interval] = nil
	end
end

const function Start()
	const intervals = {
		{ id = "extras_webhook_15", interval = 15 },
		{ id = "extras_webhook_30", interval = 30 },
		{ id = "extras_webhook_60", interval = 60 },
	}

	for _, entry in intervals do
		const enabled = StateConfig[entry.id] == true
		schedule(entry.interval, enabled)

		Config.Subscribe(entry.id, function(value)
			schedule(entry.interval, value == true)
		end)
	end

	Config.OnChange("extras_webhook_test", function()
		task.spawn(function()
			const ok, err = send("Atlas 1.3 RU — тест", build_stats_text())
			notify_result(ok, if ok then "Тестовое сообщение отправлено" else err)
		end)
	end)

	Config.Subscribe("extras_webhook_enabled", function(value)
		if value ~= true then
			for interval in timers do
				timers[interval] = nil
			end
		end
	end)

	Tasks.Add("extras_webhook", function()
		while State.Active do
			const ok, err = pcall(function()
				if not is_enabled() or not get_url() then
					return
				end

				const now = os.clock()
				for interval, due in timers do
					if due and now >= due then
						timers[interval] = now + interval * 60
						task.spawn(function()
							const sent, send_err = send(`Отчёт за {interval} мин`, build_stats_text())
							if not sent and send_err then
								warn(`[Atlas 1.3 RU] webhook: {send_err}`)
							end
						end)
					end
				end
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] webhook loop: {err}`)
			end
			task.wait(1)
		end
	end)
end

return {
	Start = Start,
	Send = send,
	Event = Event,
}
