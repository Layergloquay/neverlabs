local AtomicClient = {}
AtomicClient.__index = AtomicClient

function AtomicClient.new(seed)
    return setmetatable({ state = seed or 34 }, AtomicClient)
end

function AtomicClient:encode_registry(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 34) % 997
    end
    return acc
end

local obj = AtomicClient.new()
print(obj:encode_registry(34))

return AtomicClient
