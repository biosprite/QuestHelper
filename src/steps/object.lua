-- ObjectStep: highlight a scenery object (a "loc") to interact with.
local DetailedStep = require("src/steps/detailed")

---@class ObjectStep: DetailedStep
---@field locIds integer[]
local ObjectStep = setmetatable({}, DetailedStep)
ObjectStep.__index = ObjectStep

---@generic T
---@param self T
---@param helper Helper
---@param locIds integer | integer[]
---@param coord CoordGrid?
---@param text string?
---@return T
function ObjectStep:new(helper, text, locIds, coord, ...)
  local s = DetailedStep.new(self, helper, text or "", coord, ...)
  s.locIds = type(locIds) == "table" and locIds or { locIds }

  return s
end

function ObjectStep:addAlternateObjects(...)
  for _, id in ipairs({ ... }) do
    self.locIds[#self.locIds + 1] = id
  end
  return self
end

---@param overlay Overlay
function ObjectStep:render(overlay)
  -- TODO: add object highlighting when possible
end

return ObjectStep
