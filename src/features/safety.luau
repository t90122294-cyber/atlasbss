const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Services = require("@s/services")
const Tasks = require("@s/core/tasks")
const Autofarm = require("@s/features/autofarm")
const Webhook = require("@s/features/webhook")
const Format = require("@s/utils/format")

const Player = Services.LocalPlayer
const Players = Services.Players
const Lighting = Services.Lighting
const HttpService = Services.HttpService
const TeleportService = Services.TeleportService

const function notify(title: string, text: string, kind: string?)
	const fn = State.Notify
	if fn then
		pcall(fn, title, text, { Type = kind or "info" })
	end
end

const function set_label(id: string, text: string)
	const update = Config.GetUpdateEvent(id)
	if update then
		pcall(update, text)
	end
end

-- ============================================================
-- FPS Boost
-- ============================================================

type Category = {
	Active: boolean,
	Saved: { [Instance]: any },
	Conn: RBXScriptConnection?,
}

const function new_category(): Category
	return { Active = false, Saved = {}, Conn = nil }
end

const particles_cat = new_category()
const trails_cat = new_category()
const decals_cat = new_category()
const glints_cat = new_category()

local shadows_saved: boolean? = nil
local shadows_active = false

const function category_count(cat: Category): number
	local count = 0
	for _ in cat.Saved do
		count += 1
	end
	return count
end

const function disable_particle(inst: Instance)
	if not inst:IsA("ParticleEmitter") then
		return
	end
	if particles_cat.Saved[inst] == nil then
		particles_cat.Saved[inst] = inst.Enabled
	end
	if inst.Enabled then
		pcall(function()
			inst.Enabled = false
		end)
	end
end

const function disable_trail(inst: Instance)
	if not inst:IsA("Trail") then
		return
	end
	if trails_cat.Saved[inst] == nil then
		trails_cat.Saved[inst] = inst.Enabled
	end
	if inst.Enabled then
		pcall(function()
			inst.Enabled = false
		end)
	end
end

const function disable_decal(inst: Instance)
	if not (inst:IsA("Decal") or inst:IsA("Texture")) then
		return
	end
	if decals_cat.Saved[inst] == nil then
		decals_cat.Saved[inst] = inst.Transparency
	end
	pcall(function()
		inst.Transparency = 1
	end)
end

const function disable_glint(inst: Instance)
	if not inst:IsA("PostEffect") then
		return
	end
	if glints_cat.Saved[inst] == nil then
		glints_cat.Saved[inst] = inst.Enabled
	end
	if inst.Enabled then
		pcall(function()
			inst.Enabled = false
		end)
	end
end

const function scan_workspace(handler: (Instance) -> ())
	pcall(function()
		for _, descendant in workspace:GetDescendants() do
			pcall(handler, descendant)
		end
	end)
end

const function scan_lighting(handler: (Instance) -> ())
	pcall(function()
		for _, descendant in Lighting:GetDescendants() do
			pcall(handler, descendant)
		end
	end)
end

const function apply_category(
	cat: Category,
	enabled: boolean,
	root: Instance,
	handler: (Instance) -> ()
)
	if enabled == cat.Active then
		return
	end

	if enabled then
		cat.Active = true
		cat.Saved = {}
		pcall(function()
			for _, descendant in root:GetDescendants() do
				pcall(handler, descendant)
			end
		end)
		cat.Conn = root.DescendantAdded:Connect(function(inst: Instance)
			pcall(handler, inst)
		end)
	else
		cat.Active = false
		if cat.Conn then
			pcall(function()
				cat.Conn:Disconnect()
			end)
			cat.Conn = nil
		end
		for instance, value in cat.Saved do
			pcall(function()
				if not instance.Parent then
					return
				end
				if instance:IsA("ParticleEmitter") or instance:IsA("Trail") or instance:IsA("PostEffect") then
					instance.Enabled = value
				else
					instance.Transparency = value
				end
			end)
		end
		table.clear(cat.Saved)
	end
end

const function apply_shadows(enabled: boolean)
	if enabled == shadows_active then
		return
	end

	if enabled then
		shadows_active = true
		pcall(function()
			shadows_saved = Lighting.GlobalShadows
			Lighting.GlobalShadows = false
		end)
	else
		shadows_active = false
		pcall(function()
			if type(shadows_saved) == "boolean" then
				Lighting.GlobalShadows = shadows_saved
			end
		end)
		shadows_saved = nil
	end
end

