-- Informational version probe for Atlas 1.3 RU. Never blocks startup and always returns true.

local function safe_value(container: Instance, name: string): unknown
	local ok, result = pcall(function()
		const child = container:FindFirstChild(name)
		if child and child:IsA("ValueBase") then
			return child.Value
		end
		return nil
	end)
	if ok then
		return result
	end
	return nil
end

const function CheckVersion(): boolean
	pcall(function()
		const version = game.PlaceVersion
		const server_version = safe_value(workspace, "ServerVersion")
		warn(`[Atlas 1.3 RU] PlaceVersion: {tostring(version)} | ServerVersion: {tostring(server_version)}`)
	end)

	return true
end

return CheckVersion
