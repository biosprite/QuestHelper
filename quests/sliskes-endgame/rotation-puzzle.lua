local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local LocStep = require("src/steps/loc")
local Requirement = require("src/requirements/requirement")

local RotationPuzzle = {}

-- Shared by the rotation, projection and mask replacement variants.
-- Directions describe the clue's solution; these are not hard-coded world tiles.
RotationPuzzle.clues = {
  {
    text = "Misery loves company",
    solution = "Give all four casters sad faces.",
    faces = { nw = "sad", ne = "sad", sw = "sad", se = "sad" },
  },
  {
    text = "You and I are beautifully broken",
    solution = "Give the north casters broken faces and the south casters sad faces.",
    faces = { nw = "broken", ne = "broken", sw = "sad", se = "sad" },
  },
  {
    text = "When the sun rises, we are happy",
    solution = "Give the east casters happy faces and the west casters sad faces.",
    faces = { nw = "sad", ne = "happy", sw = "sad", se = "happy" },
  },
  {
    text = "I'm bored of helping you",
    aliases = { "I'm bored of helping you", "I am bored of helping you" },
    solution = "Set north-west to neutral, north-east to happy, south-east to sad, and south-west to broken.",
    faces = { nw = "neutral", ne = "happy", sw = "broken", se = "sad" },
  },
  {
    text = "I'm not a morning person",
    aliases = { "I'm not a morning person", "I am not a morning person" },
    solution = "Give the east casters sad faces and leave the west casters without masks.",
    faces = { nw = "empty", ne = "sad", sw = "empty", se = "sad" },
  },
  {
    text = "Never let anyone see what you truly feel. They will use it against you.",
    solution = "Give all four casters neutral faces.",
    faces = { nw = "neutral", ne = "neutral", sw = "neutral", se = "neutral" },
  },
}

-- The solution panel is on the south side of the observed rotation room.
-- Start on its left, then walk clockwise around the four world-space corners.
local cornerOrder = { "sw", "nw", "ne", "se" }
local cornerNames = { sw = "south-west", nw = "north-west", ne = "north-east", se = "south-east" }

---@class RotationRoomScene
---@field casters table<string, LocEntity>
---@field faces table<string, string>

---@class CasterMismatch: Requirement
---@field scene fun(): RotationRoomScene
---@field corner string
---@field face string
---@field target LocStep
local CasterMismatch = setmetatable({}, { __index = Requirement })
CasterMismatch.__index = CasterMismatch

function CasterMismatch:_check()
  local scene = self.scene()
  for _, corner in ipairs(cornerOrder) do
    if not scene.faces[corner] then return false end
  end
  local caster = scene.casters[self.corner]
  if not caster then return false end
  self.target:addCoords(caster.coordGrid)
  return scene.faces[self.corner] ~= nil and scene.faces[self.corner] ~= self.face
end

