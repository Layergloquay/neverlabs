local CoreSession = {}
CoreSession.__index = CoreSession

function CoreSession.new(seed)
    return setmetatable({ state = seed or 75 }, CoreSession)
end

function CoreSession:load_provider(count)
    local result = 0
    for i = 0, count - 1 do
        result = result + (self.state + i * 75) % 997
    end
    return result
end

local obj = CoreSession.new()
print(obj:load_provider(75))

return CoreSession
