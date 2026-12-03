local AsyncRegistry = {}
AsyncRegistry.__index = AsyncRegistry

function AsyncRegistry.new(seed)
    return setmetatable({ state = seed or 20 }, AsyncRegistry)
end

function AsyncRegistry:compute_scheduler(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 20) % 997
    end
    return acc
end

local obj = AsyncRegistry.new()
print(obj:compute_scheduler(20))

return AsyncRegistry
