const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Services = require("@s/services")
const Tasks = require("@s/core/tasks")
const Remotes = require("@s/remotes")
const Items = require("@s/listeners/state").Items
const Format = require("@s/utils/format")
const Locale = require("@s/locale/ru")

const Player = Services.LocalPlayer
const RunService = Services.RunService

type Snapshot = {
	Uptime: number,
	ServerUptime: number,
	SessionHoney: number,
	HoneyPerHour: number,
	Snowflakes: number,
	Stingers: number,
	RuneShards: number,
}

local started_at = os.clock()
local started_server = workspace:GetServerTimeNow()
local base_honey = 0
local snowflakes = 0
local stingers = 0
local rune_shards = 0
local last_snowflake_time: number? = nil
local last_stinger_time: number? = nil
local last_rune_event: any = nil
local last_rune_started: number? = nil

const function read_honey(): number
	const ok, value = pcall(function()
		return Player.CoreStats.Honey.Value
	end)
	return if ok and type(value) == "number" then value else 0
end

const function read_cache_times()
	const ok, times = pcall(function()
		const cache = Remotes.Cache()
		return cache and cache.PlayerActiveTimes
	end)
	return if ok and type(times) == "table" then times else nil
end

const function server_uptime(): number
	const ok, value = pcall(function()
		const srv = workspace:FindFirstChild("ServerTime")
		if srv and srv:IsA("ValueBase") then
			const t = tonumber(srv.Value)
			if t then
				const now = workspace:GetServerTimeNow()
				const diff = now - t
				if diff >= 0 and diff < 86400 * 7 then
					return diff
				end
			end
		end
		return nil
	end)
	if ok and type(value) == "number" then
		return value
	end
	return math.max(0, workspace:GetServerTimeNow() - started_server)
end

const function refresh_counters()
	const times = read_cache_times()
	if times then
		const sf = times.Snowflake
		if type(sf) == "number" then
			if last_snowflake_time and sf ~= last_snowflake_time then
				snowflakes += 1
			end
			last_snowflake_time = sf
		end

		const st = times.Stinger
		if type(st) == "number" then
			if last_stinger_time and st ~= last_stinger_time then
				stingers += 1
			end
			last_stinger_time = st
		end
	end

	const event = Items.RuneEvent
	if event and type(event) == "table" then
		const started = event.StartedAt
		if event ~= last_rune_event or started ~= last_rune_started then
			last_rune_event = event
			last_rune_started = started
			const action = type(event.Action) == "string" and event.Action or ""
			const name = type(event.Name) == "string" and event.Name or ""
			if
				action == "Activated"
				or string.find(string.lower(name), "activated", 1, true)
				or action == "Press"
			then
				rune_shards += 1
			end
		end
	end
end

const function snapshot(): Snapshot
	const now = os.clock()
	const uptime = math.max(0, now - started_at)
	const honey = math.max(0, read_honey() - base_honey)
	const per_hour = if uptime > 1 then honey / (uptime / 3600) else 0

	return {
		Uptime = uptime,
		ServerUptime = server_uptime(),
		SessionHoney = honey,
		HoneyPerHour = per_hour,
		Snowflakes = snowflakes,
		Stingers = stingers,
		RuneShards = rune_shards,
	}
end

const function set_label(id: string, text: string)
	const update = Config.GetUpdateEvent(id)
	if update then
		pcall(update, text)
	end
end

const function push_labels(data: Snapshot)
	set_label("uptime", `Аптайм: {Format.FormatTime(data.Uptime)}`)
	set_label("server_uptime", `Аптайм сервера: {Format.FormatTime(data.ServerUptime)}`)
	set_label("session_honey", `Мёд за сессию: {Format.FormatNum(data.SessionHoney)}`)
	set_label("honey_per_hour", `Мёд в час: {Format.FormatNum(data.HoneyPerHour)}`)
	set_label("snowflakes_count", `Снежинки: {data.Snowflakes}`)
	set_label("stingers_count", `Жала: {data.Stingers}`)
	set_label("rune_shards_count", `Осколки рун: {data.RuneShards}`)
end

const function reset()
	started_at = os.clock()
	started_server = workspace:GetServerTimeNow()
	base_honey = read_honey()
	snowflakes = 0
	stingers = 0
	rune_shards = 0

	const times = read_cache_times()
	if times then
		if type(times.Snowflake) == "number" then
			last_snowflake_time = times.Snowflake
		end
		if type(times.Stinger) == "number" then
			last_stinger_time = times.Stinger
		end
	end
	last_rune_event = nil
	last_rune_started = nil

	const data = snapshot()
	;(State :: any).Stats = data
	push_labels(data)

	const notify = State.Notify
	if notify then
		pcall(notify, "Статистика", "Счётчики сессии сброшены", { Type = "success" })
	end
end

const function Start()
	base_honey = read_honey()
	const times = read_cache_times()
	if times then
		if type(times.Snowflake) == "number" then
			last_snowflake_time = times.Snowflake
		end
		if type(times.Stinger) == "number" then
			last_stinger_time = times.Stinger
		end
	end

	Config.OnChange("reset_stats", function()
		reset()
	end)

	const initial = snapshot()
	;(State :: any).Stats = initial
	push_labels(initial)

	Tasks.Add("stats", function()
		while State.Active do
			const ok, err = pcall(function()
				refresh_counters()
				const data = snapshot()
				;(State :: any).Stats = data
				push_labels(data)
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] stats: {err}`)
			end
			task.wait(0.25)
		end
	end)
end

return {
	Start = Start,
	Reset = reset,
	Snapshot = snapshot,
}
