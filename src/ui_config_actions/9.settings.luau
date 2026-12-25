const Utils = require("@s/library/utils")
const OnChange = require("@s/core/config").OnChange
const Websocket = require("@s/integrations/websocket")
const BlackScreen = require("@s/features/black_screen")

OnChange("enable_websocket", function(value)
	if type(value) == "boolean" then
		Websocket(value)
	end
end)

OnChange("color", function(value)
	if type(value) == "string" then
		const ok, color = pcall(Color3.fromHex, value)
		if ok then
			Utils.SetMainColor(color)
		end
	end
end)

OnChange("hide_3d_rendering", function(value)
	BlackScreen.Set(value == true)
end)

return true
