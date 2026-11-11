local LocStep = require("src/steps/loc")

---The doorways that can be sealed: all of them but the one the added room hangs off. Every doorway
---is the same loc, and the game only keeps which one joins the rooms as a tile.
---@class OuterDoorwayStep: LocStep
local OuterDoorwayStep = setmetatable({}, { __index = LocStep })
OuterDoorwayStep.__index = OuterDoorwayStep

---@param helper Helper
---@param text string
---@param locIds integer[]
---@return OuterDoorwayStep
function OuterDoorwayStep:new(helper, text, locIds) return LocStep.new(self, helper, text, locIds) end

---@protected
function OuterDoorwayStep:resolve()
  local locs = LocStep.resolve(self)
  local door = var.VarPlayer["CONSTRUCTION_HOUSE_MOUSESPACE_ROOM_DOOR_COORD"]
  local value = door and door.value
  if type(value) ~= "userdata" then return locs end
  local joined = value --[[@as CoordGrid]]

  -- The tile is on one side of the shared wall and the other room's doorway is on the next tile.
  local outer = {}
  for _, loc in ipairs(locs) do
    local at = loc.coordGrid
    if math.abs(at.x - joined.x) > 1 or math.abs(at.z - joined.z) > 1 then outer[#outer + 1] = loc end
  end
  return outer
end

return OuterDoorwayStep
