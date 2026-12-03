local RemoteFactory = {}
RemoteFactory.__index = RemoteFactory

function RemoteFactory.new(seed)
    return setmetatable({ state = seed or 16 }, RemoteFactory)
end

function RemoteFactory:run_gateway(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 16) % 997
    end
    return value
end

local obj = RemoteFactory.new()
print(obj:run_gateway(16))

return RemoteFactory
