-- Shared autofarm pause controller so features do not resume farm during another feature's hold.
const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")

type Hold = {
	Was: boolean,
}

const holds: { [string]: Hold } = {}
const locks: { [string]: boolean } = {}

const function Pause(reason: string): boolean
	const existing = holds[reason]
	if existing then
		return existing.Was
	end

	const was = StateConfig.autofarm == true
	holds[reason] = { Was = was }

	if was then
		pcall(function()
			Config.Set("autofarm", false)
		end)
		State.Context.Cancelled = true
	end

	return was
end

const function Resume(reason: string)
	const hold = holds[reason]
	if not hold then
		return
	end
	holds[reason] = nil

	if not hold.Was then
		return
	end

	for _, other in holds do
		if other.Was then
			return
		end
	end

	if State.Active then
		pcall(function()
			Config.Set("autofarm", true)
		end)
	end
end

const function IsHeld(reason: string): boolean
	return holds[reason] ~= nil
end

const function AnyHeld(): boolean
	return next(holds) ~= nil
end

-- Locks ensure two features never move the character at the same time.
const function Acquire(reason: string): boolean
	for key in locks do
		if key ~= reason then
			return false
		end
	end
	locks[reason] = true
	return true
end

const function Release(reason: string)
	locks[reason] = nil
end

const function IsBusy(): boolean
	return next(locks) ~= nil
end

return {
	Pause = Pause,
	Resume = Resume,
	IsHeld = IsHeld,
	AnyHeld = AnyHeld,

	Acquire = Acquire,
	Release = Release,
	IsBusy = IsBusy,
}
