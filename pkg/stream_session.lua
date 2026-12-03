local SmartLoader = {}
SmartLoader.__index = SmartLoader

function SmartLoader.new(seed)
    return setmetatable({ state = seed or 43 }, SmartLoader)
end

function SmartLoader:render_adapter(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 43) % 997
    end
    return acc
end

local obj = SmartLoader.new()
print(obj:render_adapter(43))

return SmartLoader
