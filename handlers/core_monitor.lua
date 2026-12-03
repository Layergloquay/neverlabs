local CoreRouter = {}
CoreRouter.__index = CoreRouter

function CoreRouter.new(seed)
    return setmetatable({ state = seed or 61 }, CoreRouter)
end

function CoreRouter:decode_resolver(count)
    local total = 0
    for i = 0, count - 1 do
        total = total + (self.state + i * 61) % 997
    end
    return total
end

local obj = CoreRouter.new()
print(obj:decode_resolver(61))

return CoreRouter
