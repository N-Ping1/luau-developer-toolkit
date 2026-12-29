
--[[
    Luau Developer Toolkit
    Module: TableUtils
    Description: Common table manipulation utilities.
]]

local TableUtils = {}

-- Creates a shallow copy of a table.
function TableUtils.shallowCopy(original)
    assert(typeof(original) == "table", "Expected a table")

    local copy = {}

    for key, value in pairs(original) do
        copy[key] = value
    end

    return copy
end

-- Creates a deep copy, including nested tables.
function TableUtils.deepCopy(original, seen)
    assert(typeof(original) == "table", "Expected a table")

    seen = seen or {}

    if seen[original] then
        return seen[original]
    end

    local copy = {}
    seen[original] = copy

    for key, value in pairs(original) do
        local copiedKey = key
        local copiedValue = value

        if typeof(key) == "table" then
            copiedKey = TableUtils.deepCopy(key, seen)
        end

        if typeof(value) == "table" then
            copiedValue = TableUtils.deepCopy(value, seen)
        end

        copy[copiedKey] = copiedValue
    end

    return copy
end

-- Checks whether a table contains any entries.
function TableUtils.isEmpty(target)
    assert(typeof(target) == "table", "Expected a table")

    return next(target) == nil
end

-- Counts the number of entries in a table.
function TableUtils.count(target)
    assert(typeof(target) == "table", "Expected a table")

    local total = 0

    for _ in pairs(target) do
        total += 1
    end

    return total
end

-- Checks whether a table contains a specific value.
function TableUtils.contains(target, searchValue)
    assert(typeof(target) == "table", "Expected a table")

    for _, value in pairs(target) do
        if value == searchValue then
            return true
        end
    end

    return false
end

-- Removes duplicate values from an array.
function TableUtils.removeDuplicates(array)
    assert(typeof(array) == "table", "Expected a table")

    local result = {}
    local seen = {}

    for _, value in ipairs(array) do
        if not seen[value] then
            seen[value] = true
            table.insert(result, value)
        end
    end

    return result
end

-- Merges two tables into a new table.
-- Values in the second table take priority.
function TableUtils.merge(first, second)
    assert(typeof(first) == "table", "Expected first argument to be a table")
    assert(typeof(second) == "table", "Expected second argument to be a table")

    local result = TableUtils.shallowCopy(first)

    for key, value in pairs(second) do
        result[key] = value
    end

    return result
end

return TableUtils

