-- Coin Collector
-- Put this in ServerScriptService as a regular Script.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local COIN_COUNT = 30      -- how many coins exist at once
local AREA_SIZE = 100      -- coins spawn within this square area
local RESPAWN_TIME = 5     -- seconds before a collected coin comes back

-- Give each player a leaderboard with a Coins stat
Players.PlayerAdded:Connect(function(player)
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 0
	coins.Parent = stats

	stats.Parent = player
end)

local function spawnCoin()
	local coin = Instance.new("Part")
	coin.Name = "Coin"
	coin.Shape = Enum.PartType.Cylinder
	coin.Size = Vector3.new(0.5, 3, 3)
	coin.Color = Color3.fromRGB(255, 200, 0)
	coin.Material = Enum.Material.Neon
	coin.Anchored = true
	coin.CanCollide = false

	local x = math.random(-AREA_SIZE / 2, AREA_SIZE / 2)
	local z = math.random(-AREA_SIZE / 2, AREA_SIZE / 2)
	coin.CFrame = CFrame.new(x, 3, z) * CFrame.Angles(0, 0, math.rad(90))
	coin.Parent = Workspace

	local collected = false
	coin.Touched:Connect(function(hit)
		if collected then
			return
		end

		local player = Players:GetPlayerFromCharacter(hit.Parent)
		if not player then
			return
		end

		collected = true
		player.leaderstats.Coins.Value += 1
		coin:Destroy()

		task.wait(RESPAWN_TIME)
		spawnCoin()
	end)
end

for _ = 1, COIN_COUNT do
	spawnCoin()
end