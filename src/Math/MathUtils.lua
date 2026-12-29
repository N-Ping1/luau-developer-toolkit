
--[[
    Luau Developer Toolkit
    Module: MathUtils
    Description: Reusable mathematical functions.
]]

local MathUtils = {}

-- Restricts a number to a specified range.
function MathUtils.clamp(value, minimum, maximum)
    assert(minimum <= maximum, "Minimum cannot exceed maximum")

    return math.clamp(value, minimum, maximum)
end

-- Linearly interpolates between two numbers.
function MathUtils.lerp(startValue, endValue, alpha)
    return startValue + (endValue - startValue) * alpha
end

-- Rounds a number to a specified number of decimal places.
function MathUtils.round(value, decimalPlaces)
    decimalPlaces = decimalPlaces or 0

    local multiplier = 10 ^ decimalPlaces

    return math.floor(value * multiplier + 0.5) / multiplier
end

-- Converts a value from one range to another.
function MathUtils.mapRange(value, inputMin, inputMax, outputMin, outputMax)
    assert(inputMin ~= inputMax, "Input range cannot be zero")

    local alpha = (value - inputMin) / (inputMax - inputMin)

    return MathUtils.lerp(outputMin, outputMax, alpha)
end

-- Calculates the percentage of a value.
function MathUtils.percentage(value, total)
    assert(total ~= 0, "Total cannot be zero")

    return (value / total) * 100
end

-- Checks whether a number is within a specified range.
function MathUtils.isWithinRange(value, minimum, maximum)
    return value >= minimum and value <= maximum
end

-- Converts degrees to radians.
function MathUtils.toRadians(degrees)
    return math.rad(degrees)
end

-- Converts radians to degrees.
function MathUtils.toDegrees(radians)
    return math.deg(radians)
end

return MathUtils

