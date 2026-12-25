const UI = require("@s/ui_schema/builder")

return UI.Tab("Home", "rbxassetid://10723415903", {
	UI.Folder("Credits", {
		UI.Label("Script by chris12089"),
		UI.Label("Dashboard by rosegoldisntgay"),
		UI.Label("Atlas 1.3 RU — русская сборка с Beesmas 2026"),
		UI.Button("Copy Discord", "discord_copy"),
	}, { Enabled = true }),
})
