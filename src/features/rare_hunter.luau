const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Services = require("@s/services")
const Tasks = require("@s/core/tasks")

const Items = require("@s/listeners/state").Items
const Movement = require("@s/movement")
const Webhook = require("@s/features/webhook")
const Autofarm = require("@s/features/autofarm")

const RunService = Services.RunService

type Target = {
	Name: string,
	Position: Vector3,
}

const target_cooldowns: { [string]: number } = {}

const function instance_position(instance: any): Vector3?
	if not instance then
		return nil
	end

	const ok, result = pcall(function()
		if typeof(instance) ~= "Instance" then
			return nil
		end

		const model_ok, pivot = pcall(function()
			return instance:GetPivot().Position
		end)
		if model_ok and typeof(pivot) == "Vector3" then
			return pivot
		end

		const pos_ok, pos = pcall(function()
			return instance.Position
		end)
		if pos_ok and typeof(pos) == "Vector3" then
			return pos
		end

		const part_ok, part = pcall(function()
			return instance:FindFirstChild("HumanoidRootPart") or instance.PrimaryPart
		end)
		if part_ok and part and part:IsA("BasePart") then
			return part.Position
		end

		return nil
	end)

	if ok and typeof(result) == "Vector3" then
		return result
	end
	return nil
end

const function first_map_position(map: any): Vector3?
	if type(map) ~= "table" then
		return nil
	end
	const ok, pos = pcall(function()
		for instance, value in map do
			if value then
				const p = instance_position(instance)
				if p then
					return p
				end
			end
		end
		return nil
	end)
	if ok and typeof(pos) == "Vector3" then
		return pos
	end
	return nil
end

const function mob_position(name: string): Vector3?
	if name == "Mondo Chick" then
		return instance_position(Items.Mondo)
	elseif name == "Coconut Crab" then
		return instance_position(Items.CocoCrab)
	elseif name == "King Beetle" then
		return instance_position(Items.KingBeetle)
	elseif name == "Stump Snail" then
		return instance_position(Items.StumpSnail)
	elseif name == "Tunnel Bear" then
		return instance_position(Items.TunnelBear)
	elseif name == "Vicious Bee" then
		const vicious = Items.Vicious
		if type(vicious) == "table" then
			return instance_position(vicious.Root) or instance_position(vicious.Instance)
		end
		return nil
	elseif name == "Commando Chick" then
		return first_map_position(Items.Commando)
	elseif name == "Stick Bug" then
		return first_map_position(Items.StickBug)
	elseif name == "Snowbear" then
		return first_map_position(Items.Snowbear)
	elseif name == "Windy Bee" then
		return first_map_position((Items :: any).WindyMob)
	end
	return nil
end

const function find_target(): Target?
	const selected = StateConfig.extras_rare_mobs
	const root = State.Root
	if not root then
		return nil
	end

	if type(selected) == "table" then
		for name, enabled in selected do
			if enabled == true then
				const ok, pos = pcall(mob_position, name)
				if ok and pos then
					return { Name = tostring(name), Position = pos }
				end
			end
		end
	end

	if StateConfig.extras_rare_sprouts == true then
		const ok, result = pcall(function()
			for instance, data in Items.Sprout do
				if type(data) == "table" and data.Pos and data.RarityName ~= "Basic" then
					const pos = data.Pos
					return { Name = `Росток ({data.RarityName})`, Position = pos }
				end
			end
			return nil
		end)
		if ok and result then
			return result
		end
	end

	-- no target
	return nil
end

const function wait_tasks_stopped(limit: number)
	local waited = 0
	while (State.Task1 ~= nil or State.Task2 ~= nil) and waited < limit do
		State.Context.Cancelled = true
		const dt = RunService.Heartbeat:Wait()
		waited += if type(dt) == "number" then dt else 0.02
	end
	State.Context.Cancelled = nil
end

const function get_field_position(name: string?): Vector3?
	if not name then
		return nil
	end
	const ok, pos = pcall(function()
		const zones = workspace:FindFirstChild("FlowerZones")
		const zone = zones and zones:FindFirstChild(name)
		if zone and zone:IsA("BasePart") then
			return zone.Position
		end
		return nil
	end)
	if ok and typeof(pos) == "Vector3" then
		return pos
	end
	return nil
end

const function hunt(target: Target)
	const root = State.Root
	if not root then
		return
	end

	const current_field = State.FarmingFieldName or State.FieldName
	const start_pos = root.Position

	if (start_pos - target.Position).Magnitude <= 10 then
		return
	end

	if not Autofarm.Acquire("rare_hunter") then
		return
	end

	const was_autofarm = Autofarm.Pause("rare_hunter")
	if was_autofarm then
		wait_tasks_stopped(3)
	end

	const ok, err = pcall(function()
		Movement.Move(target.Position, target.Name)
		task.wait(1.5)

		const notify = State.Notify
		if notify then
			pcall(notify, "Охотник на редких", `Цель: {target.Name}`, { Type = "info" })
		end
		pcall(Webhook.Event, "Охотник на редких", `Найдена цель: {target.Name}`)

		if StateConfig.extras_rare_return == true then
			State.Context.Cancelled = nil
			const field_pos = get_field_position(current_field)
			if field_pos then
				const now_pos = State.Root and State.Root.Position or start_pos
				if (now_pos - field_pos).Magnitude > 12 then
					pcall(Movement.Move, field_pos, current_field)
				end
			end
		end
	end)

	Autofarm.Resume("rare_hunter")
	Autofarm.Release("rare_hunter")

	if not ok then
		warn(`[Atlas 1.3 RU] rare_hunter move: {err}`)
	end
end

const function Start()
	Tasks.Add("extras_rare_hunter", function()
		local next_check = 0

		while State.Active do
			const ok, err = pcall(function()
				if StateConfig.extras_rare_hunter ~= true then
					return
				end

				const now = os.clock()
				if now < next_check then
					return
				end

				const interval_value = tonumber(StateConfig.extras_rare_interval) or 15
				const interval = math.clamp(interval_value, 5, 120)
				next_check = now + interval

				const target = find_target()
				if not target then
					return
				end

				const cooldown_until = target_cooldowns[target.Name]
				if cooldown_until and now < cooldown_until then
					return
				end
				target_cooldowns[target.Name] = now + 45

				hunt(target)
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] rare_hunter: {err}`)
			end
			task.wait(0.5)
		end
	end)
end

return {
	Start = Start,
}
