
--[[
    Luau Developer Toolkit
    Module: DataUtils
    Description: Basic data validation utilities.
]]

local DataUtils = {}

-- Checks whether a value is a finite number.
function DataUtils.isFiniteNumber(value)
    return typeof(value) == "number"
        and value == value
        and value ~= math.huge
        and value ~= -math.huge
end

-- Checks whether a table is an array with consecutive numeric keys.
function DataUtils.isArray(target)
    if typeof(target) ~= "table" then
        return false
    end

    local count = 0

    for key in pairs(target) do
        if typeof(key) ~= "number"
            or key < 1
            or key % 1 ~= 0 then
            return false
        end

        count += 1
    end

    return count == #target
end

-- Checks whether a value matches an expected Luau type.
function DataUtils.hasType(value, expectedType)
    return typeof(value) == expectedType
end

-- Validates whether a table contains required keys.
function DataUtils.hasRequiredKeys(target, requiredKeys)
    if typeof(target) ~= "table"
        or typeof(requiredKeys) ~= "table" then
        return false
    end

    for _, key in ipairs(requiredKeys) do
        if target[key] == nil then
            return false
        end
    end

    return true
end

-- Checks whether a string is non-empty.
function DataUtils.isNonEmptyString(value)
    return typeof(value) == "string"
        and string.match(value, "%S") ~= nil
end

-- Validates a value against a custom function.
function DataUtils.validate(value, validator)
    assert(typeof(validator) == "function",
        "Expected a validation function")

    local success, result = pcall(validator, value)

    return success and result == true
end

return DataUtils

