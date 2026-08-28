local WidgetStep = require("src/steps/widget")

---@class StolenHeartsScaleStep: WidgetStep
---@field heaviest integer?
local StolenHeartsScaleStep = setmetatable({}, WidgetStep)
StolenHeartsScaleStep.__index = StolenHeartsScaleStep

---@param helper Helper
function StolenHeartsScaleStep:new(helper)
  local s = WidgetStep.new(self, helper, "Drag weight number ? to the inventory icon.", {}, "static")

  local v = var.VarPlayer.OZAN1_HEAVY_WEIGHT
  if v and v.value ~= 0 then
    s:_setHeaviestWeight(v.value)
  else
    Event.VarTransmit.Subscribe("get-ozan1-heavyweight", function(e)
      if e.var.configName == "OZAN1_HEAVY_WEIGHT" then
        s:_setHeaviestWeight(e.newValue)
      elseif e.var.configName == "OZAN_TEMP_VARP1" then
        v = var.VarPlayer.OZAN1_HEAVY_WEIGHT
        if v and v.value ~= 0 then s:_setHeaviestWeight(v.value) end
      end
    end)
  end

  return s
end

function StolenHeartsScaleStep:_setHeaviestWeight(i)
  self.heaviest = i
  self:setText(formatStr("Drag weight number {} to the inventory icon.", i))
  self.staticIds = { id.Component[formatStr("OZAN1_SCALES_PUZZLE__WEIGHT{}", i)], id.Component.OZAN1_SCALES_PUZZLE__TAKE_WEIGHT }
  Event.VarTransmit.Unsubscribe("get-ozan1-heavyweight")
end

function StolenHeartsScaleStep:shutDown()
  Event.VarTransmit.Unsubscribe("get-ozan1-heavyweight")
  WidgetStep.shutDown(self)
end

return StolenHeartsScaleStep