const function update_fps_status()
	const enabled = StateConfig.safety_fps_boost == true
	if not enabled then
		set_label("safety_fps_status", "Статус: выкл")
		return
	end

	const active: { string } = {}
	if particles_cat.Active then
		table.insert(active, "частицы")
	end
	if trails_cat.Active then
		table.insert(active, "трейлы")
	end
	if decals_cat.Active then
		table.insert(active, "декали")
	end
	if shadows_active then
		table.insert(active, "тени")
	end
	if glints_cat.Active then
		table.insert(active, "эффекты")
	end

	const total = category_count(particles_cat) + category_count(trails_cat) + category_count(decals_cat) + category_count(glints_cat)
	if #active == 0 then
		set_label("safety_fps_status", "Статус: включён (нет выбранных категорий)")
	else
		set_label("safety_fps_status", `Статус: активен — {table.concat(active, ", ")} ({total})`)
	end
end

const function apply_fps()
	const master = StateConfig.safety_fps_boost == true
	apply_category(particles_cat, master and StateConfig.safety_fps_particles == true, workspace, disable_particle)
	apply_category(trails_cat, master and StateConfig.safety_fps_trails == true, workspace, disable_trail)
	apply_category(decals_cat, master and StateConfig.safety_fps_decals == true, workspace, disable_decal)
	apply_category(glints_cat, master and StateConfig.safety_fps_glints == true, Lighting, disable_glint)
	apply_shadows(master and StateConfig.safety_fps_shadows == true)
	update_fps_status()
end

local apply_fps_scheduled = false
const function schedule_apply_fps()
	if apply_fps_scheduled then
		return
	end
	apply_fps_scheduled = true
	task.defer(function()
		apply_fps_scheduled = false
		const ok, err = pcall(apply_fps)
		if not ok then
			warn(`[Atlas 1.3 RU] fps: {err}`)
		end
	end)
end

const function prune_fps_saved()
	if particles_cat.Active then
		for instance in particles_cat.Saved do
			if not instance.Parent then
				particles_cat.Saved[instance] = nil
			end
		end
	end
	if trails_cat.Active then
		for instance in trails_cat.Saved do
			if not instance.Parent then
				trails_cat.Saved[instance] = nil
			end
		end
	end
	if decals_cat.Active then
		for instance in decals_cat.Saved do
			if not instance.Parent then
				decals_cat.Saved[instance] = nil
			end
		end
	end
	if glints_cat.Active then
		for instance in glints_cat.Saved do
			if not instance.Parent then
				glints_cat.Saved[instance] = nil
			end
		end
	end
	update_fps_status()
end

const function restore_fps_all()
	apply_category(particles_cat, false, workspace, disable_particle)
	apply_category(trails_cat, false, workspace, disable_trail)
	apply_category(decals_cat, false, workspace, disable_decal)
	apply_category(glints_cat, false, Lighting, disable_glint)
	apply_shadows(false)
	update_fps_status()
end

-- ============================================================
-- Safe Tween (speed limit + teleport detection)
-- ============================================================

local safe_tween_active = false
local original_walkspeed: number? = nil
local clamped_walkspeed = false
local last_root: BasePart? = nil
local last_pos: Vector3? = nil
local last_pos_time = os.clock()
local teleport_warn_at = 0

const function safe_tween_tick(now: number)
	const enabled = StateConfig.safety_safe_tween == true
	const humanoid = State.Humanoid
	const root = State.Root

	if not enabled then
		if safe_tween_active then
			safe_tween_active = false
			if clamped_walkspeed and humanoid and type(original_walkspeed) == "number" then
				const limit = math.clamp(tonumber(StateConfig.safety_safe_tween_speed) or 80, 30, 200)
				pcall(function()
					if humanoid.WalkSpeed >= limit - 0.5 then
						humanoid.WalkSpeed = original_walkspeed
					end
				end)
			end
			clamped_walkspeed = false
			original_walkspeed = nil
			last_root = nil
			last_pos = nil
		end
		return
	end

	const limit = math.clamp(tonumber(StateConfig.safety_safe_tween_speed) or 80, 30, 200)

	if not safe_tween_active then
		safe_tween_active = true
		if humanoid then
			original_walkspeed = humanoid.WalkSpeed
		end
		last_root = root
		last_pos = if root then root.Position else nil
		last_pos_time = now
	end

	if humanoid and humanoid.Health > 0 then
		if humanoid.WalkSpeed > limit then
			pcall(function()
				humanoid.WalkSpeed = limit
			end)
			clamped_walkspeed = true
		end
	end

	if root ~= last_root then
		last_root = root
		last_pos = if root then root.Position else nil
		last_pos_time = now
		return
	end

	if root then
		if last_pos then
			const dt = math.max(now - last_pos_time, 0.05)
			const moved = (root.Position - last_pos).Magnitude
			if moved > limit * dt * 3 + 35 and now - teleport_warn_at > 5 then
				teleport_warn_at = now
				State.Context.Cancelled = true
				notify("Безопасное движение", "Обнаружен резкий скачок позиции — движение ограничено", "warning")
			end
		end
		last_pos = root.Position
		last_pos_time = now
	end
