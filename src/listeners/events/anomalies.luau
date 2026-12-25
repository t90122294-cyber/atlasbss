const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")
const Util = require("@s/listeners/events/util")

const Safe = Util.Safe
const Now = Util.Now
const GetPosition = Util.GetPosition

type AnomalyInfo = {
	Kind: string,
	Field: string?,
}

type RootMeta = {
	Kind: string,
	Field: string?,
	StartedAt: number,
	EndsAt: number?,
	Duration: number?,
	State: string?,
	Position: Vector3?,
	Level: number?,
	Good: number?,
}

type EventMeta = {
	Kind: string,
	Field: string?,
	StartedAt: number?,
	EndsAt: number?,
	Duration: number?,
	State: string?,
	Position: Vector3?,
	Level: number?,
	Good: number?,
}

const KIND_INFO: { [string]: AnomalyInfo } = {
	BambooMinigame = { Kind = "BambooMinigame", Field = "Bamboo Field" },
	BrambleAnomaly = { Kind = "BrambleAnomaly", Field = "Rose Field" },
	SunflowerBeamsAnomaly = { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" },
}

const EVENT_KINDS: { [string]: AnomalyInfo } = {
	BambooMinigameEvent = { Kind = "BambooMinigame", Field = "Bamboo Field" },
	BrambleAnomalyEvent = { Kind = "BrambleAnomaly", Field = "Rose Field" },
	SunflowerBeamsAnomalyEvent = { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" },
}

const root_meta: { [Instance]: RootMeta } = {}
const child_meta: { [Instance]: { Root: Instance } } = {}
const children_by_root: { [Instance]: { [Instance]: boolean } } = {}
const event_meta_by_kind: { [string]: EventMeta } = {}
const instance_ids: { [Instance]: number } = {}
const happenings_bound: { [Instance]: boolean } = {}
local next_instance_id = 0

const function id_of(instance: Instance): number
	local id = instance_ids[instance]
	if not id then
		next_instance_id += 1
		id = next_instance_id
		instance_ids[instance] = id
	end
	return id
end

const function conn_prefix(instance: Instance): string
	return "anomalies_" .. tostring(id_of(instance)) .. "_"
end

const function disconnect_instance(instance: Instance)
	const id = instance_ids[instance]
	if not id then
		return
	end
	const prefix = "anomalies_" .. tostring(id) .. "_"
	for _, suffix in { "attr", "dadd", "drem", "cadd", "crem", "centre" } do
		Listeners.Disconnect(prefix .. suffix)
	end
	instance_ids[instance] = nil
end

const function attr(instance: Instance, name: string): unknown
	const ok, value = pcall(function()
		return instance:GetAttribute(name)
	end)
	if ok then
		return value
	end
	return nil
end

const function attr_number(instance: Instance, name: string): number?
	const value = attr(instance, name)
	if type(value) == "number" and value == value then
		return value
	end
	return nil
end

const function attr_bool(instance: Instance, name: string): boolean?
	const value = attr(instance, name)
	if type(value) == "boolean" then
		return value
	end
	return nil
end

const function attr_string(instance: Instance, name: string): string?
	const value = attr(instance, name)
	if type(value) == "string" and value ~= "" then
		return value
	end
	return nil
end

const function attr_vector(instance: Instance, name: string): Vector3?
	const value = attr(instance, name)
	if typeof(value) == "Vector3" then
		return value
	end
	return nil
end

const function payload_number(payload: any, key: string): number?
	const ok, value = pcall(function()
		return payload[key]
	end)
	if ok and type(value) == "number" and value == value then
		return value
	end
	return nil
end

const function payload_string(payload: any, key: string): string?
	const ok, value = pcall(function()
		return payload[key]
	end)
	if ok and type(value) == "string" and value ~= "" then
		return value
	end
	return nil
end

const function payload_position(payload: any): Vector3?
	if type(payload) ~= "table" then
		return nil
	end
	for _, key in { "Centre", "Position", "Pos" } do
		const ok, value = pcall(function()
			return payload[key]
		end)
		if ok then
			if typeof(value) == "Vector3" then
				return value
			elseif typeof(value) == "CFrame" then
				return value.Position
			end
		end
	end
	return nil
end

const KEYWORDS = {
	"anomaly",
	"bramble",
	"bamboo",
	"beam",
	"rose",
	"sunflower",
	"minigame",
	"shoot",
}

const function matches_keyword(name: string): boolean
	const ok, result = pcall(function()
		if type(name) ~= "string" then
			return false
		end
		const lower = string.lower(name)
		for _, keyword in KEYWORDS do
			if string.find(lower, keyword, 1, true) then
				return true
			end
		end
		return false
	end)
	return ok and result == true
end

const function classify_name(name: string): AnomalyInfo?
	const ok, result = pcall(function()
		if type(name) ~= "string" or not matches_keyword(name) then
			return nil
		end
		const lower = string.lower(name)
		if string.find(lower, "bamboo", 1, true) or string.find(lower, "minigame", 1, true) or string.find(lower, "shoot", 1, true) then
			return { Kind = "BambooMinigame", Field = "Bamboo Field" }
		end
		if string.find(lower, "bramble", 1, true) or string.find(lower, "rose", 1, true) then
			return { Kind = "BrambleAnomaly", Field = "Rose Field" }
		end
		if string.find(lower, "sunflower", 1, true) or string.find(lower, "beam", 1, true) then
			return { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" }
		end
		return nil
	end)
	if ok and type(result) == "table" then
		return result
	end
	return nil
end

const function classify_attr(info: unknown): AnomalyInfo?
	const ok, result = pcall(function()
		if type(info) ~= "string" or not matches_keyword(info) then
			return nil
		end
		const lower = string.lower(info)
		if string.find(lower, "sunflower", 1, true) or string.find(lower, "beam", 1, true) then
			return { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" }
		end
		if string.find(lower, "rose", 1, true) or string.find(lower, "bramble", 1, true) then
			return { Kind = "BrambleAnomaly", Field = "Rose Field" }
		end
		if string.find(lower, "bamboo", 1, true) or string.find(lower, "shoot", 1, true) or string.find(lower, "minigame", 1, true) then
			return { Kind = "BambooMinigame", Field = "Bamboo Field" }
		end
		return nil
	end)
	if ok and type(result) == "table" then
		return result
	end
	return nil
end

const function has_child(instance: Instance, name: string): boolean
	const ok, result = pcall(function()
		return instance:FindFirstChild(name) ~= nil
	end)
	return ok and result == true
end

const function classify_root(root: Instance): AnomalyInfo?
	const ok_name, name = pcall(function()
		return root.Name
	end)
	if ok_name and type(name) == "string" then
		const by_name = classify_name(name)
		if by_name then
			return by_name
		end
	end

	const by_attr = classify_attr(attr(root, "Field")) or classify_attr(attr(root, "Anomaly"))
	if by_attr then
		return by_attr
	end

	if has_child(root, "Platform") or has_child(root, "Stalk") then
		return { Kind = "BambooMinigame", Field = "Bamboo Field" }
	end
	if has_child(root, "Centre") then
		return { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" }
	end

	local structural: string? = nil
	pcall(function()
		if root:FindFirstChild("Platform", true) or root:FindFirstChild("Stalk", true) then
			structural = "bamboo"
		elseif root:FindFirstChild("Centre", true) then
			structural = "beam"
		end
	end)
	if structural == "bamboo" then
		return { Kind = "BambooMinigame", Field = "Bamboo Field" }
	elseif structural == "beam" then
		return { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" }
	end

	if ok_name and type(name) == "string" then
		const lower = string.lower(name)
		if string.find(lower, "anomaly", 1, true) then
			return {
				Kind = name,
				Field = attr_string(root, "Field") or attr_string(root, "Anomaly"),
			}
		end
	end

	return nil
end

const function field_for_kind(kind: string): string?
	const info = KIND_INFO[kind]
	if info then
		return info.Field
	end
	return nil
end

const function progress_of(value: number?, need: number?): number?
	if type(value) ~= "number" or type(need) ~= "number" or need <= 0 then
		return nil
	end
	return math.clamp(value / need, 0, 1)
end

const function read_common_attrs(instance: Instance)
	const level = attr_number(instance, "Level")
	const need = attr_number(instance, "Need")
	const meter = attr_number(instance, "Meter")
	const score = attr_number(instance, "Score")
	const score_need = attr_number(instance, "ScoreNeed")

	local progress = progress_of(meter, need)
	if progress == nil then
		progress = progress_of(score, score_need)
	end

	return {
		Level = level,
		Need = need,
		Meter = meter,
		Score = score,
		ScoreNeed = score_need,
		Progress = progress,
		Good = attr_number(instance, "Good"),
		PulseAt = attr_number(instance, "PulseAt"),
		PulseSpan = attr_number(instance, "PulseSpan"),
		Tenacious = attr_bool(instance, "Tenacious"),
		Writhing = attr_bool(instance, "Writhing"),
	}
end

const function build_root_data(root: Instance, meta: RootMeta)
	const kind = meta.Kind
	const base = read_common_attrs(root)
	local level = base.Level
	if level == nil and kind == "BrambleAnomaly" then
		level = attr_number(root, "RosebudLevel")
	end
	local good = base.Good
	if good == nil then
		good = meta.Good
	end
	const pos = attr_vector(root, "Centre") or meta.Position or GetPosition(root)
	const state = attr_string(root, "State") or meta.State or "Active"
	const name = root.Name
	return {
		Name = name,
		Kind = kind,
		Field = meta.Field or field_for_kind(kind),
		Position = pos,
		StartedAt = meta.StartedAt,
		EndsAt = meta.EndsAt,
		State = state,
		Level = level,
		Need = base.Need,
		Meter = base.Meter,
		Progress = base.Progress,
		Score = base.Score,
		ScoreNeed = base.ScoreNeed,
		Good = good,
		PulseAt = base.PulseAt,
		PulseSpan = base.PulseSpan,
		Tenacious = base.Tenacious,
		Writhing = base.Writhing,
		Target = nil,
	}
end

const function build_child_data(child: Instance, root: Instance, meta: RootMeta)
	const kind = meta.Kind
	const base = read_common_attrs(child)
	local level = base.Level
	if level == nil and kind == "BrambleAnomaly" then
		level = attr_number(child, "RosebudLevel")
	end
	local good = base.Good
	if good == nil then
		good = meta.Good
	end

	local target: Instance? = nil
	pcall(function()
		const centre = child:FindFirstChild("Centre")
		if centre and centre:IsA("ObjectValue") then
			target = centre.Value
		end
	end)

	local pos: Vector3? = nil
	if target then
		const target_ok, target_pos = pcall(function()
			if target:IsA("BasePart") then
				return target.Position
			elseif target:IsA("Model") then
				return target:GetPivot().Position
			end
			return nil
		end)
		if target_ok and typeof(target_pos) == "Vector3" then
			pos = target_pos
		end
	end
	if pos == nil then
		pos = attr_vector(child, "Pos") or GetPosition(child)
	end

	local state = attr_string(child, "State")
	if state == nil and attr_bool(child, "Locked") == true then
		state = "Locked"
	end
	if state == nil then
		state = meta.State or "Active"
	end

	return {
		Name = child.Name,
		Kind = kind,
		Field = meta.Field or field_for_kind(kind),
		Position = pos,
		StartedAt = meta.StartedAt,
		EndsAt = meta.EndsAt,
		State = state,
		Level = level,
		Need = base.Need,
		Meter = base.Meter,
		Progress = base.Progress,
		Score = base.Score,
		ScoreNeed = base.ScoreNeed,
		Good = good,
		PulseAt = base.PulseAt or attr_number(root, "PulseAt"),
		PulseSpan = base.PulseSpan or attr_number(root, "PulseSpan"),
		Tenacious = base.Tenacious,
		Writhing = base.Writhing,
		Target = target,
	}
end

const function refresh_child(child: Instance)
	const cm = child_meta[child]
	if not cm then
		return
	end
	const meta = root_meta[cm.Root]
	if not meta then
		return
	end
	const ok, data = pcall(build_child_data, child, cm.Root, meta)
	if ok and type(data) == "table" then
		Items.FieldAnomaly[child] = data
	end
end

const function refresh_root(root: Instance)
	const meta = root_meta[root]
	if not meta then
		return
	end
	const ok, data = pcall(build_root_data, root, meta)
	if ok and type(data) == "table" then
		Items.FieldAnomaly[root] = data
	end
	const kids = children_by_root[root]
	if kids then
		for child in kids do
			refresh_child(child)
		end
	end
end

const function untrack_child(child: Instance)
	const cm = child_meta[child]
	child_meta[child] = nil
	if cm then
		const kids = children_by_root[cm.Root]
		if kids then
			kids[child] = nil
		end
	end
	disconnect_instance(child)
	Items.FieldAnomaly[child] = nil
end

const function untrack_root(root: Instance)
	root_meta[root] = nil
	const kids = children_by_root[root]
	children_by_root[root] = nil
	if kids then
		local list = {}
		for child in kids do
			table.insert(list, child)
		end
		for _, child in list do
			untrack_child(child)
		end
	end
	disconnect_instance(root)
	Items.FieldAnomaly[root] = nil
end

const function collect_tracked(instance: Instance): { Instance }
	const seen: { [Instance]: boolean } = {}
	const list: { Instance } = {}

	const function consider(tracked: Instance)
		if seen[tracked] then
			return
		end
		const ok, match = pcall(function()
			return tracked == instance or tracked:IsDescendantOf(instance)
		end)
		const live_ok, live = pcall(function()
			return tracked:IsDescendantOf(game)
		end)
		if (ok and match == true) or (live_ok and live == false) then
			seen[tracked] = true
			table.insert(list, tracked)
		end
	end

	for tracked in Items.FieldAnomaly do
		consider(tracked)
	end
	for tracked in root_meta do
		consider(tracked)
	end
	for tracked in child_meta do
		consider(tracked)
	end
	return list
end

const function remove_subtree(instance: Instance)
	const list = collect_tracked(instance)
	for _, tracked in list do
		if root_meta[tracked] then
			untrack_root(tracked)
		elseif child_meta[tracked] then
			untrack_child(tracked)
		else
			disconnect_instance(tracked)
			Items.FieldAnomaly[tracked] = nil
		end
	end
end

const function is_logical_child(root: Instance, child: Instance): boolean
	const meta = root_meta[root]
	if not meta then
		return false
	end
	const ok, result = pcall(function()
		if not child:IsA("Model") and not child:IsA("Folder") and not child:IsA("BasePart") then
			return false
		end
		const lower = string.lower(child.Name)
		if meta.Kind == "BrambleAnomaly" then
			if string.find(lower, "bramble", 1, true) then
				return true
			end
			if attr(child, "BrambleID") ~= nil then
				return true
			end
			if string.find(lower, "beam", 1, true) or child:FindFirstChild("Centre") then
				return false
			end
			return child:FindFirstChild("Top") ~= nil
		elseif meta.Kind == "SunflowerBeamsAnomaly" then
			if string.find(lower, "beam", 1, true) then
				return true
			end
			if child:FindFirstChild("Centre") ~= nil then
				return true
			end
			return attr(child, "Pos") ~= nil or attr(child, "On") ~= nil or attr(child, "Rage") ~= nil
		elseif meta.Kind == "BambooMinigame" then
			if attr(child, "ShootID") ~= nil or attr(child, "Solid") ~= nil or attr(child, "Locked") ~= nil then
				return true
			end
			if string.find(lower, "shoot", 1, true) then
				return true
			end
			return child:FindFirstChild("Platform") ~= nil or child:FindFirstChild("Stalk") ~= nil
		end
		return child:IsA("Model")
	end)
	return ok and result == true
end

const function bind_centre(child: Instance)
	const ok, centre = pcall(function()
		return child:FindFirstChild("Centre")
	end)
	if not ok or not centre or not centre:IsA("ObjectValue") then
		return
	end
	const key = conn_prefix(child) .. "centre"
	Listeners.Add(key, centre.Changed:Connect(Safe(function()
		refresh_child(child)
	end)))
end

const function add_child(root: Instance, child: Instance)
	if child_meta[child] then
		return
	end
	if not is_logical_child(root, child) then
		return
	end
	child_meta[child] = { Root = root }
	local kids = children_by_root[root]
	if not kids then
		kids = {}
		children_by_root[root] = kids
	end
	kids[child] = true

	const prefix = conn_prefix(child)
	Listeners.Add(prefix .. "attr", child.AttributeChanged:Connect(Safe(function()
		refresh_child(child)
	end)))
	Listeners.Add(prefix .. "cadd", child.ChildAdded:Connect(Safe(function()
		refresh_child(child)
		bind_centre(child)
	end)))
	Listeners.Add(prefix .. "crem", child.ChildRemoved:Connect(Safe(function()
		refresh_child(child)
	end)))

	refresh_child(child)
	bind_centre(child)
end

const function direct_child_under(root: Instance, descendant: Instance): Instance?
	const ok, result = pcall(function()
		local current: Instance? = descendant
		local guard = 0
		while current and current ~= root and guard < 64 do
			if current.Parent == root then
				return current
			end
			current = current.Parent
			guard += 1
		end
		return nil
	end)
	if ok then
		return result
	end
	return nil
end

const function on_root_descendant_added(root: Instance, descendant: Instance)
	if not root_meta[root] or child_meta[descendant] then
		return
	end
	const ok_parent, parent = pcall(function()
		return descendant.Parent
	end)
	if ok_parent and parent == root then
		if is_logical_child(root, descendant) then
			add_child(root, descendant)
		end
		return
	end
	const direct = direct_child_under(root, descendant)
	if direct and child_meta[direct] then
		refresh_child(direct)
		bind_centre(direct)
	end
end

const function add_root(root: Instance)
	if root_meta[root] then
		return
	end
	const info = classify_root(root)
	if not info then
		return
	end

	local meta: RootMeta = {
		Kind = info.Kind,
		Field = info.Field,
		StartedAt = Now(),
		State = "Active",
	}
	const last = event_meta_by_kind[info.Kind]
	if last and last.State ~= "Ended" then
		if last.StartedAt then
			meta.StartedAt = last.StartedAt
		end
		meta.EndsAt = last.EndsAt
		meta.Duration = last.Duration
		meta.Position = last.Position
		meta.Level = last.Level
		meta.Good = last.Good
		if last.State then
			meta.State = last.State
		end
	end

	root_meta[root] = meta

	const prefix = conn_prefix(root)
	Listeners.Add(prefix .. "attr", root.AttributeChanged:Connect(Safe(function()
		refresh_root(root)
	end)))
	Listeners.Add(prefix .. "dadd", root.DescendantAdded:Connect(Safe(function(descendant: Instance)
		on_root_descendant_added(root, descendant)
	end)))
	Listeners.Add(prefix .. "drem", root.DescendantRemoved:Connect(Safe(function(descendant: Instance)
		remove_subtree(descendant)
		pcall(refresh_root, root)
	end)))

	refresh_root(root)
	for _, child in root:GetChildren() do
		pcall(on_root_descendant_added, root, child)
	end
end

const function on_happenings_child_added(child: Instance)
	const info = classify_root(child)
	if info then
		add_root(child)
	end
end

const function bind_happenings(happenings: Instance)
	if happenings_bound[happenings] then
		return
	end
	happenings_bound[happenings] = true

	Listeners.Add("anomalies_happenings_add", happenings.ChildAdded:Connect(Safe(function(child: Instance)
		on_happenings_child_added(child)
	end)))
	Listeners.Add("anomalies_happenings_remove", happenings.ChildRemoved:Connect(Safe(function(child: Instance)
		remove_subtree(child)
	end)))

	for _, child in happenings:GetChildren() do
		pcall(on_happenings_child_added, child)
	end
end

const function setup_happenings()
	const existing = workspace:FindFirstChild("Happenings")
	if existing then
		bind_happenings(existing)
	end

	Listeners.Add("anomalies_workspace_add", workspace.ChildAdded:Connect(Safe(function(child: Instance)
		if child.Name == "Happenings" then
			bind_happenings(child)
		end
	end)))
	Listeners.Add("anomalies_workspace_remove", workspace.ChildRemoved:Connect(Safe(function(child: Instance)
		if happenings_bound[child] then
			happenings_bound[child] = nil
			Listeners.Disconnect("anomalies_happenings_add")
			Listeners.Disconnect("anomalies_happenings_remove")
			remove_subtree(child)
		end
	end)))
end

const function find_root(kind: string): Instance?
	const ok, happenings = pcall(function()
		return workspace:FindFirstChild("Happenings")
	end)
	if not ok or not happenings then
		return nil
	end

	const ok2, result = pcall(function()
		local fixed = happenings:FindFirstChild(kind)
		if fixed then
			return fixed
		end
		for _, candidate in happenings:GetChildren() do
			const meta = root_meta[candidate]
			if meta and meta.Kind == kind then
				return candidate
			end
		end
		return nil
	end)
	if ok2 and result then
		return result
	end

	const ok3, result3 = pcall(function()
		for _, candidate in happenings:GetChildren() do
			const info = classify_root(candidate)
			if info and info.Kind == kind then
				return candidate
			end
		end
		return nil
	end)
	if ok3 then
		return result3
	end
	return nil
end

const function update_anomaly_event(
	event_name: string,
	action: string?,
	kind: string,
	field: string?,
	position: Vector3?,
	started_at: number,
	ends_at: number?,
	duration: number?,
	time_left: number?,
	level: number?,
	good: number?,
	status: string?,
	data: { [string]: unknown }?
)
	Items.AnomalyEvent = {
		Name = event_name,
		Action = action,
		Kind = kind,
		Field = field,
		Position = position,
		StartedAt = started_at,
		EndsAt = ends_at,
		Duration = duration,
		TimeLeft = time_left,
		Level = level,
		Good = good,
		Status = status,
		Data = data,
	}
end

const function apply_event(event_name: string, payload: any)
	if type(payload) ~= "table" then
		payload = {}
	end
	const info = EVENT_KINDS[event_name]
	if not info then
		return
	end
	const kind = info.Kind
	const field = info.Field
	const action = payload_string(payload, "Action")
	const now = Now()
	const position = payload_position(payload)
	const time_left = payload_number(payload, "TimeLeft")
	const duration_payload = payload_number(payload, "Duration")
	const level_payload = payload_number(payload, "Level")
	const good_payload = payload_number(payload, "Good")
	const status = payload_string(payload, "Status")

	local ends_at = payload_number(payload, "EndTime")
	if ends_at == nil and time_left ~= nil then
		ends_at = now + time_left
	end

	const root = find_root(kind)
	const meta = if root then root_meta[root] else nil
	const last = event_meta_by_kind[kind]

	if ends_at == nil and action ~= "Start" then
		if meta and meta.EndsAt then
			ends_at = meta.EndsAt
		elseif last and last.EndsAt then
			ends_at = last.EndsAt
		end
	end
	if action == "End" then
		ends_at = now
	end

	local started_at = now
	if action ~= "Start" then
		if meta then
			started_at = meta.StartedAt
		elseif last and last.StartedAt then
			started_at = last.StartedAt
		elseif ends_at and duration_payload then
			started_at = ends_at - duration_payload
		end
	end

	local duration = duration_payload
	if duration == nil and action ~= "Start" then
		if meta and meta.Duration then
			duration = meta.Duration
		elseif last and last.Duration then
			duration = last.Duration
		end
	end

	local level = level_payload
	if level == nil then
		if meta and meta.Level then
			level = meta.Level
		elseif last and last.Level then
			level = last.Level
		end
	end

	local good = good_payload
	if good == nil then
		if meta and meta.Good then
			good = meta.Good
		elseif last and last.Good then
			good = last.Good
		end
	end

	local state: string? = if action == "End" then "Ended" else if action == "Start" then (status or "Active") else if meta then meta.State else if last then last.State else "Active"

	if root and meta then
		if action == "Start" then
			meta.StartedAt = now
			meta.State = status or "Active"
		end
		if position then
			meta.Position = position
		end
		if ends_at then
			meta.EndsAt = ends_at
		end
		if duration then
			meta.Duration = duration
		end
		if level_payload then
			meta.Level = level_payload
		end
		if good_payload then
			meta.Good = good_payload
		end
		if status and kind == "BambooMinigame" then
			meta.State = status
			state = status
		end
		if event_name == "SunflowerBeamsAnomalyEvent" and action == "Level" and good_payload then
			meta.Good = good_payload
		end
		if action == "End" then
			meta.State = "Ended"
			meta.EndsAt = now
		end
		pcall(refresh_root, root)
	end

	event_meta_by_kind[kind] = {
		Kind = kind,
		Field = field,
		StartedAt = started_at,
		EndsAt = ends_at,
		Duration = duration,
		State = state,
		Position = position or (if meta then meta.Position else if last then last.Position else nil),
		Level = level,
		Good = good,
	}

	update_anomaly_event(
		event_name,
		action,
		kind,
		field,
		position or (if meta then meta.Position else if last then last.Position else nil),
		started_at,
		ends_at,
		duration,
		time_left,
		level,
		good,
		status,
		payload
	)
end

const function on_rank_reward(title: any, subtitle: any, rewards: any)
	const data: { [string]: unknown } = {}
	if type(title) == "string" then
		data.Title = title
	end
	if type(subtitle) == "string" then
		data.Subtitle = subtitle
	end
	if type(rewards) == "table" then
		data.Rewards = rewards
	end
	update_anomaly_event(
		"AnomalyRankRewardEvent",
		"Reward",
		"AnomalyRankReward",
		"Anomaly Rank",
		nil,
		Now(),
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		data
	)
end

const function bind_events()
	for event_name in EVENT_KINDS do
		Util.AttachEvent(event_name, function(payload: any)
			apply_event(event_name, payload)
		end)
	end
	Util.AttachEvent("AnomalyRankRewardEvent", on_rank_reward)
end

const function setup()
	setup_happenings()
	bind_events()
end

pcall(setup)

return true
