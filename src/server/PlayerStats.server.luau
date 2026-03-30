local Players = game.Players

-- Leaderstats
Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder", player)
	leaderstats.Name = "leaderstats"

	local coins = Instance.new("IntValue", leaderstats)
	coins.Name = "Coins"
end)

-- Coins
local coinsFolder = workspace:WaitForChild("MainGame"):WaitForChild("Coins")

for _, coin in pairs(coinsFolder:GetChildren()) do
	local touched = coin:FindFirstChild("Touched")

	-- Make sure coin is never solid (no bumping)
	coin.CanCollide = false

	coin.Touched:Connect(function(hit)
		local player = Players:GetPlayerFromCharacter(hit.Parent)

		if player and touched and not touched.Value then
			touched.Value = true

			local randomAmount = math.random(1, 5)
			player.leaderstats.Coins.Value += randomAmount

			coin.Transparency = 0.75
			coin.CanTouch = false

			-- Regenerate 5 seconds
			task.delay(5, function()
				touched.Value = false
				coin.Transparency = 0
				coin.CanTouch = true
				
				-- keep this false so player never bumps into it
				coin.CanCollide = false
			end)
		end
	end)
end