const UI = require("@s/ui_schema/builder")
const Field = require("@s/movement/field")

const RARE_MOBS = {
	"Mondo Chick",
	"Coconut Crab",
	"King Beetle",
	"Stump Snail",
	"Tunnel Bear",
	"Vicious Bee",
	"Commando Chick",
	"Stick Bug",
	"Snowbear",
	"Windy Bee",
}

return UI.Tab("Доп. плюшки", "rbxassetid://10747372167", {
	UI.Folder("Live Stats Tracker", {
		UI.Label("Аптайм: 00:00:00", "uptime"),
		UI.Label("Аптайм сервера: 00:00:00", "server_uptime"),
		UI.Label("Мёд за сессию: 0", "session_honey"),
		UI.Label("Мёд в час: 0", "honey_per_hour"),
		UI.Label("Снежинки: 0", "snowflakes_count"),
		UI.Label("Жала: 0", "stingers_count"),
		UI.Label("Осколки рун: 0", "rune_shards_count"),
		UI.Button("Сбросить статистику", "reset_stats", {
			Confirm = "Сбросить счётчики текущей сессии?",
		}),
	}, { Enabled = true }),

	UI.Folder("Пресеты", {
		UI.Label("Быстрое применение готовых наборов настроек:"),
		UI.Button("Безопасный", "extras_preset_safe"),
		UI.Button("Максимальный фарм", "extras_preset_max"),
		UI.Button("Beesmas 2026", "extras_preset_beesmas"),
		UI.Button("AFK", "extras_preset_afk"),
	}, { Enabled = true }),

	UI.Folder("Discord Webhook", {
		UI.Switch("Включить вебхук", "extras_webhook_enabled", false),
		UI.TextBox("URL вебхука", "extras_webhook_url", ""),
		UI.Button("Отправить тест", "extras_webhook_test"),
		UI.Switch("Отчёт каждые 15 минут", "extras_webhook_15", false),
		UI.Switch("Отчёт каждые 30 минут", "extras_webhook_30", false),
		UI.Switch("Отчёт каждые 60 минут", "extras_webhook_60", false),
		UI.Switch("Отправлять события", "extras_webhook_events", true),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Авто-расходники", {
		UI.Switch("Авто-расходники", "extras_consumables_enabled", false),
		UI.Switch("Снежинка (Cool Breeze)", "extras_consumables_snowflake", false, { Indent = true }),
		UI.Switch("Жало (Stinger)", "extras_consumables_stinger", false, { Indent = true }),
		UI.Switch("Мармеладки (Gumdrops)", "extras_consumables_gumdrops", false, { Indent = true }),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Авто-бустеры", {
		UI.Switch("Авто-бустеры", "extras_boosters_enabled", false),
		UI.Dropdown("Поле для бустеров", "extras_boosters_field", nil, "Dandelion Field", {
			Field = true,
			Values = Field.List,
		}),
		UI.Switch("Field Dice", "extras_boosters_dice", true, { Indent = true }),
		UI.Switch("Glitter", "extras_boosters_glitter", true, { Indent = true }),
		UI.Slider("Интервал (сек)", "extras_boosters_interval", 5, 120, 30),
	}),

	UI.Folder("Охотник на редких", {
		UI.Switch("Охотник на редких", "extras_rare_hunter", false),
		UI.Switch("Возвращаться на поле", "extras_rare_return", true, { Indent = true }),
		UI.Slider("Интервал проверки (сек)", "extras_rare_interval", 5, 120, 15),
		UI.Dropdown("Редкие мобы", "extras_rare_mobs", RARE_MOBS, nil, { Multiple = true, Width = 250 }),
		UI.Switch("Редкие ростки", "extras_rare_sprouts", false),
	}),

	UI.Folder("Анти-залипание и реконнект", {
		UI.Switch("Анти-залипание", "extras_antistuck", false),
		UI.Slider("Таймаут без движения (сек)", "extras_antistuck_timeout", 15, 120, 45),
		UI.Slider("Порог падения по Y", "extras_antistuck_y", -120, 0, -50),
		UI.Switch("Авто-реконнект", "extras_autoreconnect", false),
	}),
})
