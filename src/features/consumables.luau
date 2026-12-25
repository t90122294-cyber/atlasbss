const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Tasks = require("@s/core/tasks")

const Remotes = require("@s/remotes")
const Cache = Remotes.Cache
const GetBuffInfo = Remotes.GetBuffInfo

const last_used: { [string]: number } = {}

const function can_use_material(name: string, now: number, min_interval: number): boolean
	const times = Cache().PlayerActiveTimes
	const last = times[name]
	const elapsed = if type(last) == "number" then now - last else math.huge
	const local_last = last_used[name]
	const since_local = if local_last then os.clock() - local_last else math.huge
	return elapsed >= min_interval and since_local >= min_interval
end

const function use_material(name: string)
	pcall(function()
		Remotes.Event.PlayerActivesCommand({ Name = name })
	end)
	last_used[name] = os.clock()
	const console = State.Console
	if console then
		pcall(console.Log, "Использовано:", name)
	end
end

const function process_consumables(now: number)
	if StateConfig.extras_consumables_enabled ~= true then
		return
	end

	if StateConfig.extras_consumables_snowflake == true then
		if GetBuffInfo("Cool Breeze") == nil and can_use_material("Snowflake", now, 170) then
			use_material("Snowflake")
		end
	end

	if StateConfig.extras_consumables_stinger == true then
		if can_use_material("Stinger", now, 29) then
			use_material("Stinger")
		end
	end

	if StateConfig.extras_consumables_gumdrops == true then
		if GetBuffInfo("Unlimited Gumdrops") == nil and can_use_material("Gumdrops", now, 2.5) then
			use_material("Gumdrops")
		end
	end
end

const function process_boosters()
	if StateConfig.extras_boosters_enabled ~= true then
		return
	end

	const interval_value = tonumber(StateConfig.extras_boosters_interval) or 30
	const interval = math.clamp(interval_value, 5, 120)
	const local_now = os.clock()

	const function ready(key: string): boolean
		const last = last_used[key]
		return not last or local_now - last >= interval
	end

	const field_value = StateConfig.extras_boosters_field
	const field = if type(field_value) == "string" and field_value ~= "" and field_value ~= "None" then field_value else nil

	if StateConfig.extras_boosters_dice == true and ready("__dice") then
		last_used["__dice"] = local_now
		pcall(function()
			if field then
				Remotes.Event.PlayerActivesCommand({ Name = "Field Dice", Field = field })
			else
				Remotes.Event.PlayerActivesCommand({ Name = "Field Dice" })
			end
		end)
	end

	if StateConfig.extras_boosters_glitter == true and ready("__glitter") then
		last_used["__glitter"] = local_now
		pcall(function()
			if field then
				Remotes.Event.PlayerActivesCommand({ Name = "Glitter", Field = field })
			else
				Remotes.Event.PlayerActivesCommand({ Name = "Glitter" })
			end
		end)
	end
end

const function Start()
	Tasks.Add("extras_consumables", function()
		while State.Active do
			const ok, err = pcall(function()
				const now = workspace:GetServerTimeNow()
				process_consumables(now)
				process_boosters()
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] consumables: {err}`)
			end
			task.wait(0.5)
		end
	end)
end

return {
	Start = Start,
}
