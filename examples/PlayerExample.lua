
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Toolkit = ReplicatedStorage:WaitForChild("LuauDeveloperToolkit")
local PlayerUtils = require(Toolkit.Player.PlayerUtils)

Players.PlayerAdded:Connect(function(player)
    print("Player joined:", player.Name)

    player.CharacterAdded:Connect(function(character)
        local humanoid = PlayerUtils.getHumanoid(character)
        local rootPart = PlayerUtils.getRootPart(character)

        if humanoid and rootPart then
            print(player.Name .. " has spawned successfully.")
            print("Health:", humanoid.Health)
            print("Position:", rootPart.Position)
        end
    end)
end)

