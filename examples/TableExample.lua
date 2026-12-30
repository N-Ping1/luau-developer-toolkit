
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Toolkit = ReplicatedStorage:WaitForChild("LuauDeveloperToolkit")
local TableUtils = require(Toolkit.Utilities.TableUtils)

local original = {
    "Apple",
    "Banana",
    "Apple",
    "Orange"
}

local uniqueItems = TableUtils.removeDuplicates(original)

print("Original count:", TableUtils.count(original))
print("Unique count:", TableUtils.count(uniqueItems))

for index, item in ipairs(uniqueItems) do
    print(index, item)
end

