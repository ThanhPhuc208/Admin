local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local function initializeAdmin(character)
	local humanoid = character:WaitForChild("Humanoid", 10)
	if humanoid then
		humanoid.WalkSpeed = 40
		humanoid.JumpPower = 100
		humanoid.MaxHealth = math.huge
		humanoid.Health = math.huge
		
		humanoid.HealthChanged:Connect(function(health)
			if health < math.huge then
				humanoid.Health = math.huge
			end
		end)
	end
end

if player.Character then
	initializeAdmin(player.Character)
end
player.CharacterAdded:Connect(initializeAdmin)

RunService.Stepped:Connect(function()
	local character = player.Character
	if character then
		for _, part in pairs(character:GetChildren()) do
			if part:IsA("BasePart") and part.CanCollide == true then
				if part.Name ~= "UpperTorso" and part.Name ~= "LowerTorso" and part.Name ~= "HumanoidRootPart" then
					part.CanCollide = false
				end
			end
		end
	end
end)

