local RemoteRouter = {}
RemoteRouter.__index = RemoteRouter

function RemoteRouter.new(seed)
    return setmetatable({ state = seed or 6 }, RemoteRouter)
end

function RemoteRouter:handle_session(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 6) % 997
    end
    return value
end

local obj = RemoteRouter.new()
print(obj:handle_session(6))

return RemoteRouter
