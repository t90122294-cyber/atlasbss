const Services = require("@s/services")
const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")
const Util = require("@s/listeners/events/util")

const ReplicatedStorage = Services.ReplicatedStorage
const ReplicatedFirst = Services.ReplicatedFirst

const Safe = Util.Safe
const Now = Util.Now
const GetPosition = Util.GetPosition
const FindFieldAt = Util.FindFieldAt

const KEYWORDS = {
	"snow",
	"beesmas",
	"xmas",
	"christmas",
	"festive",
	"winter",
	"gift",
	"wreath",
	"stocking",
	"gingerbread",
	"ornament",
	"flake",
	"present",
	"feast",
	"samovar",
	"candles",
}

const EXACT_NAMES: { [string]: boolean } = {
	["Beesmas Decoration"] = true,
	["Beesmas Decorations"] = true,
	["Beesmas Lights"] = true,
	["Beesmas Lights Switch"] = true,
	["Beesmas Feast"] = true,
	["Beesmas Tree"] = true,
	["Xmas Tree"] = true,
	["Honeyday Candles"] = true,
	["Honey Wreath"] = true,
	["Honey Bee Wreath"] = true,
	["Onett's Lid Art"] = true,
	["Gummy Beacon"] = true,
	["Galentines Shrine"] = true,
	["Naughty List"] = true,
	["Samovar"] = true,
	["Robo Party Cake"] = true,
	["Gift Boxes 2025"] = true,
	["Gift Boxes 2026"] = true,
	["Snow Machine"] = true,
	["Snowbear"] = true,
	["Gingerbread House"] = true,
	["Stockings"] = true,
	["Festive Nymphs"] = true,
	["Snowflakes"] = true,
	["Falling Snowflakes"] = true,
}

const BASE_CONTAINER_NAMES: { [string]: boolean } = {
	Toys = true,
	Decorations = true,
	Particles = true,
}

const SEASONAL_FX: { [string]: boolean } = {
	FallingSnowflake = true,
	SnowballThrow = true,
	SnowflakeBreeze = true,
	IceCube = true,
	BeesmasLightsFallingStar = true,
}

const FX_KEYWORDS = {
	"snow",
	"beesmas",
	"xmas",
	"christmas",
	"festive",
	"winter",
	"gift",
	"wreath",
	"ornament",
	"flake",
	"present",
	"stocking",
	"gingerbread",
	"feast",
	"samovar",
	"candles",
}

const base_containers: { [Instance]: boolean } = {}
const seasonal_containers: { [Instance]: boolean } = {}
const object_ids: { [Instance]: number } = {}
const deadline_values: { [Instance]: boolean } = {}
local next_object_id = 0

const function id_of(instance: Instance): number
	local id = object_ids[instance]
	if not id then
		next_object_id += 1
		id = next_object_id
		object_ids[instance] = id
	end
	return id
end

const function conn_key(instance: Instance, suffix: string): string
	return "seasonal_" .. tostring(id_of(instance)) .. "_" .. suffix
end

const function disconnect_instance(instance: Instance)
	const id = object_ids[instance]
	if not id then
		return
	end
	const prefix = "seasonal_" .. tostring(id) .. "_"
	for _, suffix in { "base_add", "base_remove", "t_add", "t_remove", "deadline" } do
		Listeners.Disconnect(prefix .. suffix)
	end
	object_ids[instance] = nil
end

