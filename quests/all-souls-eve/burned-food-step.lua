local Coords = require("src/coords")
local LocStep = require("src/steps/loc")

---@class BurnedFoodStep: LocStep
local BurnedFoodStep = setmetatable({}, LocStep)
BurnedFoodStep.__index = BurnedFoodStep

---@param helper Helper
---@return BurnedFoodStep
function BurnedFoodStep:new(helper)
  return LocStep.new(self, helper, "Use your cooked food on the bonfire in Harvest Hollow, which turns into ashes.", {
    id.Loc.HALLOWEEN_HUB_FIREMAKING_BONFIRE_MULTI,
    id.Loc.HALLOWEEN_HUB_FIREMAKING_BONFIRE,
    id.Loc.HALLOWEEN_HUB_FIREMAKING_BONFIRE_RED,
    id.Loc.HALLOWEEN_HUB_FIREMAKING_BONFIRE_GREEN,
    id.Loc.HALLOWEEN_HUB_FIREMAKING_BONFIRE_BLUE,
    id.Loc.HALLOWEEN_HUB_FIREMAKING_BONFIRE_PURPLE,
    id.Loc.HALLOWEEN_HUB_FIREMAKING_BONFIRE_WHITE,
  }, Coords.worldPoint(608, 1705, 0))
end

local function findFoodInInventory()
  local inv = Inventory.Find(config.Inv.INV)
  if not inv or not inv.isValid then return nil end

  for i = 1, inv.slotCount do
    local slot = inv:GetSlot(i)
    local obj = slot and slot.obj

    if obj and obj.id >= 0 and slot.count > 0 then
      for _, op in pairs(obj.interfaceOpNames) do
        if op:lower() == "eat" then return obj.id end
      end
    end
  end
end

function BurnedFoodStep:refresh()
  if not self.iconItemId then self:addIcon(findFoodInInventory()) end
  LocStep.refresh(self)
end

return BurnedFoodStep
