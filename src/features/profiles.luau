const Config = require("@s/core/config")
const State = require("@s/state")

const function apply_value(id: string, value: any)
	if Config.Defaults[id] == nil then
		return
	end
	pcall(function()
		Config.Set(id, value)
	end)
end

const function apply_list(list: { [string]: any })
	for id, value in list do
		apply_value(id, value)
	end
end

const PRESETS: { [string]: { [string]: any } } = {
	safe = {
		autofarm = true,
		safety_humanizer = true,
		safety_safe_tween = true,
		safety_autobreak = true,
		safety_admin_watch = true,
		extras_antistuck = true,
		extras_autoreconnect = true,
		hide_3d_rendering = false,
	},
	max = {
		autofarm = true,
		safety_humanizer = true,
		safety_safe_tween = true,
		safety_fps_boost = true,
		safety_fps_particles = true,
		safety_fps_trails = true,
		safety_fps_decals = true,
		safety_fps_shadows = true,
		safety_fps_glints = true,
		extras_consumables_enabled = true,
		extras_consumables_snowflake = true,
		extras_consumables_stinger = true,
		extras_consumables_gumdrops = true,
		extras_boosters_enabled = true,
		extras_rare_hunter = true,
		extras_antistuck = true,
		hide_tokens = true,
		hide_duped_tokens = true,
	},
	beesmas = {
		autofarm = true,
		safety_humanizer = true,
		safety_safe_tween = true,
		beesmas_snowflakes = true,
		beesmas_snowflakes_priority = true,
		beesmas_anomalies = true,
		beesmas_anomaly_bamboo = true,
		beesmas_anomaly_bramble = true,
		beesmas_anomaly_beams = true,
		beesmas_runes = true,
		beesmas_objects = true,
		beesmas_obj_feast = true,
		beesmas_obj_candles = true,
		beesmas_obj_gingerbread = true,
		beesmas_obj_samovar = true,
		beesmas_obj_wreath = true,
		beesmas_obj_stockings = true,
		beesmas_obj_snow_machine = true,
		beesmas_obj_lights = true,
		beesmas_obj_lid_art = true,
		beesmas_obj_snowbear = true,
		extras_consumables_enabled = true,
		extras_consumables_snowflake = true,
	},
	afk = {
		autofarm = true,
		safety_autobreak = true,
		safety_admin_watch = true,
		safety_admin_action = "Pause",
		safety_fps_boost = true,
		hide_3d_rendering = true,
		extras_antistuck = true,
		extras_autoreconnect = true,
	},
}

const LABELS: { [string]: string } = {
	safe = "Безопасный",
	max = "Максимальный фарм",
	beesmas = "Beesmas 2026",
	afk = "AFK",
}

const function Apply(name: string)
	const preset = PRESETS[name]
	if not preset then
		return
	end

	apply_list(preset)

	const notify = State.Notify
	if notify then
		pcall(notify, "Пресет", `Применён пресет: {LABELS[name] or name}`, { Type = "success" })
	end
end

Config.OnChange("extras_preset_safe", function()
	Apply("safe")
end)
Config.OnChange("extras_preset_max", function()
	Apply("max")
end)
Config.OnChange("extras_preset_beesmas", function()
	Apply("beesmas")
end)
Config.OnChange("extras_preset_afk", function()
	Apply("afk")
end)

return {
	Apply = Apply,
	Presets = PRESETS,
}
