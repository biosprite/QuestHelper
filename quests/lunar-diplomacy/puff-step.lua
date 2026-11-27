local Coords = require("src/coords")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")

local wp = Coords.worldPoint

local COLUMNS = { "LUNAR_FLOOR_COL_A", "LUNAR_FLOOR_COL_B", "LUNAR_FLOOR_COL_C", "LUNAR_FLOOR_COL_D" }
local ROWS = 8
local FIRST_PUFF = wp(1731, 5106, 2)
local GAP = 3
local EDGE_GAP = 2

---Highlights the dream puffs still ahead on the Memorisation path. The arrow goes to the nearest
---highlighted puff, which is the next one to jump on.
---@class LunarPuffStep: LocStep
local PuffStep = setmetatable({}, LocStep)
PuffStep.__index = PuffStep

local NEIGHBOURS = { { 0, 1 }, { 1, 0 }, { -1, 0 }, { 0, -1 } }

---The puffs that hold you, from the vars, in the order you cross them, and then the far edge: the
---path is one chain of neighbouring puffs, starting in the row nearest the start.
---@return CoordGrid[]
function PuffStep.path()
  local holds = {}
  for column, name in ipairs(COLUMNS) do
    holds[column] = {}
    local bits = var.VarPlayer[name].value
    for row = 1, ROWS do
      holds[column][row] = bits & (1 << (ROWS - row)) ~= 0
    end
  end

  local column, row
  for c = 1, #COLUMNS do
    if holds[c][1] then
      column, row = c, 1
    end
  end
  local path, seen = {}, {}
  while column do
    seen[column * ROWS + row] = true
    path[#path + 1] = wp(FIRST_PUFF.x + (column - 1) * GAP, FIRST_PUFF.z - (row - 1) * GAP, FIRST_PUFF.level)
    local from = { column, row }
    column, row = nil, nil
    for _, step in ipairs(NEIGHBOURS) do
      local c, r = from[1] + step[1], from[2] + step[2]
      if holds[c] and holds[c][r] and not seen[c * ROWS + r] then
        column, row = c, r
        break
      end
    end
  end
  local last = path[#path]
  if last then path[#path + 1] = wp(last.x, last.z - EDGE_GAP, last.level) end
  return path
end

---@generic T
---@param self T
---@param helper Helper
---@return T
function PuffStep:new(helper)
  return LocStep.new(
    self,
    helper,
    "Memorisation: cross the chasm on the highlighted dream puffs, then jump onto the far edge. The arrow points at the next one.",
    { id.Loc.QUEST_LUNAR_DREAM_PUFF_PLATFORM_MULTI, id.Loc.QUEST_LUNAR_JUMPGAME_EDGE_DUMMY }
  )
end

---The puffs after the one you stand on, or the whole path while you are on the edge.
---@return CoordGrid[]
function PuffStep:puffsAhead()
  local path = PuffStep.path()
  local at = Player.GetEntity().coordGrid
  local from = 1
  for i, puff in ipairs(path) do
    local c = Coords.resolve(puff) or puff
    if c.x == at.x and c.z == at.z and c.level == at.level then from = i + 1 end
  end
  return { table.unpack(path, from) }
end

---@return LocEntity[]
---@protected
function PuffStep:resolve()
  if not Player.IsAvailable() then return {} end
  local ahead = self:puffsAhead()
  if #ahead == 0 then return {} end
  self:addCoords(ahead)
  return LocStep.resolve(self)
end

---Met once Ethereal Guide has set out a path.
---@return Requirement
function PuffStep.started()
  local set = {}
  for i, name in ipairs(COLUMNS) do
    set[i] = VarRequirement:new(name, 1, ">=")
  end
  return Logic.OR(table.unpack(set))
end

return PuffStep
