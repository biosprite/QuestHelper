local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local ObjStep = require("src/steps/obj")
local Requirement = require("src/requirements/requirement")
local RotationPuzzle = require("quests/sliskes-endgame/rotation-puzzle")

local MaskPuzzle = {}
local clockwise = { "sw", "nw", "ne", "se" }
local counterClockwise = { "se", "ne", "nw", "sw" }
local names = { sw = "south-west", nw = "north-west", ne = "north-east", se = "south-east" }
local faces = { "neutral", "happy", "sad", "broken" }

---@class MaskPuzzleAction: Requirement
---@field select fun(): Step
---@field target Step
local MaskPuzzleAction = setmetatable({}, { __index = Requirement })
MaskPuzzleAction.__index = MaskPuzzleAction

function MaskPuzzleAction:_check() return self.select() == self.target end

---@param helper Helper
function MaskPuzzle.new(helper)
  local loc, obj = id.Loc, id.Obj
  local maskIds = {
    empty = loc.QUEST_ENDGAME_SHADOWCORNER_EMPTY,
    neutral = loc.QUEST_ENDGAME_SHADOWCORNER_NEUTRAL,
    happy = loc.QUEST_ENDGAME_SHADOWCORNER_HAPPY,
    sad = loc.QUEST_ENDGAME_SHADOWCORNER_SAD,
    broken = loc.QUEST_ENDGAME_SHADOWCORNER_BROKEN,
  }
  local items = {
    neutral = { obj.QUEST_ENDGAME_PUZZLE_MASK_NEUTRAL, "Mask of Indifference" },
    happy = { obj.QUEST_ENDGAME_PUZZLE_MASK_HAPPY, "Mask of Glee" },
    sad = { obj.QUEST_ENDGAME_PUZZLE_MASK_SAD, "Mask of Sorrow" },
    broken = { obj.QUEST_ENDGAME_PUZZLE_MASK_BROKEN, "Broken mask" },
  }
  local itemIds = {}
  for _, item in pairs(items) do
    itemIds[#itemIds + 1] = item[1]
  end
  local fourMasks = ItemRequirement:new("Four puzzle masks", itemIds, 4)
  local scene = RotationPuzzle.roomScene(maskIds, loc.QUEST_ENDGAME_SHADOWCASTER_TAKE)
  local panel = LocStep:new(helper, "Read the solution panel to reveal the clue.", loc.QUEST_ENDGAME_PUZZLE_SOLUTION_PANEL)
  local steps = {
    step = ConditionalStep:new(helper, panel),
    readPanel = panel,
    clues = {},
    solutions = {},
    take = {},
    place = {},
    fourMasks = fourMasks,
    ground = {},
  }
  -- Ground masks belong to this room, not another nearby copy of the puzzle.
  local groundTick, groundMasks
  local function groundInRoom()
    if groundTick == Requirement.tick() then return groundMasks end
    groundTick, groundMasks = Requirement.tick(), {}
    local current = scene()
    local far = math.huge --[[@as number]]
    local minX, maxX, minZ, maxZ = far, -far, far, -far
    local level
    for _, corner in ipairs(clockwise) do
      local caster = current.casters[corner]
      if not caster then return groundMasks end
      local c = caster.coordGrid
      level = c.level
      minX, maxX = math.min(minX, c.x), math.max(maxX, c.x)
      minZ, maxZ = math.min(minZ, c.z), math.max(maxZ, c.z)
    end
    for _, face in ipairs(faces) do
      local found = {}
      for _, entity in ipairs(ObjStackList.ByConfigID(items[face][1]) or {}) do
        local c = entity.coordGrid
        if entity.isValid and c and c.level == level and c.x >= minX - 2 and c.x <= maxX + 2 and c.z >= minZ - 2 and c.z <= maxZ + 2 then
          found[#found + 1] = entity
        end
      end
      groundMasks[face] = found
    end
    return groundMasks
  end
  for _, face in ipairs(faces) do
    ---@type ObjStep
    local target = ObjStep:new(helper, "Pick up the " .. items[face][2] .. " from the ground before replacing the masks.", items[face][1])
    -- Use the same room-scoped entities for the highlight and step selection.
    target:setObjectProvider(function() return groundInRoom()[face] or {} end)
    steps.ground[face] = target
  end
  -- Shared across clues in this room; inventory decreases during placement.
  local collected = false
  for i, clue in ipairs(RotationPuzzle.clues) do
    local waiting = DetailedStep:new(helper, "Wait for the puzzle to complete; check the four projections if it remains unsolved.")
    local loading = DetailedStep:new(helper, "Wait for all four casters and their projections to appear.")
    local missing = DetailedStep:new(helper, "Collect all four puzzle masks in your inventory before replacing them.")
    local take, place = {}, {}
    steps.take[i], steps.place[i] = take, place
    for _, corner in ipairs(clockwise) do
      take[corner] = LocStep:new(
        helper,
        "Take the mask from the " .. names[corner] .. " caster. Collect all four masks clockwise.",
        loc.QUEST_ENDGAME_SHADOWCASTER_TAKE
      )
      local face = clue.faces[corner]
      if face ~= "empty" then
        local item = items[face]
        local needed = ItemRequirement:new(item[2], item[1], 1):setHighlightInInventory(true)
        place[corner] = LocStep:new(
          helper,
          "Use the " .. item[2] .. " on the " .. names[corner] .. " caster. Replace masks counter-clockwise.",
          loc.QUEST_ENDGAME_SHADOWCASTER_TAKE,
          nil,
          needed
        ):addIcon(item[1])
      else
        place[corner] = LocStep:new(
          helper,
          "Remove the mask from the " .. names[corner] .. " caster; this corner must stay empty.",
          loc.QUEST_ENDGAME_SHADOWCASTER_TAKE
        )
      end
    end
    local function select()
      local current = scene()
      for _, corner in ipairs(clockwise) do
        if not current.casters[corner] or not current.faces[corner] then return loading end
        take[corner]:addCoords(current.casters[corner].coordGrid)
        place[corner]:addCoords(current.casters[corner].coordGrid)
      end
      if not collected then
        local empty = true
        for _, corner in ipairs(clockwise) do
          if current.faces[corner] ~= "empty" then
            empty = false
            break
          end
        end
        if empty then
          local ground = groundInRoom()
          for _, face in ipairs(faces) do
            if #ground[face] > 0 then return steps.ground[face] end
          end
          if fourMasks:check() then collected = true end
        end
        if not collected then
          for _, corner in ipairs(clockwise) do
            if current.faces[corner] ~= "empty" then return take[corner] end
          end
          return missing
        end
      end
      for _, corner in ipairs(counterClockwise) do
        if current.faces[corner] ~= clue.faces[corner] then
          -- Remove an incorrect attached mask before asking for its replacement.
          if current.faces[corner] ~= "empty" then return take[corner] end
          return place[corner]
        end
      end
      return waiting
    end
    local solution = ConditionalStep:new(helper, waiting)
    local requirements = solution:getAllRequirements()
    requirements[#requirements + 1] = fourMasks
    local targets = { loading, missing }
    for _, corner in ipairs(clockwise) do
      targets[#targets + 1], targets[#targets + 2] = take[corner], place[corner]
    end
    for _, face in ipairs(faces) do
      targets[#targets + 1] = steps.ground[face]
    end
    for _, target in ipairs(targets) do
      local action = Requirement.new(MaskPuzzleAction, "")
      action.select, action.target = select, target
      solution:addStep(action, target)
    end
    local requirement = DialogRequirement:new(clue.aliases or clue.text, true, true)
    steps.clues[i], steps.solutions[i] = requirement, solution
    steps.step:addStep(requirement, solution)
  end
  return steps
end

return MaskPuzzle
