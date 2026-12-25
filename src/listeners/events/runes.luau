const Services = require("@s/services")
const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")
const Util = require("@s/listeners/events/util")

const ReplicatedStorage = Services.ReplicatedStorage

const Safe = Util.Safe
const Now = Util.Now
const GetPosition = Util.GetPosition
const FindFieldAt = Util.FindFieldAt

const DEFAULT_COOLDOWN = 43200
const DEFAULT_SCALE = 1

const KEYWORDS = { "rune", "shard" }

type DeclarationInfo = {
	Instance: Instance,
	ID: number,
	Position: Vector3?,
	Field: string?,
	Shapes: { string }?,
	Cooldown: number,
	Scale: number,
}

type ModelInfo = {
	Instance: Instance,
	ID: number,
	Position: Vector3?,
	Field: string?,
	Shape: string?,
	Scale: number?,
	Cooldown: number?,
}

type TrackInfo = {
	Kind: "Declaration" | "Model",
	ID: number,
}

const declarations: { [number]: DeclarationInfo } = {}
const models: { [number]: Instance } = {}
const model_info: { [number]: ModelInfo } = {}
const instances: { [Instance]: TrackInfo } = {}
const containers: { [Instance]: string } = {}
const connection_ids: { [Instance]: number } = {}
const value_keys: { [Instance]: { string } } = {}

local next_connection_id = 0
local next_value_key = 0

const function id_of(instance: Instance): number
	local id = connection_ids[instance]
	if not id then
		next_connection_id += 1
		id = next_connection_id
		connection_ids[instance] = id
	end
	return id
end

const function trim(value: string): string
	return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end

const function get_field(tbl: any, key: any): any
	if type(tbl) ~= "table" then
		return nil
	end
	const ok, value = pcall(function()
		return tbl[key]
	end)
	if ok then
		return value
	end
	return nil
end

