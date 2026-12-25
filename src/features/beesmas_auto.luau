const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Services = require("@s/services")
const Tasks = require("@s/core/tasks")
const Items = require("@s/listeners/state").Items
const Movement = require("@s/movement")
const Remotes = require("@s/remotes")
const Autofarm = require("@s/features/autofarm")
const Webhook = require("@s/features/webhook")

const ReplicatedStorage = Services.ReplicatedStorage
const RunService = Services.RunService
const Player = Services.LocalPlayer

type SnowflakeTarget = {
	Instance: Instance,
	Position: Vector3,
	Name: string,
}

type AnomalyTarget = {
	Instance: Instance,
	Kind: string,
	Position: Vector3,
	Label: string,
}

type ObjectDef = {
	Id: string,
	Label: string,
	Matches: (string) -> boolean,
}

type ObjectTarget = {
	Toy: Instance,
	Platform: BasePart,
	Position: Vector3,
	Label: string,
}

type AnomalyHold = {
	Instance: Instance,
	Kind: string,
	Label: string,
	Position: Vector3?,
	Since: number,
	NextCast: number,
	NextMove: number,
}

const ANOMALY_INFO: { [string]: { Id: string, Label: string } } = {
	BambooMinigame = { Id = "beesmas_anomaly_bamboo", Label = "Бамбук" },
	BrambleAnomaly = { Id = "beesmas_anomaly_bramble", Label = "Ежевика" },
	SunflowerBeamsAnomaly = { Id = "beesmas_anomaly_beams", Label = "Лучи" },
}

