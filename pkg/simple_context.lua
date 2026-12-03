local SharedSession = {}
SharedSession.__index = SharedSession

function SharedSession.new(seed)
    return setmetatable({ state = seed or 21 }, SharedSession)
end

function SharedSession:dispatch_engine(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 21) % 997
    end
    return acc
end

local obj = SharedSession.new()
print(obj:dispatch_engine(21))

return SharedSession
