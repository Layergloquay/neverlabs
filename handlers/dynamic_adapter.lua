local SecureWorker = {}
SecureWorker.__index = SecureWorker

function SecureWorker.new(seed)
    return setmetatable({ state = seed or 4 }, SecureWorker)
end

function SecureWorker:handle_dispatcher(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 4) % 997
    end
    return acc
end

local obj = SecureWorker.new()
print(obj:handle_dispatcher(4))

return SecureWorker