end

-- ============================================================
-- Auto-Break
-- ============================================================

local next_break_at = 0
local break_ends_at = 0
local break_active = false
local last_break_status = ""

const function random_between(min_value: number, max_value: number): number
	const lo = math.min(min_value, max_value)
	const hi = math.max(min_value, max_value)
	if hi <= lo then
		return lo
	end
	return lo + math.random() * (hi - lo)
end

const function schedule_next_break(now: number)
	const every_min = math.clamp(tonumber(StateConfig.safety_break_every_min) or 100, 90, 120)
	const every_max = math.clamp(tonumber(StateConfig.safety_break_every_max) or 120, 90, 120)
	next_break_at = now + random_between(every_min, every_max) * 60
end

const function push_break_status(text: string)
	if text ~= last_break_status then
		last_break_status = text
		set_label("safety_break_status", text)
	end
end

const function autobreak_tick(now: number)
	if StateConfig.safety_autobreak ~= true then
		if break_active then
			break_active = false
			next_break_at = 0
			Autofarm.Resume("autobreak")
		end
		push_break_status("Статус: выкл")
		return
	end

	if not break_active then
		if next_break_at == 0 then
			schedule_next_break(now)
		end

		if now >= next_break_at then
			if State.Active and StateConfig.autofarm == true then
				const duration = random_between(
					math.clamp(tonumber(StateConfig.safety_break_min) or 5, 5, 10),
					math.clamp(tonumber(StateConfig.safety_break_max) or 10, 5, 10)
				)
				break_active = true
				break_ends_at = now + duration * 60
				Autofarm.Pause("autobreak")
				notify("Авто-перерыв", "Автофарм приостановлен на перерыв", "info")
				pcall(Webhook.Event, "Авто-перерыв", "Начался плановый перерыв автофарма")
			else
				next_break_at = now + 60
			end
		end

		if break_active then
			push_break_status(`Перерыв: {Format.FormatTime(math.max(0, break_ends_at - now))}`)
		else
			push_break_status(`До перерыва: {Format.FormatTime(math.max(0, next_break_at - now))}`)
		end
	else
		if now >= break_ends_at then
			break_active = false
			Autofarm.Resume("autobreak")
			schedule_next_break(now)
			notify("Авто-перерыв", "Перерыв завершён — автофарм возобновлён", "success")
			pcall(Webhook.Event, "Авто-перерыв", "Плановый перерыв завершён")
			push_break_status(`До перерыва: {Format.FormatTime(math.max(0, next_break_at - now))}`)
		else
			push_break_status(`Перерыв: {Format.FormatTime(math.max(0, break_ends_at - now))}`)
		end
	end
end

-- ============================================================
-- Admin / Mod Watcher
-- ============================================================

const function is_watched(player: Player, group_id: number): boolean
	if player == Player then
		return false
	end

	local watched = false
	pcall(function()
		if
			player:GetAttribute("Admin") == true
			or player:GetAttribute("Moderator") == true
			or player:GetAttribute("Mod") == true
			or player:GetAttribute("IsAdmin") == true
		then
			watched = true
		end
	end)
	if watched then
		return true
	end

	if group_id > 0 then
		local rank = 0
		pcall(function()
			rank = player:GetRankInGroup(group_id)
		end)
		if type(rank) == "number" and rank >= 100 then
			return true
		end

		local role: any = nil
		pcall(function()
			role = player:GetRoleInGroup(group_id)
		end)
		if type(role) == "string" then
			const lower = string.lower(role)
			for _, keyword in { "admin", "mod", "owner", "developer", "staff", "manager", "creator" } do
				if string.find(lower, keyword, 1, true) then
					return true
				end
			end
		end
	end

	return false
end

const function server_hop(): boolean
	local sent = false
	pcall(function()
		const g: any = game
		if type(g.HttpGet) ~= "function" then
			return
		end
		const url = `https://games.roblox.com/v1/games/{game.PlaceId}/servers/Public?sortOrder=Asc&limit=100`
		const raw = g:HttpGet(url)
		const decoded = HttpService:JSONDecode(raw)
		const servers = if type(decoded) == "table" then decoded.data else nil
		if type(servers) == "table" then
			for _, server in servers do
				if
					type(server) == "table"
					and type(server.id) == "string"
					and server.id ~= game.JobId
				then
					const playing = tonumber(server.playing) or 0
					const max_players = tonumber(server.maxPlayers) or 0
					if max_players == 0 or playing < max_players then
						TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Player)
						sent = true
						return
					end
				end
			end
		end
	end)

	if not sent then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, Player)
			sent = true
		end)
	end
	return sent
