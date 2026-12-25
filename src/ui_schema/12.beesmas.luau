const UI = require("@s/ui_schema/builder")

return UI.Tab("Бисмас 2026", "rbxassetid://10709781824", {
	UI.Folder("Снежинки", {
		UI.Switch("Авто-сбор снежинок", "beesmas_snowflakes", false),
		UI.Slider("Дистанция сбора", "beesmas_snowflakes_distance", 20, 250, 120, { Step = 10 }),
		UI.Switch("Приоритет над автофармом", "beesmas_snowflakes_priority", false, {
			Tooltip = "Прерывает автофарм и собирает снежинки в первую очередь",
		}),
		UI.Label("Статус: выкл", "beesmas_snowflakes_status"),
	}, { Enabled = true }),

	UI.Folder("Аномалии", {
		UI.Switch("Авто-аномалии", "beesmas_anomalies", false),
		UI.Switch("Ежевика (Rose Field)", "beesmas_anomaly_bramble", true),
		UI.Switch("Бамбук (Bamboo Field)", "beesmas_anomaly_bamboo", true),
		UI.Switch("Лучи (Sunflower Field)", "beesmas_anomaly_beams", true),
		UI.Label("Статус: выкл", "beesmas_anomaly_status"),
	}, { Right = true, Enabled = true }),

	UI.Folder("Осколки рун", {
		UI.Switch("Авто-использование рун", "beesmas_runes", false),
		UI.Slider("Интервал (сек)", "beesmas_runes_timer", 1, 60, 10),
		UI.Switch("Только без активной аномалии", "beesmas_runes_idle_only", false),
		UI.Label("Статус: выкл", "beesmas_runes_status"),
	}, { Right = true, Enabled = true }),

	UI.Folder("Праздничные объекты", {
		UI.Switch("Авто-сбор праздничных объектов", "beesmas_objects", false),
		UI.Switch("Пир", "beesmas_obj_feast", true),
		UI.Switch("Свечи", "beesmas_obj_candles", true),
		UI.Switch("Пряничный домик", "beesmas_obj_gingerbread", true),
		UI.Switch("Самовар", "beesmas_obj_samovar", true),
		UI.Switch("Венок", "beesmas_obj_wreath", true),
		UI.Switch("Чулки", "beesmas_obj_stockings", true),
		UI.Switch("Снежная машина", "beesmas_obj_snow_machine", true),
		UI.Switch("Гирлянда", "beesmas_obj_lights", true),
		UI.Switch("Рисунок на крышке", "beesmas_obj_lid_art", true),
		UI.Switch("Снежный медведь", "beesmas_obj_snowbear", true),
		UI.Label("Статус: выкл", "beesmas_objects_status"),
	}, { Enabled = true }),
})
