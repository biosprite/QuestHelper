local Class = require("src/class")

---@class Helper
---@field new fun(...): Helper
---@field name string
---@field topStep Step The active root step. This step can have children (leafs), e.g. with conditional steps
---@field steps Step[]
local Helper = Class()

function Helper:init()
  self.steps = {}
  self.name = "Helper"
end

---@return boolean
function Helper:start() return true end
function Helper:stop() end
function Helper:advance(_) end
function Helper:tick() end

function Helper:getCurrentLeaf()
  if not self.topStep then return nil end
  return self.topStep:getActiveStep()
end

---@param overlay Overlay
function Helper:render(overlay)
  local leaf = self:getCurrentLeaf()
  if leaf then leaf:render(overlay) end
end

return Helper
