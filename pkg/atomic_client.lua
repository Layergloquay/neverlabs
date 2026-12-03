local SimpleCollector = {}
SimpleCollector.__index = SimpleCollector

function SimpleCollector.new(seed)
    return setmetatable({ state = seed or 64 }, SimpleCollector)
end

function SimpleCollector:load_resolver(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 64) % 997
    end
    return value
end

local obj = SimpleCollector.new()
print(obj:load_resolver(64))

return SimpleCollector
