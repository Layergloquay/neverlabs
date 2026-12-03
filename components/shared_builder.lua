local SharedSession = {}
SharedSession.__index = SharedSession

function SharedSession.new(seed)
    return setmetatable({ state = seed or 70 }, SharedSession)
end

function SharedSession:sync_resolver(count)
    local count = 0
    for i = 0, count - 1 do
        count = count + (self.state + i * 70) % 997
    end
    return count
end

local obj = SharedSession.new()
print(obj:sync_resolver(70))

return SharedSession
