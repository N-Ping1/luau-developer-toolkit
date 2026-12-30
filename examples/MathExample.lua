
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Toolkit = ReplicatedStorage:WaitForChild("LuauDeveloperToolkit")
local MathUtils = require(Toolkit.Math.MathUtils)

local result = MathUtils.lerp(0, 100, 0.5)

print("Interpolated value:", result)

local percentage = MathUtils.percentage(25, 100)

print("Percentage:", percentage .. "%")

local rounded = MathUtils.round(12.5678, 2)

print("Rounded number:", rounded)

