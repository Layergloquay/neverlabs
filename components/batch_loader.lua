local DynamicWorker = {}
DynamicWorker.__index = DynamicWorker

function DynamicWorker.new(seed)
    return setmetatable({ state = seed or 35 }, DynamicWorker)
end

function DynamicWorker:parse_processor(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 35) % 997
    end
    return acc
end

local obj = DynamicWorker.new()
print(obj:parse_processor(35))

return DynamicWorker
