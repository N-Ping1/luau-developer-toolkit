
--[[
    Luau Developer Toolkit
    Module: PlayerUtils
    Description: Player and character helper functions.
]]

local Players = game:GetService("Players")

local PlayerUtils = {}

-- Gets a player's character.
function PlayerUtils.getCharacter(player)
    assert(typeof(player) == "Instance" and player:IsA("Player"),
        "Expected a Player instance")

    return player.Character
end

-- Gets a character's Humanoid.
function PlayerUtils.getHumanoid(character)
    if not character or not character:IsA("Model") then
        return nil
    end

    return character:FindFirstChildOfClass("Humanoid")
end

-- Gets a character's HumanoidRootPart.
function PlayerUtils.getRootPart(character)
    if not character or not character:IsA("Model") then
        return nil
    end

    return character:FindFirstChild("HumanoidRootPart")
end

-- Checks whether a player has a living character.
function PlayerUtils.isAlive(player)
    local character = PlayerUtils.getCharacter(player)

    if not character then
        return false
    end

    local humanoid = PlayerUtils.getHumanoid(character)

    return humanoid ~= nil and humanoid.Health > 0
end

-- Gets all currently connected players.
function PlayerUtils.getAllPlayers()
    return Players:GetPlayers()
end

-- Gets the number of connected players.
function PlayerUtils.getPlayerCount()
    return #Players:GetPlayers()
end

-- Finds a player by their exact username.
function PlayerUtils.findPlayer(username)
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Name == username then
            return player
        end
    end

    return nil
end

return PlayerUtils

