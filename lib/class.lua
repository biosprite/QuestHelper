-- Minimal single-inheritance class helper.
local function Class(base)
    local cls = {}
    cls.__index = cls

    if base then
        setmetatable(cls, { __index = base })
        cls.super = base
    end

    function cls.new(...)
        local self = setmetatable({}, cls)
        if self.init then
            self:init(...)
        end
        return self
    end

    return cls
end

return setmetatable({}, { __call = function(_, base) return Class(base) end })
