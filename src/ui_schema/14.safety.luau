const UI = require("@s/ui_schema/builder")

return UI.Tab("Безопасность и FPS", "rbxassetid://10734975692", {
	UI.Folder("Humanizer", {
		UI.Switch("Humanizer (плавные дуги и jitter)", "safety_humanizer", false),
		UI.Slider("Сила jitter", "safety_humanizer_jitter", 1, 10, 3),
	}, { Enabled = true }),

	UI.Folder("Безопасное движение", {
		UI.Switch("Safe Tween (лимит скорости)", "safety_safe_tween", false),
		UI.Slider("Максимальная скорость", "safety_safe_tween_speed", 30, 200, 80),
	}, { Enabled = true }),

	UI.Folder("Auto-Break", {
		UI.Switch("Auto-Break (плановые перерывы)", "safety_autobreak", false),
		UI.Slider("Перерыв от (мин)", "safety_break_min", 5, 10, 5),
		UI.Slider("Перерыв до (мин)", "safety_break_max", 5, 10, 10),
		UI.Slider("Интервал от (мин)", "safety_break_every_min", 90, 120, 100),
		UI.Slider("Интервал до (мин)", "safety_break_every_max", 90, 120, 120),
		UI.Label("Статус: выкл", "safety_break_status"),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Наблюдатель за админами", {
		UI.Switch("Admin/Mod Watcher", "safety_admin_watch", false),
		UI.Dropdown("Действие при обнаружении", "safety_admin_action", { "Pause", "Server Hop" }, "Pause"),
		UI.TextBox("ID группы администрации", "safety_admin_group", "3982592", { Number = true, Width = 200 }),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("FPS Boost", {
		UI.Switch("FPS Boost", "safety_fps_boost", false),
		UI.Switch("Отключать частицы", "safety_fps_particles", true, { Indent = true }),
		UI.Switch("Отключать трейлы", "safety_fps_trails", true, { Indent = true }),
		UI.Switch("Отключать декали", "safety_fps_decals", true, { Indent = true }),
		UI.Switch("Отключать тени", "safety_fps_shadows", true, { Indent = true }),
		UI.Switch("Отключать блики и эффекты", "safety_fps_glints", true, { Indent = true }),
		UI.Label("Статус: выкл", "safety_fps_status"),
	}),

	UI.Folder("AFK-режим", {
		UI.Label("Отключает 3D-рендер и показывает чёрный экран с плавающей панелью возврата."),
		UI.Button("Чёрный экран AFK (3D Render Off)", "safety_black_screen"),
		UI.Button("Вернуть 3D", "safety_restore_3d"),
	}),
})
