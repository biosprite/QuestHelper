local WidgetStep = require("src/steps/widget")

local SUB_KEY = "get-ozan1-heavyweight"

---@class StolenHeartsScaleStep: WidgetStep
---@field heaviest integer?
local StolenHeartsScaleStep = setmetatable({}, WidgetStep)
StolenHeartsScaleStep.__index = StolenHeartsScaleStep

---@param helper Helper
function StolenHeartsScaleStep:new(helper) return WidgetStep.new(self, helper, "Drag weight number ? to the inventory icon.", {}, "static") end

function StolenHeartsScaleStep:_checkHeaviest()
  local v = var.VarPlayer.OZAN1_HEAVY_WEIGHT
  if v and v.value ~= 0 then self:_setHeaviestWeight(v.value) end
end

function StolenHeartsScaleStep:_setHeaviestWeight(i)
  self.heaviest = i
  self:setText(formatStr("Drag weight number {} to the inventory icon.", i))
  self.staticIds = { id.Component[formatStr("OZAN1_SCALES_PUZZLE__WEIGHT{}", i)], id.Component.OZAN1_SCALES_PUZZLE__TAKE_WEIGHT }
  Event.VarTransmit.Unsubscribe(SUB_KEY)
end

function StolenHeartsScaleStep:startUp()
  WidgetStep.startUp(self)
  self:_checkHeaviest()
  if self.heaviest then return end

  Event.VarTransmit.Subscribe(SUB_KEY, function(e)
    local name = e.var.configName
    if name == "OZAN1_HEAVY_WEIGHT" or name == "OZAN_TEMP_VARP1" then self:_checkHeaviest() end
  end)
end

function StolenHeartsScaleStep:shutDown()
  Event.VarTransmit.Unsubscribe(SUB_KEY)
  WidgetStep.shutDown(self)
end

return StolenHeartsScaleStep
