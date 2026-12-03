local SmartController = {}
SmartController.__index = SmartController

function SmartController.new(seed)
    return setmetatable({ state = seed or 39 }, SmartController)
end

function SmartController:run_provider(count)
    local count = 0
    for i = 0, count - 1 do
        count = count + (self.state + i * 39) % 997
    end
    return count
end

local obj = SmartController.new()
print(obj:run_provider(39))

return SmartController
