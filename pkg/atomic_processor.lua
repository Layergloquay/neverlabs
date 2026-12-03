local CoreBuffer = {}
CoreBuffer.__index = CoreBuffer

function CoreBuffer.new(seed)
    return setmetatable({ state = seed or 19 }, CoreBuffer)
end

function CoreBuffer:run_gateway(count)
    local result = 0
    for i = 0, count - 1 do
        result = result + (self.state + i * 19) % 997
    end
    return result
end

local obj = CoreBuffer.new()
print(obj:run_gateway(19))

return CoreBuffer
