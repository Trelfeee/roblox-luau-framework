--!strict
export type PlayerData = {
	Coins: number,
	Level: number,
	Inventory: { string },
}

export type FrameworkConfig = {
	DebugMode: boolean,
	DefaultCoins: number,
}

local Types = {}
return Types
