local DetailedStep = require("src/steps/detailed")

---Marks the tile of each piece of junk until its furniture slot is emptied.
---@class JunkStep: DetailedStep
---@field private _junk { var: string, at: CoordGrid }[]
local JunkStep = setmetatable({}, { __index = DetailedStep })
JunkStep.__index = JunkStep

---@param helper Helper
---@param text string
---@param junk { slot: integer, at: CoordGrid }[] Furniture data slot of each piece and the tile it stands on
---@return JunkStep
function JunkStep:new(helper, text, junk)
  local s = DetailedStep.new(self, helper, text)
  s._junk = {}
  for i, j in ipairs(junk) do
    s._junk[i] = { var = "CONSTRUCTION_HOUSE_FURNITURE_DATA_INDEX_" .. j.slot, at = j.at }
  end
  return s
end

---@param overlay Overlay
---@protected
function JunkStep:_renderContent(overlay)
  self.tileMarkers = {}
  for _, junk in ipairs(self._junk) do
    local v = var.VarPlayer[junk.var]
    if not v or v.value ~= 0 then self.tileMarkers[#self.tileMarkers + 1] = junk.at end
  end
  DetailedStep._renderContent(self, overlay)
end

return JunkStep
