const OnChange = require("@s/core/config").OnChange
const State = require("@s/state")
const Locale = require("@s/locale/ru")

OnChange("discord_copy", function()
	const ok, err = pcall(setclipboard, "discord.gg/KevBAZ3SE9")
	const notify = State.Notify
	if not notify then
		return
	end

	if ok then
		notify(Locale.t("Discord"), Locale.t("Copied the invite! (discord.gg/KevBAZ3SE9)"), { Type = "success" })
	else
		notify(Locale.t("Discord"), string.format("Не удалось скопировать: %s", tostring(err)), { Type = "error" })
	end
end)

return nil
