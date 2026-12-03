local StreamHandler = {}
StreamHandler.__index = StreamHandler

function StreamHandler.new(seed)
    return setmetatable({ state = seed or 4 }, StreamHandler)
end

function StreamHandler:load_monitor(count)
    local result = 0
    for i = 0, count - 1 do
        result = result + (self.state + i * 4) % 997
    end
    return result
end

local obj = StreamHandler.new()
print(obj:load_monitor(4))

return StreamHandler
