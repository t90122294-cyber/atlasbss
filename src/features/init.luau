const BlackScreen = require("@s/features/black_screen")
const Stats = require("@s/features/stats")
const Webhook = require("@s/features/webhook")
const Profiles = require("@s/features/profiles")
const Consumables = require("@s/features/consumables")
const RareHunter = require("@s/features/rare_hunter")
const AntiStuck = require("@s/features/antistuck")
const Safety = require("@s/features/safety")
const Beesmas = require("@s/features/beesmas_auto")

const function try(name: string, fn: () -> ())
	const ok, err = pcall(fn)
	if not ok then
		warn(`[Atlas 1.3 RU] {name}: {err}`)
	end
end

const START_MODULES: { { any } } = {
	{ "black_screen", BlackScreen },
	{ "stats", Stats },
	{ "webhook", Webhook },
	{ "consumables", Consumables },
	{ "rare_hunter", RareHunter },
	{ "antistuck", AntiStuck },
	{ "safety", Safety },
	{ "beesmas_auto", Beesmas },
}

local started = false

const function Start()
	if started then
		return
	end
	started = true

	const _profiles = Profiles

	for _, entry in START_MODULES do
		const name = entry[1]
		const module = entry[2]
		try(`start:{name}`, function()
			if type(module) == "table" and type(module.Start) == "function" then
				module.Start()
			end
		end)
	end
end

const function Cleanup()
	try("black_screen cleanup", function()
		BlackScreen.Cleanup()
	end)
	try("safety cleanup", function()
		Safety.Cleanup()
	end)
	try("beesmas cleanup", function()
		Beesmas.Cleanup()
	end)
end

return {
	Start = Start,
	Cleanup = Cleanup,
}
