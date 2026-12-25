const Services = require("@s/services")
const FindField = require("@s/movement/field").Find

const ReplicatedStorage = Services.ReplicatedStorage

const function Safe(fn: (...any) -> ...any): (...any) -> ()
	return function(...)
		pcall(fn, ...)
	end
end

const function Now(): number
	const ok, value = pcall(function()
		return workspace:GetServerTimeNow()
	end)
	if ok and type(value) == "number" and value == value then
		return value
	end

	const ok2, value2 = pcall(function()
		const os_time = workspace:FindFirstChild("OsTime")
		if os_time and os_time:IsA("ValueBase") then
			return os_time.Value
		end
		return nil
	end)
	if ok2 and type(value2) == "number" and value2 == value2 then
		return value2
	end

	return os.time()
end

const function GetPosition(instance: Instance): Vector3?
	const ok, pos = pcall(function()
		if instance:IsA("BasePart") then
			return instance.Position
		elseif instance:IsA("Model") then
			return instance:GetPivot().Position
		elseif instance:IsA("Folder") then
			for _, child in instance:GetChildren() do
				if child:IsA("BasePart") then
					return child.Position
				elseif child:IsA("Model") then
					return child:GetPivot().Position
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

const function FindFieldAt(pos: Vector3?): string?
	if not pos then
		return nil
	end

	const ok, field = pcall(FindField, pos)
	if ok and type(field) == "string" then
		return field
	end
	return nil
end

const function AttachEvent(name: string, callback: (...any) -> ())
	const safe = Safe(callback)

	const ok = pcall(function()
		const events = ReplicatedStorage:FindFirstChild("Events")
		if not events then
			error("Events missing")
		end
		const handler = require(events)
		handler.ClientListen(name, safe)
	end)

	if ok then
		return
	end

	task.spawn(function()
		local event: Instance? = nil
		const ok2, result = pcall(function()
			const events = ReplicatedStorage:FindFirstChild("Events")
			if not events then
				return nil
			end
			return events:FindFirstChild(name) or events:WaitForChild(name, 15)
		end)
		if ok2 and result then
			event = result
		end
		if event and event:IsA("RemoteEvent") then
			pcall(function()
				event.OnClientEvent:Connect(safe)
			end)
		end
	end)
end

return {
	Safe = Safe,
	Now = Now,
	GetPosition = GetPosition,
	FindFieldAt = FindFieldAt,
	AttachEvent = AttachEvent,
}
