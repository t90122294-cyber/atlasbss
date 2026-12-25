const OnChange = require("@s/core/config").OnChange
const BlackScreen = require("@s/features/black_screen")

OnChange("safety_black_screen", function()
	BlackScreen.Set(true)
end)

OnChange("safety_restore_3d", function()
	BlackScreen.Set(false)
end)

return true