const function field_number(tbl: any, key: string): number?
	const value = get_field(tbl, key)
	if type(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge then
		return value
	end
	return nil
end

const function field_bool(tbl: any, key: string): boolean?
	const value = get_field(tbl, key)
	if type(value) == "boolean" then
		return value
	end
	return nil
end

const function field_string(tbl: any, key: string): string?
	const value = get_field(tbl, key)
	if type(value) == "string" and value ~= "" then
		return value
	end
	return nil
end

const function parse_id(value: any): number?
	if type(value) == "number" then
		if value == value and value ~= math.huge and value ~= -math.huge and value >= 1 then
			return math.floor(value + 0.5)
		end
		return nil
	end
	if type(value) == "string" then
		const trimmed = trim(value)
		const direct = tonumber(trimmed)
		if direct and direct == direct and direct >= 1 then
			return math.floor(direct + 0.5)
		end
		const digits = string.match(trimmed, "%d+")
		if digits then
			const number = tonumber(digits)
			if number and number >= 1 then
				return math.floor(number + 0.5)
			end
		end
	end
	return nil
end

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

const function parse_field(value: any): string?
	if type(value) ~= "string" then
		return nil
	end
	const trimmed = trim(value)
	if trimmed == "" then
		return nil
	end
	const ok, compact = pcall(function()
		const lower = string.lower(trimmed)
		return string.gsub(lower, "[^%a%d]", "")
	end)
	if ok and type(compact) == "string" then
		if string.find(compact, "sunflower", 1, true) or string.find(compact, "beam", 1, true) then
			return "Sunflower Field"
		end
		if string.find(compact, "rose", 1, true) or string.find(compact, "bramble", 1, true) then
			return "Rose Field"
		end
		if string.find(compact, "bamboo", 1, true) or string.find(compact, "shoot", 1, true) or string.find(compact, "minigame", 1, true) then
			return "Bamboo Field"
		end
	end
	return trimmed
end

const function read_seconds(value: any): number?
	if type(value) == "number" then
		if value == value and value ~= math.huge and value ~= -math.huge and value >= 0 then
			return value
		end
		return nil
	end
	if type(value) ~= "string" then
		return nil
	end
	const ok, result = pcall(function()
		const text = string.gsub(string.lower(value), "%s", "")
		if text == "" then
			return nil
		end
		const h, m, s = string.match(text, "^(%d+):(%d+):(%d+)$")
		if h then
			return tonumber(h) * 3600 + tonumber(m) * 60 + tonumber(s)
		end
		const mm, ss = string.match(text, "^(%d+):(%d+)$")
		if mm then
			return tonumber(mm) * 60 + tonumber(ss)
		end
		const number, suffix = string.match(text, "^([%d%.]+)(%a*)$")
		const amount = tonumber(number)
		if not amount then
			return nil
		end
		if suffix == "" or string.sub(suffix, 1, 1) == "s" then
			return amount
		end
		if string.sub(suffix, 1, 1) == "m" then
			return amount * 60
		end
		if string.sub(suffix, 1, 1) == "h" then
			return amount * 3600
		end
		if string.sub(suffix, 1, 1) == "d" then
			return amount * 86400
		end
		return nil
	end)
	if ok and type(result) == "number" and result == result and result >= 0 then
		return result
	end
	return nil
end

const function parse_shape_key(value: string): string?
	const compact = string.gsub(value, "%s", "")
	if compact == "" then
		return nil
	end
	const points: { { number } } = {}
	for part in string.gmatch(compact, "[^,]+") do
		const x, y = string.match(part, "^(%d+):(%d+)$")
		if not x or not y then
			return nil
		end
		table.insert(points, { tonumber(x) :: number, tonumber(y) :: number })
	end
	if #points == 0 then
		return nil
	end
	local min_x = math.huge
	local min_y = math.huge
	for _, point in points do
		min_x = math.min(min_x, point[1])
		min_y = math.min(min_y, point[2])
	end
	const normalized: { { number } } = {}
	for index, point in points do
		normalized[index] = { point[1] - min_x, point[2] - min_y }
	end
	table.sort(normalized, function(a, b)
		if a[1] == b[1] then
			return a[2] < b[2]
		end
		return a[1] < b[1]
	end)
	const parts: { string } = {}
	for index, point in normalized do
		parts[index] = tostring(point[1]) .. ":" .. tostring(point[2])
	end
	return table.concat(parts, ",")
end

const function add_shape_text(shapes: { string }, seen: { [string]: boolean }, text: any)
	if type(text) ~= "string" then
		return
	end
	const ok = pcall(function()
		for piece in string.gmatch(text, "[^;|/\n]+") do
			const value = trim(piece)
			if value ~= "" then
				const key = parse_shape_key(value) or value
				if not seen[key] then
					seen[key] = true
					table.insert(shapes, key)
				end
			end
		end
	end)
	return ok
end

const function add_shape_source(shapes: { string }, seen: { [string]: boolean }, source: any)
	if type(source) == "string" then
		pcall(add_shape_text, shapes, seen, source)
		return
	end
	if typeof(source) ~= "Instance" then
		return
	end
	pcall(function()
		const children = source:GetChildren()
		if #children > 0 then
			local numeric = true
			for _, child in children do
				if not tonumber(child.Name) then
					numeric = false
					break
				end
			end
			if numeric then
				table.sort(children, function(a, b)
					return tonumber(a.Name) < tonumber(b.Name)
				end)
			end
			for _, child in children do
				if child:IsA("StringValue") and string.find(child.Value, "%S") then
					add_shape_text(shapes, seen, child.Value)
				else
					add_shape_text(shapes, seen, child.Name)
				end
			end
		elseif source:IsA("StringValue") then
			add_shape_text(shapes, seen, source.Value)
		end
	end)
end

const function descriptor_key(raw_name: any): string?
	if type(raw_name) ~= "string" then
		return nil
	end
	const ok, key = pcall(function()
		return string.gsub(string.lower(raw_name), "[^%a%d]", "")
	end)
	if not ok or key == "" then
		return nil
	end
	if key == "id" or key == "runeid" or key == "rune" or key == "shardid" then
		return "ID"
	end
	if key == "scale" then
		return "Scale"
	end
	if key == "anomaly" or key == "field" or key == "fieldanomaly" or key == "event" or string.find(key, "anomaly", 1, true) then
		return "Anomaly"
	end
	if string.find(key, "minute", 1, true) and (string.find(key, "cooldown", 1, true) or string.find(key, "cd", 1, true)) then
		return "CooldownMinutes"
	end
	if string.find(key, "hour", 1, true) and (string.find(key, "cooldown", 1, true) or string.find(key, "cd", 1, true)) then
		return "CooldownHours"
	end
	if key == "cooldown" or key == "cooldownseconds" or key == "cd" or string.find(key, "cooldown", 1, true) then
		return "Cooldown"
	end
	if string.sub(key, 1, 5) == "shape" or key == "shapepool" or key == "potentialshapes" then
		return "Shapes"
	end
	return nil
end

const function parse_declaration(instance: Instance): DeclarationInfo?
	if not instance or not instance:IsA("BasePart") then
		return nil
	end
	const desc: { [string]: any } = {}
	const shape_sources: { any } = {}
	const take = function(raw_name: any, value: any, source: any)
		const key = descriptor_key(raw_name)
		if not key then
			return
		end
		if key == "Shapes" then
			table.insert(shape_sources, source)
			return
		end
		if desc[key] == nil then
			desc[key] = value
		end
	end

	pcall(function()
		for _, child in instance:GetChildren() do
			local value: any = nil
			if child:IsA("ValueBase") then
				value = child.Value
			end
			take(child.Name, value, child)
		end
	end)
	pcall(function()
		for name, value in instance:GetAttributes() do
			take(name, value, if type(value) == "string" then value else nil)
		end
	end)

	local id = parse_id(desc.ID)
	if not id then
		pcall(function()
			id = parse_id(instance.Name)
		end)
	end
	if not id then
		return nil
	end

	const field = parse_field(desc.Anomaly)
	const shapes: { string } = {}
	const seen: { [string]: boolean } = {}
	for _, source in shape_sources do
		add_shape_source(shapes, seen, source)
	end

	local cooldown = read_seconds(desc.Cooldown)
	if cooldown == nil and desc.CooldownHours ~= nil then
		const hours = tonumber(desc.CooldownHours)
		if hours and hours == hours and hours >= 0 then
			cooldown = hours * 3600
		end
	end
	if cooldown == nil and desc.CooldownMinutes ~= nil then
		const minutes = tonumber(desc.CooldownMinutes)
		if minutes and minutes == minutes and minutes >= 0 then
			cooldown = minutes * 60
		end
	end
	if cooldown == nil then
		cooldown = DEFAULT_COOLDOWN
	end

	local scale: number = DEFAULT_SCALE
	const scale_value = tonumber(desc.Scale)
	if scale_value and scale_value == scale_value and scale_value > 0 then
		scale = scale_value
	end

	const position = GetPosition(instance)
	return {
		Instance = instance,
		ID = id,
		Position = position,
		Field = field,
		Shapes = if #shapes > 0 then shapes else nil,
		Cooldown = cooldown,
		Scale = scale,
	}
end

const function attr_ci(instance: Instance, wanted: string): any
	local result: any = nil
	pcall(function()
		for name, value in instance:GetAttributes() do
			if type(name) == "string" and string.lower(name) == wanted then
				result = value
				return
			end
		end
	end)
	return result
end

const function child_value(instance: Instance, names: { string }): any
	local result: any = nil
	pcall(function()
		for _, child in instance:GetChildren() do
			if child:IsA("ValueBase") then
				const compact = string.gsub(string.lower(child.Name), "[^%a%d]", "")
				for _, name in names do
					if compact == name then
						result = child.Value
						return
					end
				end
			end
		end
	end)
	return result
end

const function parse_model(instance: Instance): ModelInfo?
	if not instance or not (instance:IsA("Model") or instance:IsA("BasePart")) then
		return nil
	end
	local id = parse_id(attr_ci(instance, "id"))
	if not id then
		id = parse_id(attr_ci(instance, "runeid"))
	end
	if not id then
		id = parse_id(child_value(instance, { "id", "runeid" }))
	end
	if not id then
		pcall(function()
			id = parse_id(instance.Name)
		end)
	end
	if not id then
		return nil
	end

	local shape: string? = nil
	const shape_value = attr_ci(instance, "shape")
	if type(shape_value) == "string" and shape_value ~= "" then
		shape = shape_value
	else
		const shape_child = child_value(instance, { "shape" })
		if type(shape_child) == "string" and shape_child ~= "" then
			shape = shape_child
		end
	end

	local scale: number? = nil
	const scale_value = tonumber(attr_ci(instance, "scale") or child_value(instance, { "scale" }))
	if scale_value and scale_value == scale_value and scale_value > 0 then
		scale = scale_value
	end

	local field = parse_field(attr_ci(instance, "field")) or parse_field(attr_ci(instance, "anomaly"))
	if not field then
		field = parse_field(child_value(instance, { "field", "anomaly" }))
	end

	local cooldown: number? = nil
	const cooldown_value = attr_ci(instance, "cooldown")
	if cooldown_value == nil then
		cooldown_value = child_value(instance, { "cooldown" })
	end
	if cooldown_value ~= nil then
		cooldown = read_seconds(cooldown_value)
	end

	return {
		Instance = instance,
		ID = id,
		Position = GetPosition(instance),
		Field = field,
		Shape = shape,
		Scale = scale,
		Cooldown = cooldown,
	}
end

const function entry_of(id: number): any
	return Items.RuneEntry[id]
end

const function normalize_entry(raw: any, fallback_id: number?): any
	if type(raw) ~= "table" then
		return nil
	end
	const id = parse_id(get_field(raw, "ID")) or fallback_id
	if not id then
		return nil
	end
	const decl = declarations[id]
	const entry: any = { ID = id }

	const cframe = get_field(raw, "CFrame")
	if typeof(cframe) == "CFrame" then
		entry.CFrame = cframe
	else
		const pos = get_field(raw, "Position")
		if typeof(pos) == "Vector3" then
			entry.CFrame = CFrame.new(pos)
		end
	end

	const shape = field_string(raw, "Shape")
	if shape then
		entry.Shape = shape
	end

	const scale = field_number(raw, "Scale")
	if scale and scale > 0 then
		entry.Scale = scale
	elseif decl then
		entry.Scale = decl.Scale
	end

	const closed = field_bool(raw, "Closed")
	entry.Closed = closed == true
	const busy = field_bool(raw, "Busy")
	entry.Busy = busy == true

	const last_used = field_number(raw, "LastUsed")
	if last_used then
		entry.LastUsed = last_used
	end

	local cooldown = field_number(raw, "Cooldown")
	if cooldown == nil or cooldown < 0 then
		cooldown = if decl then decl.Cooldown else DEFAULT_COOLDOWN
	end
	entry.Cooldown = cooldown

	const silent = field_number(raw, "SilentSince")
	if silent then
		entry.SilentSince = silent
	end

	const glow = get_field(raw, "GlowOwed")
	if glow ~= nil then
		entry.GlowOwed = glow
	end

	local field = parse_field(field_string(raw, "Field"))
	if not field and decl then
		field = decl.Field
	end
	if not field and entry.CFrame then
		const ok_pos, pos = pcall(function()
			return entry.CFrame.Position
		end)
		if ok_pos then
			field = FindFieldAt(pos)
		end
	end
	if field then
		entry.Field = field
	end

	return entry
end

const function resolve_position(id: number?, entry: RuneEntry?): Vector3?
	if entry and entry.CFrame then
		const ok, pos = pcall(function()
			return entry.CFrame.Position
		end)
		if ok and typeof(pos) == "Vector3" then
			return pos
		end
	end
	if id then
		const decl = declarations[id]
		if decl and decl.Position then
			return decl.Position
		end
		const minfo = model_info[id]
		if minfo and minfo.Position then
			return minfo.Position
		end
		const model = models[id]
		if model then
			const pos = GetPosition(model)
			if pos then
				return pos
			end
		end
	end
	return nil
end

const function resolve_field(id: number?, position: Vector3?, entry: RuneEntry?): string?
	if entry and type(entry.Field) == "string" and entry.Field ~= "" then
		return entry.Field
	end
	if id then
		const decl = declarations[id]
		if decl and decl.Field then
			return decl.Field
		end
		const minfo = model_info[id]
		if minfo and minfo.Field then
			return minfo.Field
		end
	end
	return FindFieldAt(position)
end

const function resolve_shape(id: number?, entry: RuneEntry?): string?
	if entry and type(entry.Shape) == "string" and entry.Shape ~= "" then
		return entry.Shape
	end
	if id then
		const minfo = model_info[id]
		if minfo and minfo.Shape then
			return minfo.Shape
		end
	end
	return nil
end

const function make_data(instance: Instance, kind: string, info: any): any
	const id = info.ID :: number
	const decl = declarations[id]
	const minfo = if kind == "Model" then info else model_info[id]
	const entry = entry_of(id)

	local position: Vector3? = nil
	if entry and entry.CFrame then
		const ok, pos = pcall(function()
			return entry.CFrame.Position
		end)
		if ok and typeof(pos) == "Vector3" then
			position = pos
		end
	end
	if not position and kind == "Model" and minfo then
		position = minfo.Position
	end
	if not position and decl then
		position = decl.Position
	end
	if not position and minfo then
		position = minfo.Position
	end
	if not position then
		position = GetPosition(instance)
	end

	local field = if entry then entry.Field else nil
	if not field and decl then
		field = decl.Field
	end
	if not field and minfo then
		field = minfo.Field
	end
	if not field then
		field = FindFieldAt(position)
	end

	local shape: string? = nil
	if entry and type(entry.Shape) == "string" then
		shape = entry.Shape
	elseif minfo and type(minfo.Shape) == "string" then
		shape = minfo.Shape
	end

	local scale: number = DEFAULT_SCALE
	if entry and type(entry.Scale) == "number" and entry.Scale > 0 then
		scale = entry.Scale
	elseif minfo and type(minfo.Scale) == "number" and minfo.Scale > 0 then
		scale = minfo.Scale
	elseif decl and type(decl.Scale) == "number" and decl.Scale > 0 then
		scale = decl.Scale
	end

	local cooldown: number = DEFAULT_COOLDOWN
	if entry and type(entry.Cooldown) == "number" then
		cooldown = entry.Cooldown
	elseif decl and type(decl.Cooldown) == "number" then
		cooldown = decl.Cooldown
	elseif minfo and type(minfo.Cooldown) == "number" then
		cooldown = minfo.Cooldown
	end

	local ready_at: number? = nil
	local sealed = false
	local busy: boolean? = nil
	local last_used: number? = nil
	if entry then
		last_used = entry.LastUsed
		if type(last_used) == "number" then
			ready_at = last_used + cooldown
		end
		sealed = entry.Closed == true or (ready_at ~= nil and ready_at > Now())
		busy = entry.Busy == true
	end

	local name = "Rune " .. tostring(id)
	pcall(function()
		if type(instance.Name) == "string" and instance.Name ~= "" then
			name = instance.Name
		end
	end)

	return {
		Name = name,
		ID = id,
		Position = position,
		Field = field,
		Shapes = if decl then decl.Shapes else nil,
		Cooldown = cooldown,
		Scale = scale,
		Shape = shape,
		Sealed = sealed,
		ReadyAt = ready_at,
		Busy = busy,
		LastUsed = last_used,
		Entry = entry,
	}
end

const function refresh_item(instance: Instance, kind: string, info: any)
	const ok, data = pcall(make_data, instance, kind, info)
	if ok and data then
		pcall(function()
			Items.Rune[instance] = data
		end)
	end
end

const function refresh_id(id: number?)
	if type(id) ~= "number" then
		return
	end
	const decl = declarations[id]
	if decl then
		refresh_item(decl.Instance, "Declaration", decl)
	end
	const model = models[id]
	if model then
		const minfo = model_info[id]
		if minfo then
			refresh_item(model, "Model", minfo)
		end
	end
end

const function disconnect_value_children(instance: Instance)
	const keys = value_keys[instance]
	if keys then
		for _, key in keys do
			Listeners.Disconnect(key)
		end
		value_keys[instance] = nil
	end
end

const function disconnect_instance(instance: Instance)
	const id = connection_ids[instance]
	if id then
		const prefix = "runes_" .. tostring(id) .. "_"
		for _, suffix in { "attr", "cadd", "crem", "dadd", "drem" } do
			Listeners.Disconnect(prefix .. suffix)
		end
		disconnect_value_children(instance)
		connection_ids[instance] = nil
	end
end

const function untrack_instance(instance: Instance, do_refresh: boolean?)
	const role = instances[instance]
	instances[instance] = nil
	pcall(function()
		Items.Rune[instance] = nil
	end)
	if role then
		if role.Kind == "Declaration" then
			const decl = declarations[role.ID]
			if decl and decl.Instance == instance then
				declarations[role.ID] = nil
			end
		elseif role.Kind == "Model" then
			if models[role.ID] == instance then
				models[role.ID] = nil
				model_info[role.ID] = nil
			end
		end
		disconnect_instance(instance)
		if do_refresh ~= false then
			refresh_id(role.ID)
		end
	else
		disconnect_instance(instance)
	end
end

const function refresh_declaration(instance: Instance)
	const role = instances[instance]
	if not role or role.Kind ~= "Declaration" then
		return
	end
	const ok, info = pcall(parse_declaration, instance)
	if not ok or not info then
		return
	end
	const old_id = role.ID
	if info.ID ~= old_id then
		const old = declarations[old_id]
		if old and old.Instance == instance then
			declarations[old_id] = nil
		end
		const other = declarations[info.ID]
		if other and other.Instance ~= instance then
			untrack_instance(other.Instance, false)
		end
		role.ID = info.ID
	end
	declarations[info.ID] = info
	if info.ID ~= old_id then
		refresh_id(old_id)
	end
	refresh_id(info.ID)
end

const function refresh_model(instance: Instance)
	const role = instances[instance]
	if not role or role.Kind ~= "Model" then
		return
	end
	const ok, info = pcall(parse_model, instance)
	if not ok or not info then
		return
	end
	const old_id = role.ID
	if info.ID ~= old_id then
		if models[old_id] == instance then
			models[old_id] = nil
			model_info[old_id] = nil
		end
		const other = models[info.ID]
		if other and other ~= instance then
			untrack_instance(other, false)
		end
		role.ID = info.ID
	end
	models[info.ID] = instance
	model_info[info.ID] = info
	if info.ID ~= old_id then
		refresh_id(old_id)
	end
	refresh_id(info.ID)
end

const function rebind_value_children(instance: Instance)
	disconnect_value_children(instance)
	const keys: { string } = {}
	value_keys[instance] = keys
	pcall(function()
		for _, descendant in instance:GetDescendants() do
			if descendant:IsA("ValueBase") then
				next_value_key += 1
				const key = "runes_val_" .. tostring(next_value_key)
				Listeners.Add(key, descendant.Changed:Connect(Safe(function()
					pcall(function()
						const role = instances[instance]
						if not role then
							return
						end
						if role.Kind == "Declaration" then
							refresh_declaration(instance)
						else
							refresh_model(instance)
						end
					end)
				end)))
				table.insert(keys, key)
			end
		end
	end)
end

const function bind_declaration_instance(instance: Instance)
	const prefix = "runes_" .. tostring(id_of(instance)) .. "_"
	pcall(function()
		Listeners.Add(prefix .. "attr", instance.AttributeChanged:Connect(Safe(function()
			refresh_declaration(instance)
		end)))
		Listeners.Add(prefix .. "cadd", instance.ChildAdded:Connect(Safe(function()
			pcall(rebind_value_children, instance)
			refresh_declaration(instance)
		end)))
		Listeners.Add(prefix .. "crem", instance.ChildRemoved:Connect(Safe(function()
			pcall(rebind_value_children, instance)
			refresh_declaration(instance)
		end)))
		Listeners.Add(prefix .. "dadd", instance.DescendantAdded:Connect(Safe(function()
			pcall(rebind_value_children, instance)
			refresh_declaration(instance)
		end)))
		Listeners.Add(prefix .. "drem", instance.DescendantRemoved:Connect(Safe(function()
			pcall(rebind_value_children, instance)
			refresh_declaration(instance)
		end)))
		rebind_value_children(instance)
	end)
end

const function on_model_child(instance: Instance, child: Instance?)
	pcall(function()
		if child and child:IsA("ValueBase") then
			rebind_value_children(instance)
			refresh_model(instance)
		end
	end)
end

const function bind_model_instance(instance: Instance)
	const prefix = "runes_" .. tostring(id_of(instance)) .. "_"
	pcall(function()
		Listeners.Add(prefix .. "attr", instance.AttributeChanged:Connect(Safe(function()
			refresh_model(instance)
		end)))
		Listeners.Add(prefix .. "cadd", instance.ChildAdded:Connect(Safe(function(child: Instance)
			on_model_child(instance, child)
		end)))
		Listeners.Add(prefix .. "crem", instance.ChildRemoved:Connect(Safe(function(child: Instance)
			on_model_child(instance, child)
		end)))
		rebind_value_children(instance)
	end)
end

const function register_declaration(instance: Instance)
	if instances[instance] then
		refresh_declaration(instance)
		return
	end
	const ok, info = pcall(parse_declaration, instance)
	if not ok or not info then
		return
	end
	const existing = declarations[info.ID]
	if existing and existing.Instance ~= instance then
		untrack_instance(existing.Instance, false)
	end
	declarations[info.ID] = info
	instances[instance] = { Kind = "Declaration", ID = info.ID }
	bind_declaration_instance(instance)
	refresh_id(info.ID)
end

const function register_model(instance: Instance)
	if instances[instance] then
		refresh_model(instance)
		return
	end
	const ok, info = pcall(parse_model, instance)
	if not ok or not info then
		return
	end
	const existing = models[info.ID]
	if existing and existing ~= instance then
		untrack_instance(existing, false)
	end
	models[info.ID] = instance
	model_info[info.ID] = info
	instances[instance] = { Kind = "Model", ID = info.ID }
	bind_model_instance(instance)
	refresh_id(info.ID)
end

const function is_under_or_dead(instance: Instance, root: Instance): boolean
	const ok, match = pcall(function()
		return instance == root or instance:IsDescendantOf(root)
	end)
	if ok and match then
		return true
	end
	const live_ok, live = pcall(function()
		return instance:IsDescendantOf(game)
	end)
	return live_ok and live == false
end

const function drop_container(container: Instance)
	if not containers[container] then
		return
	end
	containers[container] = nil
	const id = connection_ids[container]
	if id then
		const prefix = "runes_" .. tostring(id) .. "_"
		Listeners.Disconnect(prefix .. "cadd")
		Listeners.Disconnect(prefix .. "crem")
		connection_ids[container] = nil
	end
end

const function remove_tracked_subtree(root: Instance)
	const tracked: { Instance } = {}
	const stale_items: { Instance } = {}
	const nested_containers: { Instance } = {}
	pcall(function()
		for instance in instances do
			if is_under_or_dead(instance, root) then
				table.insert(tracked, instance)
			end
		end
		for container in containers do
			if container ~= root and is_under_or_dead(container, root) then
				table.insert(nested_containers, container)
			end
		end
		for instance in Items.Rune do
			if not instances[instance] and is_under_or_dead(instance, root) then
				table.insert(stale_items, instance)
			end
		end
	end)

	for _, container in nested_containers do
		drop_container(container)
	end
	const refresh_ids: { [number]: boolean } = {}
	for _, instance in tracked do
		const role = instances[instance]
		if role then
			refresh_ids[role.ID] = true
		end
		untrack_instance(instance, false)
	end
	for _, instance in stale_items do
		pcall(function()
			Items.Rune[instance] = nil
		end)
		disconnect_instance(instance)
	end
	pcall(function()
		for id in refresh_ids do
			refresh_id(id)
		end
	end)
end

local bind_container: (Instance, string) -> ()

const function add_container_child(container: Instance, kind: string, child: Instance)
	const ok = pcall(function()
		if not child or containers[child] then
			return
		end
		if kind == "Models" then
			if child:IsA("Model") or child:IsA("BasePart") then
				register_model(child)
			elseif child:IsA("Folder") and matches_keyword(child.Name) then
				bind_container(child, "Models")
			end
		else
			if child:IsA("BasePart") then
				register_declaration(child)
			elseif (child:IsA("Folder") or child:IsA("Model")) and matches_keyword(child.Name) then
				bind_container(child, "Declarations")
			end
		end
	end)
	return ok
end

bind_container = function(container: Instance, kind: string)
	if containers[container] then
		return
	end
	containers[container] = kind
	const prefix = "runes_" .. tostring(id_of(container)) .. "_"
	pcall(function()
		Listeners.Add(prefix .. "cadd", container.ChildAdded:Connect(Safe(function(child: Instance)
			add_container_child(container, kind, child)
		end)))
		Listeners.Add(prefix .. "crem", container.ChildRemoved:Connect(Safe(function(child: Instance)
			pcall(function()
				if containers[child] then
					drop_container(child)
				end
				remove_tracked_subtree(child)
			end)
		end)))
	end)
	pcall(function()
		for _, child in container:GetChildren() do
			pcall(add_container_child, container, kind, child)
		end
	end)
end

const function unbind_container(container: Instance)
	if not containers[container] then
		return
	end
	drop_container(container)
	remove_tracked_subtree(container)
end

const function is_models_container_name(lower: string): boolean
	return lower == "playerrunes"
		or string.find(lower, "player", 1, true) ~= nil
		or string.find(lower, "local", 1, true) ~= nil
		or string.find(lower, "model", 1, true) ~= nil
end

const function on_workspace_child_added(child: Instance)
	const ok = pcall(function()
		if not child or not matches_keyword(child.Name) then
			return
		end
		const lower = string.lower(child.Name)
		const is_folder = child:IsA("Folder")
		const is_model = child:IsA("Model")
		const is_part = child:IsA("BasePart")
		if is_part then
			register_declaration(child)
		elseif is_folder then
			bind_container(child, if is_models_container_name(lower) then "Models" else "Declarations")
		elseif is_model then
			local id = parse_id(attr_ci(child, "id"))
			if not id then
				id = parse_id(child.Name)
			end
			if id and not is_models_container_name(lower) then
				register_model(child)
			else
				bind_container(child, if is_models_container_name(lower) then "Models" else "Declarations")
			end
		end
	end)
	return ok
end

const function on_workspace_child_removed(child: Instance)
	pcall(function()
		if containers[child] then
			unbind_container(child)
		else
			remove_tracked_subtree(child)
		end
	end)
end

const function payload_position(payload: any): Vector3?
	if type(payload) ~= "table" then
		if typeof(payload) == "Vector3" then
			return payload
		elseif typeof(payload) == "CFrame" then
			return payload.Position
		elseif typeof(payload) == "Instance" then
			return GetPosition(payload)
		end
		return nil
	end
	const ok, result = pcall(function()
		for _, key in { "Position", "Pos", "To", "From", "Target", "Base", "CFrame" } do
			const value = payload[key]
			if typeof(value) == "Vector3" then
				return value
			elseif typeof(value) == "CFrame" then
				return value.Position
			elseif typeof(value) == "Instance" then
				const pos = GetPosition(value)
				if pos then
					return pos
				end
			end
		end
		return nil
	end)
	if ok and typeof(result) == "Vector3" then
		return result
	end
	return nil
end

const function copy_table(value: any): { [string]: unknown }?
	if type(value) ~= "table" then
		return nil
	end
	const out: any = {}
	const ok = pcall(function()
		for key, item in pairs(value) do
			out[key] = item
		end
	end)
	if ok then
		return out
	end
	return nil
end

const function set_rune_event(
	name: string,
	action: string?,
	id: number?,
	position: Vector3?,
	shape: string?,
	field: string?,
	user_id: number?,
	ends_at: number?,
	data: { [string]: unknown }?
)
	const started_at = Now()
	pcall(function()
		Items.RuneEvent = {
			Name = name,
			Action = action,
			ID = id,
			Position = position,
			StartedAt = started_at,
			EndsAt = ends_at,
			Shape = shape,
			Field = field,
			UserId = user_id,
			Data = data,
		}
	end)
end

const function on_list(entries: any)
	if type(entries) ~= "table" then
		return
	end
	const seen: { [number]: boolean } = {}
	const changed: { [number]: boolean } = {}
	pcall(function()
		for _, raw in ipairs(entries) do
			const ok, entry = pcall(normalize_entry, raw, nil)
			if ok and entry then
				Items.RuneEntry[entry.ID] = entry
				seen[entry.ID] = true
				changed[entry.ID] = true
			end
		end
	end)
	const remove: { number } = {}
	pcall(function()
		for id in Items.RuneEntry do
			if not seen[id] then
				table.insert(remove, id)
			end
		end
	end)
	for _, id in remove do
		Items.RuneEntry[id] = nil
		changed[id] = true
	end
	for id in changed do
		refresh_id(id)
	end
end

const function on_reveal(raw: any, opts: any)
	if type(raw) ~= "table" then
		return
	end
	const ok, entry = pcall(normalize_entry, raw, nil)
	if not ok or not entry then
		return
	end
	Items.RuneEntry[entry.ID] = entry
	refresh_id(entry.ID)
	const position = resolve_position(entry.ID, entry)
	const field = resolve_field(entry.ID, position, entry)
	set_rune_event(
		"RuneOwnEvent",
		"Reveal",
		entry.ID,
		position,
		entry.Shape,
		field,
		nil,
		nil,
		{ Entry = raw, Options = opts }
	)
end

const function on_transform(id_arg: any, shape_arg: any)
	const id = parse_id(id_arg)
	if not id then
		return
	end
	local shape: string? = nil
	if type(shape_arg) == "string" and shape_arg ~= "" then
		shape = shape_arg
	end
	const old = Items.RuneEntry[id]
	local old_shape: string? = nil
	if old then
		old_shape = old.Shape
		const updated: any = {}
		pcall(function()
			for key, value in pairs(old) do
				updated[key] = value
			end
		end)
		updated.ID = id
		if shape then
			updated.Shape = shape
		end
		Items.RuneEntry[id] = updated
	end
	refresh_id(id)
	const entry = Items.RuneEntry[id]
	const position = resolve_position(id, entry)
	set_rune_event(
		"RuneOwnEvent",
		"Transform",
		id,
		position,
		shape or resolve_shape(id, entry),
		resolve_field(id, position, entry),
		nil,
		nil,
		{ PreviousShape = old_shape, Shape = shape }
	)
end

const function on_wake(id_arg: any)
	const id = parse_id(id_arg)
	if not id then
		return
	end
	const entry = Items.RuneEntry[id]
	const position = resolve_position(id, entry)
	set_rune_event(
		"RuneOwnEvent",
		"Wake",
		id,
		position,
		resolve_shape(id, entry),
		resolve_field(id, position, entry),
		nil,
		nil,
		nil
	)
end

const function on_activated(payload: any)
	if type(payload) ~= "table" then
		return
	end
	const id = parse_id(get_field(payload, "ID"))
	const user_id = field_number(payload, "UserId")
	const payload_shape = field_string(payload, "Shape")
	const payload_scale = field_number(payload, "Scale")

	if id then
		const existing = Items.RuneEntry[id]
		if existing then
			const updated: any = {}
			pcall(function()
				for key, value in pairs(existing) do
					updated[key] = value
				end
			end)
			if payload_shape then
				updated.Shape = payload_shape
			end
			if payload_scale and payload_scale > 0 then
				updated.Scale = payload_scale
			end
			Items.RuneEntry[id] = updated
			refresh_id(id)
		end
	end

	const entry = if id then Items.RuneEntry[id] else nil
	local position = resolve_position(id, entry)
	if not position then
		position = payload_position(payload)
	end

	local field = resolve_field(id, position, entry)
	if not field then
		field = parse_field(field_string(payload, "Field"))
	end
	if not field then
		const target = get_field(payload, "Target")
		if typeof(target) == "Vector3" then
			field = FindFieldAt(target)
		else
			const to = get_field(payload, "To")
			if typeof(to) == "Vector3" then
				field = FindFieldAt(to)
			end
		end
	end

	const ends_at = field_number(payload, "EndTime") or field_number(payload, "EndsAt")
	set_rune_event(
		"RuneActivatedEvent",
		"Activated",
		id,
		position,
		payload_shape or resolve_shape(id, entry),
		field,
		user_id,
		ends_at,
		copy_table(payload)
	)
end

const function on_rune_event(...)
	const ok = pcall(function()
		const args = table.pack(...)
		const first = args[1]
		local action: string? = nil
		local payload: any = nil
		local id: number? = nil
		local shape: string? = nil
		if type(first) == "string" then
			action = first
			if action == "Reveal" then
				payload = args[2]
				on_reveal(args[2], args[3])
				id = parse_id(get_field(payload, "ID"))
				shape = field_string(payload, "Shape")
			elseif action == "Transform" then
				id = parse_id(args[2])
				if type(args[3]) == "string" and args[3] ~= "" then
					shape = args[3]
				end
				on_transform(args[2], args[3])
			elseif action == "Wake" then
				id = parse_id(args[2])
				on_wake(args[2])
			elseif action == "List" then
				payload = args[2]
				if type(payload) == "table" then
					on_list(payload)
				end
			else
				payload = args[2]
			end
		elseif type(first) == "table" then
			payload = first
			action = field_string(first, "Action")
			id = parse_id(get_field(first, "ID"))
			shape = field_string(first, "Shape")
		else
			payload = first
		end

		if not id and type(payload) == "table" then
			id = parse_id(get_field(payload, "ID"))
		end
		if not shape and type(payload) == "table" then
			shape = field_string(payload, "Shape")
		end
		const entry = if id then Items.RuneEntry[id] else nil
		const position = resolve_position(id, entry)
		const user_id = if type(payload) == "table" then field_number(payload, "UserId") else nil
		set_rune_event(
			"RuneEvent",
			action or "Event",
			id,
			position,
			shape or resolve_shape(id, entry),
			resolve_field(id, position, entry),
			user_id,
			nil,
			copy_table(payload)
		)
	end)
	return ok
end

const function on_own(action: any, data: any, opts: any)
	if action == "List" then
		on_list(data)
	elseif action == "Reveal" then
		on_reveal(data, opts)
	elseif action == "Transform" then
		on_transform(data, opts)
	elseif action == "Wake" then
		on_wake(data)
	end
end

const function request_list()
	local sent = false
	pcall(function()
		const events = ReplicatedStorage:FindFirstChild("Events")
		if not events then
			return
		end
		const handler = require(events)
		if type(handler) == "table" and type(handler.ClientCall) == "function" then
			handler.ClientCall("RuneEvent", "List")
			sent = true
		end
	end)
	if not sent then
		pcall(function()
			const events = ReplicatedStorage:FindFirstChild("Events")
			const event = if events then events:FindFirstChild("RuneEvent") else nil
			if event and event:IsA("RemoteEvent") then
				event:FireServer("List")
			elseif event and event:IsA("RemoteFunction") then
				event:InvokeServer("List")
			end
		end)
	end
end

const function setup()
	pcall(function()
		for _, child in workspace:GetChildren() do
			pcall(on_workspace_child_added, child)
		end
		Listeners.Add("runes_ws_add", workspace.ChildAdded:Connect(Safe(on_workspace_child_added)))
		Listeners.Add("runes_ws_remove", workspace.ChildRemoved:Connect(Safe(on_workspace_child_removed)))
	end)
	pcall(function()
		Util.AttachEvent("RuneOwnEvent", on_own)
		Util.AttachEvent("RuneActivatedEvent", on_activated)
		Util.AttachEvent("RuneEvent", on_rune_event)
	end)
	task.delay(1, Safe(request_list))
end

pcall(setup)

return true