end

local admin_pause_active = false
local admin_absent_since: number? = nil
local admin_alert_cooldown_until = 0
local admin_serverhop_cooldown_until = 0

const function release_admin_pause()
	if admin_pause_active then
		admin_pause_active = false
		admin_absent_since = nil
		Autofarm.Resume("admin")
	end
end

const function admin_watch_tick(now: number)
	if StateConfig.safety_admin_watch ~= true then
		release_admin_pause()
		admin_absent_since = nil
		return
	end

	const group_id = math.floor(tonumber(StateConfig.safety_admin_group) or 0)
	local found_name: string? = nil
	pcall(function()
		for _, other in Players:GetPlayers() do
			if is_watched(other, group_id) then
				found_name = other.Name
				return
			end
		end
	end)

	if not found_name then
		if admin_pause_active then
			if not admin_absent_since then
				admin_absent_since = now
			end
			if now - admin_absent_since >= 15 then
				admin_pause_active = false
				admin_absent_since = nil
				Autofarm.Resume("admin")
				notify("Наблюдатель за админами", "Администратор покинул сервер — фарм возобновлён", "success")
				pcall(Webhook.Event, "Наблюдатель за админами", "Администратор покинул сервер, автофарм возобновлён")
			end
		else
			admin_absent_since = nil
		end
		return
	end

	admin_absent_since = nil
	const action = if StateConfig.safety_admin_action == "Server Hop" then "Server Hop" else "Pause"

	if action == "Server Hop" then
		if now >= admin_serverhop_cooldown_until then
			admin_serverhop_cooldown_until = now + 60
			notify(
				"Наблюдатель за админами",
				string.format("Обнаружен администратор/модератор: %s — смена сервера", found_name),
				"warning"
			)
			pcall(Webhook.Event, "Наблюдатель за админами", string.format("Обнаружен %s. Выполняется смена сервера.", found_name))
			server_hop()
		end
	else
		if not admin_pause_active then
			admin_pause_active = true
			Autofarm.Pause("admin")
			if now >= admin_alert_cooldown_until then
				admin_alert_cooldown_until = now + 10
				notify(
					"Наблюдатель за админами",
					string.format("Обнаружен администратор/модератор: %s — автофарм приостановлен", found_name),
					"warning"
				)
				pcall(Webhook.Event, "Наблюдатель за админами", string.format("Обнаружен %s. Автофарм приостановлен.", found_name))
			end
		end
	end
end

-- ============================================================
-- Start / Cleanup
-- ============================================================

local started = false
local subscriptions: { () -> () } = {}

const function Start()
	if started then
		return
	end
	started = true

	const fps_keys = {
		"safety_fps_boost",
		"safety_fps_particles",
		"safety_fps_trails",
		"safety_fps_decals",
		"safety_fps_shadows",
		"safety_fps_glints",
	}
	for _, id in fps_keys do
		table.insert(
			subscriptions,
			Config.Subscribe(id, function()
				schedule_apply_fps()
			end)
		)
	end

	schedule_apply_fps()

	Tasks.Add("safety_safetween", function()
		while State.Active do
			const ok, err = pcall(function()
				safe_tween_tick(os.clock())
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] safe_tween: {err}`)
			end
			task.wait(0.25)
		end
	end)

	Tasks.Add("safety_autobreak", function()
		while State.Active do
			const ok, err = pcall(function()
				autobreak_tick(os.clock())
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] autobreak: {err}`)
			end
			task.wait(1)
		end
	end)

	Tasks.Add("safety_adminwatch", function()
		while State.Active do
			const ok, err = pcall(function()
				admin_watch_tick(os.clock())
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] admin_watch: {err}`)
			end
			task.wait(1)
		end
	end)

	Tasks.Add("safety_fps", function()
		while State.Active do
			const ok, err = pcall(function()
				prune_fps_saved()
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] fps_prune: {err}`)
			end
			task.wait(10)
		end
	end)
end

const function Cleanup()
	if break_active then
		break_active = false
		Autofarm.Resume("autobreak")
	end
	release_admin_pause()
	restore_fps_all()
	if safe_tween_active then
		safe_tween_active = false
		const humanoid = State.Humanoid
		if clamped_walkspeed and humanoid and type(original_walkspeed) == "number" then
			pcall(function()
				humanoid.WalkSpeed = original_walkspeed
			end)
		end
	end
end

return {
	Start = Start,
	Cleanup = Cleanup,
}