const OBJECT_DEFS: { ObjectDef } = {
	{
		Id = "beesmas_obj_feast",
		Label = "Пир",
		Matches = function(lower: string): boolean
			return string.find(lower, "feast", 1, true) ~= nil or string.find(lower, "пир", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_candles",
		Label = "Свечи",
		Matches = function(lower: string): boolean
			return string.find(lower, "candle", 1, true) ~= nil or string.find(lower, "свеч", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_gingerbread",
		Label = "Пряничный домик",
		Matches = function(lower: string): boolean
			return string.find(lower, "gingerbread", 1, true) ~= nil or string.find(lower, "пряничн", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_samovar",
		Label = "Самовар",
		Matches = function(lower: string): boolean
			return string.find(lower, "samovar", 1, true) ~= nil or string.find(lower, "самовар", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_wreath",
		Label = "Венок",
		Matches = function(lower: string): boolean
			return string.find(lower, "wreath", 1, true) ~= nil or string.find(lower, "венок", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_stockings",
		Label = "Чулки",
		Matches = function(lower: string): boolean
			return string.find(lower, "stocking", 1, true) ~= nil or string.find(lower, "чул", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_snow_machine",
		Label = "Снежная машина",
		Matches = function(lower: string): boolean
			return string.find(lower, "snow machine", 1, true) ~= nil
				or string.find(lower, "snowmachine", 1, true) ~= nil
				or string.find(lower, "снежная машин", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_lights",
		Label = "Гирлянда",
		Matches = function(lower: string): boolean
			return string.find(lower, "lights", 1, true) ~= nil or string.find(lower, "гирлянд", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_lid_art",
		Label = "Рисунок на крышке",
		Matches = function(lower: string): boolean
			return string.find(lower, "lid art", 1, true) ~= nil
				or string.find(lower, "lid_art", 1, true) ~= nil
				or string.find(lower, "onett", 1, true) ~= nil
				or string.find(lower, "крышк", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_snowbear",
		Label = "Снежный медведь",
		Matches = function(lower: string): boolean
			return string.find(lower, "snowbear", 1, true) ~= nil
				or string.find(lower, "snow bear", 1, true) ~= nil
				or string.find(lower, "снежный медвед", 1, true) ~= nil
		end,
	},
}

const status_cache: { [string]: string } = {}
const snowflake_cooldowns: { [Instance]: number } = {}
const object_cooldowns: { [Instance]: number } = {}
const rune_local_cooldowns: { [number]: number } = {}

local anomaly_hold: AnomalyHold? = nil
local last_anomaly_hold_status: string? = nil
local next_rune_at = 0
local last_list_request = 0
local next_snowflake_status_at = 0
local objects_done = 0

const function notify(title: string, text: string, kind: string?)
	const fn = State.Notify
	if fn then
		pcall(fn, title, text, { Type = kind or "info" })
	end
end

const function push_status(id: string, text: string)
	if status_cache[id] == text then
		return
	end
	status_cache[id] = text
	const update = Config.GetUpdateEvent(id)
	if update then
		pcall(update, text)
	end
end

const function call_event(name: string, ...: any): boolean
	local sent = false
	const args = table.pack(...)
	pcall(function()
		const events = ReplicatedStorage:FindFirstChild("Events")
		if not events then
			return
		end
		const handler = require(events)
		if type(handler) == "table" and type(handler.ClientCall) == "function" then
			handler.ClientCall(name, table.unpack(args, 1, args.n))
			sent = true
		end
	end)
	if sent then
		return true
	end
	pcall(function()
		const events = ReplicatedStorage:FindFirstChild("Events")
		const event = if events then events:FindFirstChild(name) else nil
		if event and event:IsA("RemoteEvent") then
			event:FireServer(table.unpack(args, 1, args.n))
			sent = true
		elseif event and event:IsA("RemoteFunction") then
			event:InvokeServer(table.unpack(args, 1, args.n))
			sent = true
		end
	end)
	return sent
end

const function instance_position(instance: any): Vector3?
	if not instance then
		return nil
	end
	const ok, result = pcall(function()
		if typeof(instance) ~= "Instance" then
			return nil
		end
		if instance:IsA("BasePart") then
			return instance.Position
		end
		if instance:IsA("Model") then
			return instance:GetPivot().Position
		end
		if instance:IsA("Folder") then
			for _, child in instance:GetChildren() do
				if child:IsA("BasePart") then
					return child.Position
				elseif child:IsA("Model") then
					return child:GetPivot().Position
				end
			end
		end
		const part = instance:FindFirstChild("HumanoidRootPart") or instance:FindFirstChild("Platform") or instance.PrimaryPart
		if part and part:IsA("BasePart") then
			return part.Position
		end
		return nil
	end)
	if ok and typeof(result) == "Vector3" then
		return result
	end
	return nil
end

const function is_alive(instance: Instance): boolean
	const ok, result = pcall(function()
		return instance.Parent ~= nil and instance:IsDescendantOf(game)
	end)
	return ok and result == true
end

-- ============================================================
-- Action locking / autofarm pause
-- ============================================================

const function wait_tasks_stopped(limit: number)
	local waited = 0
	while (State.Task1 ~= nil or State.Task2 ~= nil) and waited < limit do
		State.Context.Cancelled = true
		const dt = RunService.Heartbeat:Wait()
		waited += if type(dt) == "number" then dt else 0.02
	end
	State.Context.Cancelled = nil
end

const function begin_action(): boolean
	if not Autofarm.Acquire("beesmas") then
		return false
	end
	Autofarm.Pause("beesmas")
	if State.Task1 ~= nil or State.Task2 ~= nil then
		State.Context.Cancelled = true
		wait_tasks_stopped(3)
	end
	State.Context.Cancelled = nil
	return true
end

const function end_action()
	if Autofarm.IsHeld("beesmas") then
		State.Context.Cancelled = nil
		Autofarm.Resume("beesmas")
	end
	Autofarm.Release("beesmas")
end

const function move_to(position: Vector3, name: string): boolean
	State.Context.Cancelled = nil
	local moved = false
	pcall(function()
		moved = Movement.Move(position, name) == true
	end)
	return moved
end

-- ============================================================
-- Snowflakes
-- ============================================================

const function is_snowflake_name(name: any): boolean
	if type(name) ~= "string" then
		return false
	end
	const lower = string.lower(name)
	if string.find(lower, "snowflake", 1, true) or string.find(lower, "снежинк", 1, true) then
		return true
	end
	return string.find(lower, "snow", 1, true) ~= nil and string.find(lower, "flake", 1, true) ~= nil
end

const function collect_snowflakes(): { SnowflakeTarget }
	const list: { SnowflakeTarget } = {}
	const seen: { [Instance]: boolean } = {}

	pcall(function()
		for instance, data in Items.Seasonal do
			if type(data) == "table" and data.Active ~= false and not seen[instance] then
				const name = if type(data.Name) == "string" then data.Name else instance.Name
				if is_snowflake_name(name) and is_alive(instance) then
					const pos = instance_position(instance) or (if typeof(data.Position) == "Vector3" then data.Position else nil)
					if pos then
						seen[instance] = true
						table.insert(list, { Instance = instance, Position = pos, Name = name })
					end
				end
			end
		end
	end)

	pcall(function()
		const particles = workspace:FindFirstChild("Particles")
		if not particles then
			return
		end
		for _, child in particles:GetChildren() do
			if not seen[child] and is_snowflake_name(child.Name) then
				const pos = instance_position(child)
				if pos then
					seen[child] = true
					table.insert(list, { Instance = child, Position = pos, Name = child.Name })
				end
			end
		end
	end)

	return list
end

const function pick_snowflake(
	list: { SnowflakeTarget },
	origin: Vector3,
	max_distance: number,
	now: number
): (SnowflakeTarget?, boolean)
	local best: SnowflakeTarget? = nil
	local best_sq = max_distance * max_distance
	local any_in_range = false
	const now_local = os.clock()

	for _, entry in list do
		const until_cooldown = snowflake_cooldowns[entry.Instance]
		const dist_sq = (entry.Position - origin).Magnitude ^ 2
		if dist_sq <= best_sq then
			any_in_range = true
			if (not until_cooldown or now_local >= until_cooldown) and dist_sq < best_sq + 0.001 then
				if not best or dist_sq < (best.Position - origin).Magnitude ^ 2 then
					best = entry
				end
			end
		end
	end

	return best, any_in_range
end

const function snowflake_step(now: number): boolean
	if StateConfig.beesmas_snowflakes ~= true then
		push_status("beesmas_snowflakes_status", "Статус: выкл")
		return false
	end

	const root = State.Root
	if not root then
		return false
	end

	const configured = math.clamp(tonumber(StateConfig.beesmas_snowflakes_distance) or 120, 20, 250)
	const priority = StateConfig.beesmas_snowflakes_priority == true
	const autofarm_on = StateConfig.autofarm == true
	const radius = if not priority and autofarm_on then math.min(configured, 15) else configured

	const list = collect_snowflakes()
	if #list == 0 then
		push_status("beesmas_snowflakes_status", "Статус: снежинок не найдено")
		return false
	end

	const target, any_in_range = pick_snowflake(list, root.Position, radius, now)
	if not target then
		if any_in_range then
			push_status("beesmas_snowflakes_status", "Статус: снежинки на перезарядке")
		elseif radius < configured then
			push_status("beesmas_snowflakes_status", `Статус: рядом нет снежинок (радиус {math.floor(radius)})`)
		else
			push_status("beesmas_snowflakes_status", `Статус: в радиусе {math.floor(configured)} нет снежинок`)
		end
		return false
	end

	if not begin_action() then
		push_status("beesmas_snowflakes_status", "Статус: ожидание")
		return false
	end

	push_status("beesmas_snowflakes_status", "Статус: движение к снежинке")
	local collected = false
	pcall(function()
		const moved = move_to(target.Position, "Снежинка")
		if moved then
			task.wait(0.25)
		end
		const still_alive = is_alive(target.Instance)
		collected = not still_alive
		if not collected then
			const now_root = State.Root
			if now_root and (now_root.Position - target.Position).Magnitude <= 8 then
				task.wait(0.35)
				collected = not is_alive(target.Instance)
			end
		end
		if not collected then
			snowflake_cooldowns[target.Instance] = os.clock() + 10
		end
	end)

	end_action()

	push_status(
		"beesmas_snowflakes_status",
		if collected then "Статус: снежинка собрана" else "Статус: не удалось собрать снежинку"
	)
	return true
end

-- ============================================================
-- Anomalies
-- ============================================================

const function anomaly_data_valid(data: any, now_server: number): boolean
	if type(data) ~= "table" then
		return false
	end
	if data.State == "Ended" then
		return false
	end
	if type(data.EndsAt) == "number" and now_server >= data.EndsAt then
		return false
	end
	return true
end

const function has_active_anomaly(): boolean
	const now_server = workspace:GetServerTimeNow()
	local active = false
	pcall(function()
		for instance, data in Items.FieldAnomaly do
			if anomaly_data_valid(data, now_server) and is_alive(instance) then
				active = true
				return
			end
		end
	end)
	return active
end

const function find_active_anomalies(): { AnomalyTarget }
	const list: { AnomalyTarget } = {}
	const seen: { [string]: boolean } = {}
	const now_server = workspace:GetServerTimeNow()
	const happenings = workspace:FindFirstChild("Happenings")

	const function consider(instance: Instance, data: any)
		if not anomaly_data_valid(data, now_server) or not is_alive(instance) then
			return
		end
		const kind = data.Kind
		if type(kind) ~= "string" then
			return
		end
		const info = ANOMALY_INFO[kind]
		if not info or StateConfig[info.Id] ~= true then
			return
		end
		const pos = if typeof(data.Position) == "Vector3"
			then data.Position
			else (instance_position(instance) or instance_position(data.Target))
		if not pos then
			return
		end
		const key = `{kind}:{math.floor(pos.X / 8)}:{math.floor(pos.Y / 8)}:{math.floor(pos.Z / 8)}`
		if seen[key] then
			return
		end
		seen[key] = true
		table.insert(list, {
			Instance = instance,
			Kind = kind,
			Position = pos,
			Label = info.Label,
		})
	end

	pcall(function()
		for instance, data in Items.FieldAnomaly do
			const parent_ok, parent = pcall(function()
				return instance.Parent
			end)
			if parent_ok and (parent == happenings or parent == workspace) then
				consider(instance, data)
			end
		end
		for instance, data in Items.FieldAnomaly do
			const parent_ok, parent = pcall(function()
				return instance.Parent
			end)
			if not (parent_ok and (parent == happenings or parent == workspace)) then
				consider(instance, data)
			end
		end
	end)

	return list
end

const function find_shoot_id(root: Instance): number?
	local result: number? = nil
	pcall(function()
		for _, descendant in root:GetDescendants() do
			const id = descendant:GetAttribute("ShootID")
			if type(id) == "number" then
				const locked = descendant:GetAttribute("Locked")
				if locked ~= true then
					result = id
					return
				end
			end
		end
	end)
	if result == nil then
		pcall(function()
			const id = root:GetAttribute("ShootID")
			if type(id) == "number" and root:GetAttribute("Locked") ~= true then
				result = id
			end
		end)
	end
	return result
end

const function end_anomaly_hold(status_text: string?)
	anomaly_hold = nil
	last_anomaly_hold_status = nil
	end_action()
	if status_text then
		push_status("beesmas_anomaly_status", status_text)
	end
end

const function process_anomaly_hold(now: number): boolean
	const hold = anomaly_hold
	if not hold then
		return false
	end

	const info = ANOMALY_INFO[hold.Kind]
	const expired = now - hold.Since >= 240
	const still_tracked = Items.FieldAnomaly[hold.Instance]
	const now_server = workspace:GetServerTimeNow()

	if
		StateConfig.beesmas_anomalies ~= true
		or not info
		or StateConfig[info.Id] ~= true
		or expired
		or not anomaly_data_valid(still_tracked, now_server)
		or not is_alive(hold.Instance)
	then
		end_anomaly_hold(if StateConfig.beesmas_anomalies ~= true then "Статус: выкл" else "Статус: аномалия завершена")
		if expired then
			notify("Аномалии", `Аномалия «{hold.Label}» — превышен лимит ожидания`, "warning")
		end
		return true
	end

	if type(still_tracked.Position) == "Vector3" then
		hold.Position = still_tracked.Position
	end
	const target_pos = hold.Position or instance_position(hold.Instance)
	const root = State.Root

	if target_pos and root and now >= hold.NextMove then
		const distance = (root.Position - target_pos).Magnitude
		if distance > 9 then
			hold.NextMove = now + 3
			push_status("beesmas_anomaly_status", `Статус: движение к аномалии «{hold.Label}»`)
			move_to(target_pos, `Аномалия {hold.Label}`)
			hold.NextMove = os.clock() + 3
		end
	end

	if StateConfig.beesmas_anomalies ~= true or StateConfig[info.Id] ~= true then
		end_anomaly_hold("Статус: выкл")
		return true
	end

	if hold.Kind == "BambooMinigame" and now >= hold.NextCast then
		hold.NextCast = now + 0.6
		const shoot_id = find_shoot_id(hold.Instance)
		if shoot_id ~= nil then
			call_event("BambooMinigameEvent", "Land", shoot_id)
		else
			call_event("BambooMinigameEvent", "Ground")
		end
	end

	const status = `Статус: удержание аномалии «{hold.Label}»`
	if last_anomaly_hold_status ~= status then
		last_anomaly_hold_status = status
		push_status("beesmas_anomaly_status", status)
	end
	return true
end

const function anomaly_step(now: number): boolean
	if anomaly_hold then
		return process_anomaly_hold(now)
	end

	if StateConfig.beesmas_anomalies ~= true then
		push_status("beesmas_anomaly_status", "Статус: выкл")
		return false
	end

	local any_kind_enabled = false
	for _, info in ANOMALY_INFO do
		if StateConfig[info.Id] == true then
			any_kind_enabled = true
			break
		end
	end
	if not any_kind_enabled then
		push_status("beesmas_anomaly_status", "Статус: все типы аномалий выключены")
		return false
	end

	const list = find_active_anomalies()
	if #list == 0 then
		push_status("beesmas_anomaly_status", "Статус: активных аномалий нет")
		return false
	end

	const root = State.Root
	local best: AnomalyTarget? = nil
	local best_dist = math.huge
	for _, entry in list do
		const dist = if root then (entry.Position - root.Position).Magnitude else 0
		if dist < best_dist then
			best_dist = dist
			best = entry
		end
	end
	if not best then
		return false
	end

	if not begin_action() then
		push_status("beesmas_anomaly_status", `Статус: ожидание (аномалия «{best.Label}»)`)
		return false
	end

	anomaly_hold = {
		Instance = best.Instance,
		Kind = best.Kind,
		Label = best.Label,
		Position = best.Position,
		Since = now,
		NextCast = 0,
		NextMove = 0,
	}
	last_anomaly_hold_status = nil
	notify("Аномалии", `Обнаружена аномалия «{best.Label}»`, "info")
	pcall(Webhook.Event, "Аномалии", `Обнаружена аномалия «{best.Label}»`)

	return process_anomaly_hold(now)
end

-- ============================================================
-- Runes
-- ============================================================

const function collect_ready_runes(now_local: number): { number }
	const server_now = workspace:GetServerTimeNow()
	const ready: { [number]: boolean } = {}

	pcall(function()
		for id, entry in Items.RuneEntry do
			if type(id) == "number" and type(entry) == "table" then
				local ok = true
				if entry.Closed == true or entry.Busy == true then
					ok = false
				end
				if ok and type(entry.LastUsed) == "number" and type(entry.Cooldown) == "number" then
					if server_now < entry.LastUsed + entry.Cooldown then
						ok = false
					end
				end
				const local_until = rune_local_cooldowns[id]
				if ok and local_until and now_local < local_until then
					ok = false
				end
				if ok then
					ready[id] = true
				end
			end
		end

		for _, data in Items.Rune do
			if type(data) == "table" and type(data.ID) == "number" and not ready[data.ID] then
				local ok = true
				if data.Sealed == true or data.Busy == true or data.Closed == true then
					ok = false
				end
				if ok and type(data.ReadyAt) == "number" and server_now < data.ReadyAt then
					ok = false
				end
				const local_until = rune_local_cooldowns[data.ID]
				if ok and local_until and now_local < local_until then
					ok = false
				end
				if ok then
					ready[data.ID] = true
				end
			end
		end
	end)

	const ids: { number } = {}
	for id in ready do
		table.insert(ids, id)
	end
	table.sort(ids)
	return ids
end

const function runes_step(now: number)
	if StateConfig.beesmas_runes ~= true then
		push_status("beesmas_runes_status", "Статус: выкл")
		return
	end

	const has_entries = next(Items.RuneEntry) ~= nil
	if not has_entries and now - last_list_request >= 15 then
		last_list_request = now
		call_event("RuneEvent", "List")
	end

	if StateConfig.beesmas_runes_idle_only == true and has_active_anomaly() then
		push_status("beesmas_runes_status", "Статус: ожидание (активна аномалия)")
		return
	end

	const ready = collect_ready_runes(now)
	if #ready == 0 then
		push_status("beesmas_runes_status", "Статус: готовых рун нет")
		return
	end

	if now < next_rune_at then
		const left = math.max(0, math.ceil(next_rune_at - now))
		push_status("beesmas_runes_status", `Статус: готово рун: {#ready}, следующее нажатие через {left} с`)
		return
	end

	const id = ready[1]
	const timer = math.clamp(tonumber(StateConfig.beesmas_runes_timer) or 10, 1, 60)
	const ok = call_event("RuneEvent", "Press", id)
	if ok then
		next_rune_at = now + timer
		rune_local_cooldowns[id] = now + math.max(timer, 5)
		push_status("beesmas_runes_status", `Статус: нажата руна #{id}`)
		const console = State.Console
		if console then
			pcall(console.Log, "Руны", `Нажата руна #{id}`)
		end
	else
		push_status("beesmas_runes_status", "Статус: не удалось нажать руну")
	end
end

-- ============================================================
-- Festive objects
-- ============================================================

const function match_object_def(name: string): ObjectDef?
	if type(name) ~= "string" then
		return nil
	end
	const lower = string.lower(name)
	if string.find(lower, "switch", 1, true) then
		return nil
	end
	if is_snowflake_name(lower) then
		return nil
	end
	for _, def in OBJECT_DEFS do
		if def.Matches(lower) then
			return def
		end
	end
	return nil
end

const function toy_platform(toy: Instance): BasePart?
	local platform = toy:FindFirstChild("Platform")
	if not platform then
		pcall(function()
			platform = toy:FindFirstChild("Platform", true)
		end)
	end
	if platform and platform:IsA("BasePart") then
		return platform
	end
	return nil
end

const function collect_objects(): { ObjectTarget }
	const list: { ObjectTarget } = {}
	const seen: { [Instance]: boolean } = {}
	const toys_folder = workspace:FindFirstChild("Toys")

	const function consider(toy: Instance, def: ObjectDef)
		if seen[toy] then
			return
		end
		const platform = toy_platform(toy)
		if not platform then
			return
		end
		seen[toy] = true
		table.insert(list, {
			Toy = toy,
			Platform = platform,
			Position = platform.Position,
			Label = def.Label,
		})
	end

	pcall(function()
		if toys_folder then
			for _, child in toys_folder:GetChildren() do
				const def = match_object_def(child.Name)
				if def and StateConfig[def.Id] == true then
					consider(child, def)
				end
			end
		end
	end)

	pcall(function()
		for instance, data in Items.Seasonal do
			if type(data) ~= "table" or data.Active == false then
				continue
			end
			const name = if type(data.Name) == "string" then data.Name else instance.Name
			const def = match_object_def(name)
			if not def or StateConfig[def.Id] ~= true then
				continue
			end

			if toys_folder then
				if instance.Parent == toys_folder then
					consider(instance, def)
				else
					const toy = toys_folder:FindFirstChild(name)
					if toy then
						consider(toy, def)
					end
				end
			end
		end
	end)

	return list
end

const function objects_step(now: number): boolean
	if StateConfig.beesmas_objects ~= true then
		push_status("beesmas_objects_status", "Статус: выкл")
		return false
	end

	local any_enabled = false
	for _, def in OBJECT_DEFS do
		if StateConfig[def.Id] == true then
			any_enabled = true
			break
		end
	end
	if not any_enabled then
		push_status("beesmas_objects_status", "Статус: все объекты выключены")
		return false
	end

	const list = collect_objects()
	if #list == 0 then
		if objects_done > 0 then
			push_status("beesmas_objects_status", `Статус: обработано объектов: {objects_done}`)
		else
			push_status("beesmas_objects_status", "Статус: праздничных объектов рядом нет")
		end
		return false
	end

	const root = State.Root
	if not root then
		return false
	end

	local best: ObjectTarget? = nil
	local best_dist = math.huge
	const now_local = os.clock()
	for _, entry in list do
		const until_cooldown = object_cooldowns[entry.Toy]
		const dist = (entry.Position - root.Position).Magnitude
		if dist < best_dist and (not until_cooldown or now_local >= until_cooldown) then
			best_dist = dist
			best = entry
		end
	end

	if not best then
		push_status("beesmas_objects_status", "Статус: объекты на перезарядке")
		return false
	end

	if not begin_action() then
		push_status("beesmas_objects_status", `Статус: ожидание («{best.Label}»)`)
		return false
	end

	push_status("beesmas_objects_status", `Статус: движение к объекту «{best.Label}»`)
	local success = false
	pcall(function()
		const platform = toy_platform(best.Toy) or best.Platform
		if not platform then
			return
		end
		const root_now = State.Root
		const current_pos = platform.Position
		if not root_now or (root_now.Position - current_pos).Magnitude > 10 then
			move_to(current_pos, best.Toy.Name)
		end

		const root_after = State.Root
		if not root_after or (root_after.Position - platform.Position).Magnitude > 16 then
			return
		end

		const ok_text, text, color = pcall(Remotes.Button, "Toys", true, Player, best.Toy)
		if ok_text and color == "Red" then
			push_status("beesmas_objects_status", `Статус: объект «{best.Label}» на перезарядке`)
			return
		end

		pcall(Remotes.Button, "Toys", nil, Player, best.Toy)
		success = true
		objects_done += 1
		push_status("beesmas_objects_status", `Статус: взаимодействие с «{best.Label}»`)
		task.wait(0.5)

		const console = State.Console
		if console then
			pcall(console.Log, "Праздничные объекты", `Взаимодействие: {best.Label}`)
		end
	end)

	const cooldown = math.random(8, 12)
	object_cooldowns[best.Toy] = os.clock() + cooldown
	if success then
		pcall(Webhook.Event, "Праздничные объекты", `Взаимодействие: {best.Label}`)
	end

	end_action()
	return true
end

-- ============================================================
-- Main loop
-- ============================================================

const function update_disabled_statuses()
	if StateConfig.beesmas_snowflakes ~= true then
		push_status("beesmas_snowflakes_status", "Статус: выкл")
	end
	if StateConfig.beesmas_anomalies ~= true and not anomaly_hold then
		push_status("beesmas_anomaly_status", "Статус: выкл")
	end
	if StateConfig.beesmas_runes ~= true then
		push_status("beesmas_runes_status", "Статус: выкл")
	end
	if StateConfig.beesmas_objects ~= true then
		push_status("beesmas_objects_status", "Статус: выкл")
	end
end

const function tick()
	const now = os.clock()

	if anomaly_hold then
		process_anomaly_hold(now)
		update_disabled_statuses()
		return
	end

	const any_enabled = StateConfig.beesmas_snowflakes == true
		or StateConfig.beesmas_anomalies == true
		or StateConfig.beesmas_runes == true
		or StateConfig.beesmas_objects == true

	if not any_enabled then
		if Autofarm.IsHeld("beesmas") then
			end_action()
		end
		update_disabled_statuses()
		return
	end

	if StateConfig.beesmas_snowflakes == true and StateConfig.beesmas_snowflakes_priority == true then
		if snowflake_step(now) then
			return
		end
	end

	if anomaly_step(now) then
		return
	end

	runes_step(now)

	if objects_step(now) then
		return
	end

	if StateConfig.beesmas_snowflakes == true and StateConfig.beesmas_snowflakes_priority ~= true then
		snowflake_step(now)
	end

	update_disabled_statuses()
end

const function Cleanup()
	if anomaly_hold then
		anomaly_hold = nil
		last_anomaly_hold_status = nil
	end
	Autofarm.Resume("beesmas")
	Autofarm.Release("beesmas")
end

const function Start()
	Tasks.Add("beesmas_auto", function()
		while State.Active do
			const ok, err = pcall(tick)
			if not ok then
				warn(`[Atlas 1.3 RU] beesmas_auto: {err}`)
				if anomaly_hold then
					anomaly_hold = nil
					last_anomaly_hold_status = nil
				end
				Autofarm.Resume("beesmas")
				Autofarm.Release("beesmas")
			end
			task.wait(0.25)
		end
	end)
end

return {
	Start = Start,
	Cleanup = Cleanup,
}
