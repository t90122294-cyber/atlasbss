-- Humanizer: smooth arc + slight jitter for humanoid movement.
const Config = require("@s/core/config")
const StateConfig = Config.State

local phase = 0

const function enabled(): boolean
	return StateConfig.safety_humanizer == true
end

const function level(): number
	const value = tonumber(StateConfig.safety_humanizer_jitter)
	if not value then
		return 3
	end
	return math.clamp(value, 1, 10)
end

const function angle(): number
	if not enabled() then
		return 0
	end

	const strength = level()
	phase += 0.06 + strength * 0.012
	const smooth = math.sin(phase) * math.rad(strength * 1.8)
	const noise = (math.random() * 2 - 1) * math.rad(strength * 0.35)
	return smooth + noise
end

const function rotate(direction: Vector3, yaw: number): Vector3
	if yaw == 0 then
		return direction
	end

	const c, s = math.cos(yaw), math.sin(yaw)
	return Vector3.new(direction.X * c - direction.Z * s, direction.Y, direction.X * s + direction.Z * c)
end

const function move(humanoid: Humanoid, direction: Vector3)
	if enabled() and direction.Magnitude > 0.01 then
		humanoid:Move(rotate(direction, angle()), false)
	else
		humanoid:Move(direction, false)
	end
end

return {
	Enabled = enabled,
	Angle = angle,
	Move = move,
}
