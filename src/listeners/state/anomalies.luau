const Types = require("@s/types")

export type FieldAnomalyData = {
	read Name: string,
	read Kind: string?,
	read Field: string?,
	read Position: Vector3?,
	read StartedAt: number,
	EndsAt: number?,
	State: string?,

	Level: number?,
	Need: number?,
	Meter: number?,
	Progress: number?,

	Score: number?,
	ScoreNeed: number?,
	Good: number?,

	PulseAt: number?,
	PulseSpan: number?,
	Tenacious: boolean?,
	Writhing: boolean?,
	Target: Instance?,
}

export type AnomalyEventData = {
	read Name: string,
	read Action: string?,
	read Kind: string?,
	read Field: string?,
	read Position: Vector3?,
	read StartedAt: number,
	EndsAt: number?,
	Duration: number?,
	TimeLeft: number?,
	Level: number?,
	Good: number?,
	Status: string?,
	Data: { [string]: unknown }?,
}

export type AnomaliesState = {
	FieldAnomaly: { [Instance]: FieldAnomalyData? },
	AnomalyEvent: AnomalyEventData?,
}

return function(items: Types.ItemsState)
	items.FieldAnomaly = {}
	items.AnomalyEvent = nil
end
