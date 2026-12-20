--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Types = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Types"))

local playerProfiles: { [number]: Types.PlayerData } = {}

local function onPlayerAdded(player: Player)
	playerProfiles[player.UserId] = {
		Coins = 0,
		Level = 1,
		Inventory = {},
	}
	print(("[Server] Profile initialized for %s"):format(player.Name))
end

local function onPlayerRemoving(player: Player)
	playerProfiles[player.UserId] = nil
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)
