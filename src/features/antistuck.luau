const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Services = require("@s/services")
const Tasks = require("@s/core/tasks")
const Webhook = require("@s/features/webhook")

const Player = Services.LocalPlayer
const TeleportService = Services.TeleportService

const function notify(title: string, text: string, kind: string?)
	const fn = State.Notify
	if fn then
		pcall(fn, title, text, { Type = kind or "info" })
	end
end

const function jump()
	const humanoid = State.Humanoid
	if humanoid and humanoid.Health > 0 then
		pcall(function()
			humanoid.Jump = true
		end)
	end
end

const function respawn(reason: string)
	const humanoid = State.Humanoid
	if not humanoid then
		return false
	end

	notify("Анти-залипание", reason, "warning")
	pcall(Webhook.Event, "Анти-залипание", reason)

	const ok = pcall(function()
		humanoid.Health = 0
	end)
	return ok
end

const function Start()
	local last_position: Vector3? = nil
	local last_move_at = os.clock()
	local stuck_attempts = 0
	local low_y_since: number? = nil
	local last_respawn_at = 0
	local no_character_since: number? = nil
	local last_teleport_at = 0

	Tasks.Add("extras_antistuck", function()
		while State.Active do
			const ok, err = pcall(function()
				const now = os.clock()
				const root = State.Root
				const humanoid = State.Humanoid

				if StateConfig.extras_antistuck == true and root and humanoid and humanoid.Health > 0 then
					const autofarm = StateConfig.autofarm == true
					const current_task = State.Task1 or State.Task2

					if autofarm and current_task then
						const pos = root.Position
						if last_position and (pos - last_position).Magnitude > 1.5 then
							last_position = pos
							last_move_at = now
							stuck_attempts = 0
						elseif not last_position then
							last_position = pos
							last_move_at = now
						end

						const timeout_value = tonumber(StateConfig.extras_antistuck_timeout) or 45
						const timeout = math.clamp(timeout_value, 15, 120)
						if now - last_move_at >= timeout then
							last_move_at = now
							if stuck_attempts >= 2 then
								stuck_attempts = 0
								if now - last_respawn_at >= 15 then
									last_respawn_at = now
									respawn(string.format("Персонаж застрял %d с — выполняется перезапуск", math.floor(timeout)))
								end
							else
								stuck_attempts += 1
								State.Context.Cancelled = true
								jump()
								notify(
									"Анти-залипание",
									string.format("Персонаж застрял %d с — попытка выйти", math.floor(timeout)),
									"warning"
								)
							end
						end

						const threshold_value = tonumber(StateConfig.extras_antistuck_y) or -50
						const threshold = math.clamp(threshold_value, -120, 0)
						if pos.Y < threshold then
							if not low_y_since then
								low_y_since = now
							end
							if now - low_y_since >= 2 and now - last_respawn_at >= 15 then
								low_y_since = nil
								last_respawn_at = now
								respawn(
									string.format("Персонаж упал ниже %d по Y — выполняется перезапуск", math.floor(threshold))
								)
							end
						else
							low_y_since = nil
						end
					else
						last_position = if root then root.Position else nil
						last_move_at = now
						stuck_attempts = 0
						low_y_since = nil
					end
				else
					last_position = if root then root.Position else nil
					last_move_at = now
					stuck_attempts = 0
					low_y_since = nil
				end

				if StateConfig.extras_autoreconnect == true or StateConfig.auto_rejoin == true then
					const character = Player.Character
					if character == nil or Player.Parent == nil then
						if not no_character_since then
							no_character_since = now
						elseif now - no_character_since >= 10 and now - last_teleport_at >= 30 then
							last_teleport_at = now
							no_character_since = now
							notify("Авто-реконнект", "Персонаж не загружен — переподключение к серверу", "warning")
							pcall(function()
								TeleportService:Teleport(game.PlaceId, Player)
							end)
						end
					else
						no_character_since = nil
					end
				else
					no_character_since = nil
				end
			end)
			if not ok then
				warn(`[Atlas 1.3 RU] antistuck: {err}`)
			end
			task.wait(0.5)
		end
	end)
end

return {
	Start = Start,
}
