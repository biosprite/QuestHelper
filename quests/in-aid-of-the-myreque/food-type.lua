local VarRequirement = require("src/requirements/var")

---@class IAMFoodType: VarRequirement
local IAMFoodType = setmetatable({}, VarRequirement)
IAMFoodType.__index = IAMFoodType

---@return IAMFoodType
function IAMFoodType:new() return VarRequirement.new(self, "BURGH_FOOD_TYPE") end

return IAMFoodType
