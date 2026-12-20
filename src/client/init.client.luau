--!strict
local Players = game:GetService("Players")

local localPlayer = Players.LocalPlayer

local function initClient()
	print(("[Client] Framework ready for %s"):format(localPlayer.Name))
end

initClient()
