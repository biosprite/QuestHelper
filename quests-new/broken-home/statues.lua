local Coords = require("src/coords")
local Requirement = require("src/requirements/requirement")

---@class StatueLayout: Requirement
---@field coords CoordGrid[]
local StatueLayout = setmetatable({}, Requirement)
StatueLayout.__index = StatueLayout

---@param coords CoordGrid[]
---@return StatueLayout
function StatueLayout:new(coords)
  local r = Requirement.new(self, "Statue layout")
  r.coords = { table.unpack(coords) }
  return r
end

---@return boolean
function StatueLayout:_check()
  local occupied = {}
  for _, npc in ipairs(NPCList.ByConfigID(id.NPC.HOUSE_PUZZLE_STATUE) or {}) do
    if npc.isValid then
      local c = npc.coordGrid
      occupied[c.level .. ":" .. c.x .. ":" .. c.z] = true
    end
  end
  for _, coord in ipairs(self.coords) do
    local c = Coords.resolve(coord)
    if not c or not occupied[c.level .. ":" .. c.x .. ":" .. c.z] then return false end
  end
  return true
end

return StatueLayout