-- Match projections by corner rather than assuming a numeric rotation means a face.
---@param maskIds table<string, integer>
---@param casterId integer?
---@return fun(): RotationRoomScene
local function roomScene(maskIds, casterId)
  local tick
  ---@type RotationRoomScene
  local scene = { casters = {}, faces = {} }
  return function()
    if tick == Requirement.tick() then return scene end
    tick = Requirement.tick()
    scene = { casters = {}, faces = {} }
    if not Player.IsAvailable() then return scene end
    local origin = Player.GetEntity().coordGrid
    if not origin then return scene end
    -- Filter settings are independently optional; the generated API stub marks
    -- every field required, so build the partial settings before passing them.
    local filter = {
      coordGrid = origin,
      range = 20,
      sameLevel = true,
      ---@param entity LocEntity
      func = function(entity) return not entity.isHidden end,
    }
    local actors = LocList.Filter(filter) or {}
    local casters, projections = {}, {}
    for _, actor in ipairs(actors) do
      if actor.configID == (casterId or id.Loc.QUEST_ENDGAME_SHADOWCASTER_ROTATE) then casters[#casters + 1] = actor end
      for face, config in pairs(maskIds) do
        if actor.configID == config then projections[#projections + 1] = { actor = actor, face = face } end
      end
    end
    -- Wait for all four casters; partial scene loading must not advance the puzzle.
    if #casters ~= 4 then return scene end
    local far = math.huge --[[@as number]]
    local minX, maxX, minZ, maxZ = far, -far, far, -far
    for _, actor in ipairs(casters) do
      local c = actor.coordGrid
      minX, maxX = math.min(minX, c.x), math.max(maxX, c.x)
      minZ, maxZ = math.min(minZ, c.z), math.max(maxZ, c.z)
    end
    if minX == maxX or minZ == maxZ then return scene end
    local cx, cz = (minX + maxX) / 2, (minZ + maxZ) / 2
    local function corner(c) return (c.z > cz and "n" or "s") .. (c.x > cx and "e" or "w") end
    for _, actor in ipairs(casters) do
      local key = corner(actor.coordGrid)
      if scene.casters[key] then return { casters = {}, faces = {} } end
      scene.casters[key] = actor
    end
    for _, projection in ipairs(projections) do
      local c = projection.actor.coordGrid
      if c.level == origin.level and c.x >= minX - 2 and c.x <= maxX + 2 and c.z >= minZ - 2 and c.z <= maxZ + 2 then
        scene.faces[corner(c)] = projection.face
      end
    end
    return scene
  end
end

---@class ShadowPuzzleSteps
---@field step ConditionalStep
---@field readPanel LocStep
---@field rotate LocStep
---@field takeMask LocStep
---@field masks table<string, LocStep>
---@field projection LocStep
---@field clues DialogRequirement[]
---@field solutions ConditionalStep[]
---@field casters table<string, LocStep>[]

-- Call once per room so a clue latched in A13 cannot select M2C10's solution.
-- LocStep finds live objects by ID. No authored coordinates or addCoords filters
-- are used: the sample world's positions change with placement and orientation.
---@param helper Helper
---@return ShadowPuzzleSteps
function RotationPuzzle.new(helper)
  local loc = id.Loc
  local maskIds = {
    empty = loc.QUEST_ENDGAME_SHADOWCORNER_EMPTY,
    neutral = loc.QUEST_ENDGAME_SHADOWCORNER_NEUTRAL,
    happy = loc.QUEST_ENDGAME_SHADOWCORNER_HAPPY,
    sad = loc.QUEST_ENDGAME_SHADOWCORNER_SAD,
    broken = loc.QUEST_ENDGAME_SHADOWCORNER_BROKEN,
  }
  local lampIds = {
    loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_LEFT,
    loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_LEFT_NOLIGHT,
    loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_LEFT_NOMASK,
    loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_RIGHT,
    loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_TOP_LEFT,
    loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_TOP_RIGHT,
  }
  local panel = LocStep:new(helper, "Read the solution panel to reveal the clue.", loc.QUEST_ENDGAME_PUZZLE_SOLUTION_PANEL)
  ---@type ShadowPuzzleSteps
  local steps = {
    step = ConditionalStep:new(helper, panel),
    readPanel = panel,
    rotate = LocStep:new(helper, "Rotate a shadow caster.", loc.QUEST_ENDGAME_SHADOWCASTER_ROTATE),
    takeMask = LocStep:new(helper, "Take or replace a shadow caster mask.", loc.QUEST_ENDGAME_SHADOWCASTER_TAKE),
    projection = LocStep:new(helper, "Adjust the shadow caster projections to match the clue.", lampIds),
    masks = {},
    clues = {},
    solutions = {},
    casters = {},
  }
  for face, actor in pairs(maskIds) do
    steps.masks[face] = LocStep:new(helper, "Inspect the " .. face .. " mask position.", actor)
  end
  local scene = roomScene(maskIds)
  for i, clue in ipairs(RotationPuzzle.clues) do
    local requirement = DialogRequirement:new(clue.aliases or clue.text, true, true)
    local waiting = DetailedStep:new(
      helper,
      "Wait for the puzzle to complete. If it has not completed, check that all four projections are visible and match the clue."
    )
    local solution = ConditionalStep:new(helper, waiting)
    steps.casters[i] = {}
    for _, corner in ipairs(cornerOrder) do
      local face = clue.faces[corner]
      local target = LocStep:new(
        helper,
        "Rotate the " .. cornerNames[corner] .. " caster until its projection is " .. face .. ".",
        loc.QUEST_ENDGAME_SHADOWCASTER_ROTATE
      )
      steps.casters[i][corner] = target
      local mismatch = Requirement.new(CasterMismatch, "")
      mismatch.scene, mismatch.corner, mismatch.face, mismatch.target = scene, corner, face, target
      solution:addStep(mismatch, target)
    end
    steps.clues[i], steps.solutions[i] = requirement, solution
    steps.step:addStep(requirement, solution)
  end
  return steps
end

RotationPuzzle.roomScene = roomScene

return RotationPuzzle
