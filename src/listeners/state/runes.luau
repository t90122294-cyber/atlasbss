const Types = require("@s/types")

export type RuneEntry = {
	read ID: number,
	CFrame: CFrame?,
	Shape: string?,
	Scale: number?,
	Closed: boolean?,
	LastUsed: number?,
	Cooldown: number?,
	Busy: boolean?,
	SilentSince: number?,
	GlowOwed: unknown?,
	Field: string?,
}

export type RuneData = {
	read Name: string,
	read ID: number?,
	read Position: Vector3?,
	read Field: string?,
	read Shapes: { string }?,
	read Cooldown: number?,
	read Scale: number?,
	Shape: string?,
	Sealed: boolean?,
	ReadyAt: number?,
	Busy: boolean?,
	LastUsed: number?,
	Entry: RuneEntry?,
}

export type RuneEventData = {
	read Name: string,
	read Action: string?,
	read ID: number?,
	read Position: Vector3?,
	read StartedAt: number,
	EndsAt: number?,
	Shape: string?,
	Field: string?,
	UserId: number?,
	Data: { [string]: unknown }?,
}

export type RunesState = {
	Rune: { [Instance]: RuneData? },
	RuneEntry: { [number]: RuneEntry? },
	RuneEvent: RuneEventData?,
}

return function(items: Types.ItemsState)
	items.Rune = {}
	items.RuneEntry = {}
	items.RuneEvent = nil
end
