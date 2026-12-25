const Types = require("@s/types")

export type SeasonalItemData = {
	read Name: string,
	read ClassName: string?,
	read Position: Vector3?,
	Field: string?,
	ExpiresAt: number?,
	Active: boolean?,
}

export type SeasonalEventData = {
	read Name: string,
	read Position: Vector3?,
	read StartedAt: number,
	EndsAt: number?,
	Data: { [string]: unknown }?,
}

export type SeasonalState = {
	Seasonal: { [Instance]: SeasonalItemData? },
	SeasonalEvent: SeasonalEventData?,
	IsBeesmas: boolean,
	BeesmasDeadline: number?,
}

return function(items: Types.ItemsState)
	items.Seasonal = {}
	items.SeasonalEvent = nil
	items.IsBeesmas = false
	items.BeesmasDeadline = nil
end
