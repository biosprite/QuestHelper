local LocStep = require("src/steps/loc")
local Shapes = require("src/render/shapes")

---The four wraiths are named by colour rather than sharing one name, so each is asked for in turn.
local VORTICES = { "Blue vortex", "Red vortex", "Green vortex", "Grey vortex" }

--TODO: Remove in the future
---A loc step that also boxes the vortices drifting round it. They move, so their tiles are worked
---out again every frame rather than marked once on the step.
---@class RMVortexStep: LocStep
local RMVortexStep = setmetatable({}, LocStep)
RMVortexStep.__index = RMVortexStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param ids integer | integer[]
---@param at CoordGrid
---@return T
function RMVortexStep:new(helper, text, ids, at) return LocStep.new(self, helper, text, ids, at) end

---Where each vortex is standing now, as a tile the overlay can draw. A vortex is wider than one
---tile and reports its middle, so the box comes off its bounding box, half the width each axis.
---@return { c: CoordFine, id: string, w: integer, l: integer }[]
function RMVortexStep:vortexTiles()
  local tiles = {}
  for _, name in ipairs(VORTICES) do
    for _, npc in ipairs(NPCList.ByName(name) or {}) do
      local bb = npc.aabb
      if bb ~= nil then
        local w, l = math.max(bb.width, Shapes.TILE_SIZE), math.max(bb.length, Shapes.TILE_SIZE)
        local c = CoordFine.new(npc.coordGrid.level, npc.position)
        c.position = c.position - Vector3.new(w / 2, 0, l / 2)
        tiles[#tiles + 1] = { c = c, id = "vortex:" .. tostring(npc.uid), w = w, l = l }
      end
    end
  end
  return tiles
end

function RMVortexStep:_renderContent(overlay)
  LocStep._renderContent(self, overlay)
  self:_renderDynamicTiles(overlay, self:vortexTiles(), true)
end

return RMVortexStep
