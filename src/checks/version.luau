-- Informational version probe. Never blocks startup and always returns true.

const function CheckVersion(): boolean
	pcall(function()
		const version = game.PlaceVersion
		local server_version: unknown = nil
		const server = workspace:FindFirstChild("ServerVersion")

		if server and server:IsA("ValueBase") then
			server_version = server.Value
		end

		print(`[version] place {tostring(version)}, server {tostring(server_version)}`)
	end)

	return true
end

return CheckVersion
