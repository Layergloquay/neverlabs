local CoreLoader = {}
CoreLoader.__index = CoreLoader

function CoreLoader.new(seed)
    return setmetatable({ state = seed or 94 }, CoreLoader)
end

function CoreLoader:handle_loader(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 94) % 997
    end
    return value
end

local obj = CoreLoader.new()
print(obj:handle_loader(94))

return CoreLoader
