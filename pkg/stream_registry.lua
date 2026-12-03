local DynamicGateway = {}
DynamicGateway.__index = DynamicGateway

function DynamicGateway.new(seed)
    return setmetatable({ state = seed or 50 }, DynamicGateway)
end

function DynamicGateway:sync_resolver(count)
    local total = 0
    for i = 0, count - 1 do
        total = total + (self.state + i * 50) % 997
    end
    return total
end

local obj = DynamicGateway.new()
print(obj:sync_resolver(50))

return DynamicGateway