const function match_name(name: string): boolean
	const ok, result = pcall(function()
		if type(name) ~= "string" then
			return false
		end
		if EXACT_NAMES[name] then
			return true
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

const function match_fx_name(name: string): boolean
	const ok, result = pcall(function()
		if type(name) ~= "string" then
			return false
		end
		if SEASONAL_FX[name] then
			return true
		end
		const lower = string.lower(name)
		for _, keyword in FX_KEYWORDS do
			if string.find(lower, keyword, 1, true) then
				return true
			end
		end
		return false
	end)
	return ok and result == true
end

const function get_position(instance: Instance): Vector3?
	const ok, pos = pcall(GetPosition, instance)
	if ok and typeof(pos) == "Vector3" then
		return pos
	end
	return nil
end

const function attr_string(instance: Instance, name: string): string?
	const ok, value = pcall(function()
		return instance:GetAttribute(name)
	end)
	if ok and type(value) == "string" and value ~= "" then
		return value
	end
	return nil
end

const function get_field(instance: Instance, pos: Vector3?): string?
	const field = FindFieldAt(pos)
	if field then
		return field
	end
	return attr_string(instance, "Field") or attr_string(instance, "Anomaly")
end

const function flag_value(): boolean?
	const ok, result = pcall(function()
		const flag = ReplicatedFirst:FindFirstChild("IsBeesmas")
		if flag and flag:IsA("ValueBase") then
			return flag.Value == true
		end
		return nil
	end)
	if ok and type(result) == "boolean" then
		return result
	end
	return nil
end

const function refresh_is_beesmas()
	const flag = flag_value()
	if flag ~= nil then
		Items.IsBeesmas = flag
	else
		Items.IsBeesmas = next(Items.Seasonal) ~= nil
	end
end

const function is_deadline_value(instance: Instance): boolean
	const ok, result = pcall(function()
		if not instance:IsA("NumberValue") then
			return false
		end
		const lower = string.lower(instance.Name)
		if not string.find(lower, "deadline", 1, true) then
			return false
		end
		return string.find(lower, "xmas", 1, true) ~= nil
			or string.find(lower, "beesmas", 1, true) ~= nil
			or string.find(lower, "christmas", 1, true) ~= nil
	end)
	return ok and result == true
end

const function compute_deadline(): number?
	local best: number? = nil
	pcall(function()
		for _, child in ReplicatedStorage:GetChildren() do
			if is_deadline_value(child) and child:IsA("NumberValue") then
				const value = child.Value
				if type(value) == "number" and value == value and value > 0 then
					if not best or value > best then
						best = value
					end
				end
			end
		end
	end)
	return best
end

const function update_deadline()
	const deadline = compute_deadline()
	Items.BeesmasDeadline = deadline
	for _, data in Items.Seasonal do
		if type(data) == "table" then
			pcall(function()
				data.ExpiresAt = deadline
			end)
		end
	end
	refresh_is_beesmas()
end

const function bind_deadline_value(child: Instance)
	if not is_deadline_value(child) then
		return
	end
	deadline_values[child] = true
	Listeners.Add(conn_key(child, "deadline"), child.Changed:Connect(Safe(function()
		update_deadline()
	end)))
end

const function add_item(instance: Instance)
	const ok, added = pcall(function()
		const existed = Items.Seasonal[instance] ~= nil
		const pos = get_position(instance)
		const name = instance.Name
		const class_name = instance.ClassName
		Items.Seasonal[instance] = {
			Name = name,
			ClassName = class_name,
			Position = pos,
			Field = get_field(instance, pos),
			ExpiresAt = Items.BeesmasDeadline,
			Active = true,
		}
		if not existed then
			refresh_is_beesmas()
		end
	end)
	return ok and added
end

const function unbind_seasonal_container(root: Instance)
	if not seasonal_containers[root] then
		return
	end
	seasonal_containers[root] = nil
	disconnect_instance(root)
end

const function remove_subtree(root: Instance)
	local to_remove = {}
	local to_unbind = {}
	pcall(function()
		for instance in Items.Seasonal do
			const ok, match = pcall(function()
				return instance == root or instance:IsDescendantOf(root)
			end)
			local remove = ok and match == true
			if not remove then
				const live_ok, live = pcall(function()
					return instance:IsDescendantOf(game)
				end)
				if live_ok and live == false then
					remove = true
				end
			end
			if remove then
				table.insert(to_remove, instance)
			end
		end

		for container in seasonal_containers do
			const ok, match = pcall(function()
				return container == root or container:IsDescendantOf(root)
			end)
			if ok and match == true and container ~= root then
				table.insert(to_unbind, container)
			end
		end
	end)

	for _, instance in to_remove do
		Items.Seasonal[instance] = nil
		pcall(function()
			const ok, still_container = pcall(function()
				return seasonal_containers[instance] == true
			end)
			if ok and still_container then
				to_unbind[#to_unbind + 1] = instance
			end
		end)
	end

	if seasonal_containers[root] then
		to_unbind[#to_unbind + 1] = root
	end

	local seen = {}
	for _, container in to_unbind do
		if not seen[container] and seasonal_containers[container] then
			seen[container] = true
			unbind_seasonal_container(container)
		end
	end

	refresh_is_beesmas()
end

const function bind_seasonal_container(root: Instance)
	if seasonal_containers[root] then
		return
	end
	seasonal_containers[root] = true
	add_item(root)

	const prefix = conn_key(root, "t")
	Listeners.Add(prefix .. "_add", root.DescendantAdded:Connect(Safe(function(descendant: Instance)
		add_item(descendant)
	end)))
	Listeners.Add(prefix .. "_remove", root.DescendantRemoved:Connect(Safe(function(descendant: Instance)
		remove_subtree(descendant)
	end)))

	for _, descendant in root:GetDescendants() do
		pcall(add_item, descendant)
	end
end

const function on_base_child_added(child: Instance)
	const ok, matched = pcall(match_name, child.Name)
	if not ok or not matched then
		return
	end
	add_item(child)
	pcall(function()
		if child:IsA("Folder") or child:IsA("Model") then
			bind_seasonal_container(child)
		end
	end)
end

const function on_base_child_removed(child: Instance)
	remove_subtree(child)
end

const function bind_base(container: Instance)
	if base_containers[container] then
		return
	end
	base_containers[container] = true

	const prefix = conn_key(container, "base")
	Listeners.Add(prefix .. "_add", container.ChildAdded:Connect(Safe(on_base_child_added)))
	Listeners.Add(prefix .. "_remove", container.ChildRemoved:Connect(Safe(on_base_child_removed)))

	for _, child in container:GetChildren() do
		pcall(on_base_child_added, child)
	end
end

const function unbind_base(container: Instance)
	if not base_containers[container] then
		return
	end
	base_containers[container] = nil
	remove_subtree(container)
	disconnect_instance(container)
end

const function on_workspace_child_added(child: Instance)
	if BASE_CONTAINER_NAMES[child.Name] and (child:IsA("Folder") or child:IsA("Model")) then
		bind_base(child)
		return
	end
	if match_name(child.Name) then
		add_item(child)
		if child:IsA("Folder") or child:IsA("Model") then
			bind_seasonal_container(child)
		end
	end
end

const function on_workspace_child_removed(child: Instance)
	if base_containers[child] then
		unbind_base(child)
		return
	end
	remove_subtree(child)
end

const function set_event(name: string, position: Vector3?, data: { [string]: unknown }?)
	Items.SeasonalEvent = {
		Name = name,
		Position = position,
		StartedAt = Now(),
		EndsAt = nil,
		Data = data,
	}
end

const function position_from_value(value: any): Vector3?
	if typeof(value) == "Vector3" then
		return value
	end
	if typeof(value) == "CFrame" then
		return value.Position
	end
	if typeof(value) == "Instance" then
		return get_position(value)
	end
	if type(value) == "table" then
		for _, key in { "Pos", "Position", "From", "PosStart", "To", "Target" } do
			const ok, v = pcall(function()
				return value[key]
			end)
			if ok and v ~= nil then
				if typeof(v) == "Vector3" then
					return v
				elseif typeof(v) == "CFrame" then
					return v.Position
				elseif typeof(v) == "Instance" then
					const pos = get_position(v)
					if pos then
						return pos
					end
				end
			end
		end
		const ok, cframe = pcall(function()
			return value.CFrame
		end)
		if ok and typeof(cframe) == "CFrame" then
			return cframe.Position
		end
	end
	return nil
end

const function find_toy(name: string): Instance?
	local result: Instance? = nil
	pcall(function()
		for _, container_name in { "Toys", "Decorations", "Particles" } do
			const container = workspace:FindFirstChild(container_name)
			if container then
				const found = container:FindFirstChild(name)
				if found then
					result = found
					return
				end
			end
		end
	end)
	return result
end

const function on_local_fx(name: any, data: any)
	const ok = pcall(function()
		if type(name) ~= "string" or not match_fx_name(name) then
			return
		end
		const position = position_from_value(data)
		const event_data: { [string]: unknown } = { Name = name }
		if type(data) == "table" then
			event_data.Payload = data
		elseif data ~= nil then
			event_data.Value = data
		end
		set_event(name, position, event_data)
	end)
	return ok
end

const function on_gift(from_name: any, from_display: any, item_id: any, rewards: any, icon: any)
	pcall(function()
		const event_data: { [string]: unknown } = {
			From = from_name,
			DisplayName = from_display,
			ItemID = item_id,
			Rewards = rewards,
			Icon = icon,
		}
		set_event("GiftReceived", nil, event_data)
	end)
end

const function on_generic_event(name: string)
	return function(...)
		pcall(function()
			const args = table.pack(...)
			const position = position_from_value(args[1])
			const event_data: { [string]: unknown } = { Count = args.n }
			for i = 1, args.n do
				event_data["Arg" .. tostring(i)] = args[i]
			end
			if name == "UpdateXmasTree" then
				event_data.Ornaments = args[1]
			elseif name == "ToyEvent" and type(args[1]) == "string" then
				const toy = find_toy(args[1])
				if toy then
					const toy_pos = get_position(toy)
					if toy_pos then
						event_data.ToyPosition = toy_pos
					end
					set_event(name, toy_pos or position, event_data)
					return
				end
			end
			set_event(name, position, event_data)
		end)
	end
end

const function attach_events()
	Util.AttachEvent("LocalFX", on_local_fx)
	Util.AttachEvent("GiftReceived", on_gift)
	Util.AttachEvent("UpdateXmasTree", on_generic_event("UpdateXmasTree"))
	Util.AttachEvent("XmasOrnamentComplete", on_generic_event("XmasOrnamentComplete"))
	Util.AttachEvent("ToyEvent", on_generic_event("ToyEvent"))
end

const function bind_flag()
	const ok = pcall(function()
		for _, child in ReplicatedFirst:GetChildren() do
			if child.Name == "IsBeesmas" and child:IsA("ValueBase") then
				Listeners.Add("seasonal_flag_changed", child.Changed:Connect(Safe(function()
					refresh_is_beesmas()
				end)))
			end
		end
	end)
	if not ok then
		-- fallback to workspace presence detection
	end
	Listeners.Add("seasonal_flag_added", ReplicatedFirst.ChildAdded:Connect(Safe(function(child: Instance)
		if child.Name == "IsBeesmas" and child:IsA("ValueBase") then
			Listeners.Add("seasonal_flag_changed", child.Changed:Connect(Safe(function()
				refresh_is_beesmas()
			end)))
			refresh_is_beesmas()
		end
	end)))
end

const function setup()
	bind_flag()
	refresh_is_beesmas()

	pcall(function()
		for _, child in ReplicatedStorage:GetChildren() do
			bind_deadline_value(child)
		end
	end)
	Listeners.Add("seasonal_deadlines_added", ReplicatedStorage.ChildAdded:Connect(Safe(function(child: Instance)
		if is_deadline_value(child) then
			bind_deadline_value(child)
			update_deadline()
		end
	end)))
	Listeners.Add("seasonal_deadlines_removed", ReplicatedStorage.ChildRemoved:Connect(Safe(function(child: Instance)
		if deadline_values[child] then
			deadline_values[child] = nil
			disconnect_instance(child)
			update_deadline()
		end
	end)))
	update_deadline()

	for _, child in workspace:GetChildren() do
		pcall(function()
			if BASE_CONTAINER_NAMES[child.Name] and (child:IsA("Folder") or child:IsA("Model")) then
				bind_base(child)
			elseif match_name(child.Name) then
				add_item(child)
				if child:IsA("Folder") or child:IsA("Model") then
					bind_seasonal_container(child)
				end
			end
		end)
	end

	Listeners.Add("seasonal_workspace_added", workspace.ChildAdded:Connect(Safe(on_workspace_child_added)))
	Listeners.Add("seasonal_workspace_removed", workspace.ChildRemoved:Connect(Safe(on_workspace_child_removed)))

	task.defer(function()
		pcall(attach_events)
	end)
	refresh_is_beesmas()
end

pcall(setup)

return true
