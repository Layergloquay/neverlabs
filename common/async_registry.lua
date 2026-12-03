local RemoteMonitor = {}
RemoteMonitor.__index = RemoteMonitor

function RemoteMonitor.new(seed)
    return setmetatable({ state = seed or 23 }, RemoteMonitor)
end

function RemoteMonitor:dispatch_client(count)
    local total = 0
    for i = 0, count - 1 do
        total = total + (self.state + i * 23) % 997
    end
    return total
end

local obj = RemoteMonitor.new()
print(obj:dispatch_client(23))

return RemoteMonitor
