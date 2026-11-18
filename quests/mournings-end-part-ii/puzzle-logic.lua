local CheckRequirement = require("quests/mournings-end-part-ii/check-requirement")
local Data = require("quests/mournings-end-part-ii/data")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")

local PuzzleLogic = {}

---@class ME2PuzzleRequirement
---@field name string
---@field id integer
---@field collectorVar string
---@field requirement string

-- All items used in puzzles and associated data.
---@type table<string, ME2PuzzleRequirement>
PuzzleLogic.puzzleItems = {
  ["mirror"] = {
    name = "Hand mirror",
    id = Data.obj_HandMirror,
    collectorVar = "MOURNING_TEMPLE_MIRRORS_RESET_TRAY",
    requirement = "objreq_HandMirror",
  },
  ["yellow crystal"] = {
    name = "Yellow crystal",
    id = Data.obj_YellowCrystal,
    collectorVar = "MOURNING_TEMPLE_BLUE_CRYSTAL_RESET_TRAY",
    requirement = "objreq_YellowCrystal",
  },
  ["cyan crystal"] = {
    name = "Cyan crystal",
    id = Data.obj_CyanCrystal,
    collectorVar = "MOURNING_TEMPLE_RED_CRYSTAL_RESET_TRAY",
    requirement = "objreq_CyanCrystal",
  },
  ["fractured crystal (horizontal)"] = {
    name = "Fractured crystal (horizontal)",
    id = Data.obj_FracturedCrystalH,
    collectorVar = "MOURNING_TEMPLE_FRACTURED_CRYSTAL_1_RESET_TRAY",
    requirement = "objreq_FracturedCrystalH",
  },
  ["blue crystal"] = {
    name = "Blue crystal",
    id = Data.obj_BlueCrystal,
    collectorVar = "MOURNING_TEMPLE_ORANGE_CRYSTAL_RESET_TRAY",
    requirement = "objreq_BlueCrystal",
  },
  ["fractured crystal (vertical)"] = {
    name = "Fractured crystal (vertical)",
    id = Data.obj_FracturedCrystalV,
    collectorVar = "MOURNING_TEMPLE_FRACTURED_CRYSTAL_2_RESET_TRAY",
    requirement = "objreq_FracturedCrystalV",
  },
}

-- For each puzzle, the quantities of  each object needed
PuzzleLogic.puzzleRequirements = {
  [1] = { ["mirror"] = 4, ["yellow crystal"] = 1 },
  [2] = { ["mirror"] = 6, ["yellow crystal"] = 1, ["cyan crystal"] = 1 },
  [3] = { ["mirror"] = 8, ["yellow crystal"] = 1, ["cyan crystal"] = 1 },
  [4] = { ["mirror"] = 10, ["yellow crystal"] = 1, ["cyan crystal"] = 1, ["fractured crystal (horizontal)"] = 1 },
  [5] = {
    ["mirror"] = 10,
    ["yellow crystal"] = 1,
    ["cyan crystal"] = 1,
    ["fractured crystal (horizontal)"] = 1,
    ["blue crystal"] = 1,
  },
  [6] = {
    ["mirror"] = 10,
    ["yellow crystal"] = 1,
    ["cyan crystal"] = 1,
    ["fractured crystal (horizontal)"] = 1,
    ["blue crystal"] = 1,
  },
  [7] = {
    ["mirror"] = 13,
    ["yellow crystal"] = 1,
    ["cyan crystal"] = 1,
    ["fractured crystal (horizontal)"] = 1,
    ["blue crystal"] = 1,
    ["fractured crystal (vertical)"] = 1,
  },
}

PuzzleLogic.puzzleSteps = {}

----- { required object , pillar , pillar location guidance , mirror rotation guidance , variable for completeness , variable result , variable comparison } -----
PuzzleLogic.puzzleSteps[1] = {
  {
    "mirror",
    Data.loc_Pillar2_9,
    "the pillar next to the collector",
    "so the long side is facing north.",
    "MOURNING_LIGHT_TEMPLE_2_7_9",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar2_7,
    "the next pillar to the north",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_2_6_7",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar2_6,
    "the next pillar to the west",
    "so there is a line from north-east to south-west.",
    "MOURNING_LIGHT_TEMPLE_2_6_11",
    7,
    "==",
  },
  {
    "yellow crystal",
    Data.loc_Pillar2_11,
    "the next pillar to the south",
    "",
    "MOURNING_LIGHT_TEMPLE_2_11_15",
    2,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar2_15,
    "the next pillar to the south",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_2_15_EAST",
    2,
    "==",
  },
  pillarsComplete = 5,
}

PuzzleLogic.puzzleSteps[2] = {
  {
    "mirror",
    Data.loc_Pillar2_15,
    "the pillar next to the ladder on the south wall",
    "",
    "MOURNING_LIGHT_TEMPLE_2_15_EAST",
    2,
    "~=",
  },
  {
    "yellow crystal",
    Data.loc_Pillar2_11,
    "the next pillar to the north",
    "",
    "MOURNING_LIGHT_TEMPLE_2_11_15",
    2,
    "~=",
  },
  { "mirror", Data.loc_Pillar2_6, "the next pillar to the north", "", "MOURNING_LIGHT_TEMPLE_2_6_11", 7, "~=" },
  PuzzleLogic.puzzleSteps[1][1], -- Repeat puzzle 1 step 1
  PuzzleLogic.puzzleSteps[1][2], -- Repeat puzzle 1 step 2
  {
    "cyan crystal",
    Data.loc_Pillar2_6,
    "the pillar where the paths cross, south of the blocked corridor",
    "",
    "MOURNING_LIGHT_TEMPLE_2_5_6",
    4,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar2_5,
    "the next pillar to the west",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_2_2_5",
    4,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar2_2,
    "the next pillar to the north",
    "so there is a line from south-west to north-east.",
    "MOURNING_LIGHT_TEMPLE_2_2_3",
    4,
    "==",
  },
  {
    "yellow crystal",
    Data.loc_Pillar2_3,
    "the next pillar to the east, next to the ladder on the north wall",
    "",
    "MOURNING_LIGHT_TEMPLE_2_3_EAST",
    3,
    "==",
  },
  pillarsComplete = 9,
}

PuzzleLogic.puzzleSteps[3] = {
  PuzzleLogic.puzzleSteps[2][4],
  PuzzleLogic.puzzleSteps[2][5],
  PuzzleLogic.puzzleSteps[2][6],
  PuzzleLogic.puzzleSteps[2][7],
  PuzzleLogic.puzzleSteps[2][8],
  {
    "yellow crystal",
    Data.loc_Pillar2_3,
    "the pillar next to the ladder on the north wall",
    "",
    "MOURNING_LIGHT_TEMPLE_2_3_EAST",
    3,
    "~=",
  },
  {
    "mirror",
    Data.loc_Pillar2_3,
    "the same pillar",
    "so the long side is facing east.",
    "MOURNING_LIGHT_TEMPLE_2_3_UP",
    4,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_3,
    "the pillar next to the ladder on the north side of the top floor",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_3_2_3",
    4,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_1,
    "the pillar in the north-west of the top floor",
    "so the long side is facing east.",
    "MOURNING_LIGHT_TEMPLE_1_1_UP",
    5,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar1_1,
    "the pillar in the north-west of the bottom floor",
    "",
    "MOURNING_LIGHT_TEMPLE_1_1_SOUTH",
    5,
    "==",
  },
  pillarsComplete = 10,
}

PuzzleLogic.puzzleSteps[4] = {
  PuzzleLogic.puzzleSteps[3][1],
  PuzzleLogic.puzzleSteps[3][2],
  {
    "cyan crystal",
    Data.loc_Pillar2_6,
    "the pillar on the middle floor where the paths cross, south of the blocked corridor",
    "",
    "MOURNING_LIGHT_TEMPLE_2_5_6",
    4,
    "~=",
  },
  { "yellow crystal", Data.loc_Pillar2_6, "the same pillar", "", "MOURNING_LIGHT_TEMPLE_2_5_6", 2, "==" },
  {
    "mirror",
    Data.loc_Pillar2_5,
    "the next pillar to the west",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_2_2_5",
    2,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar2_2,
    "the next pillar to the north",
    "so there is a line from south-west to north-east.",
    "MOURNING_LIGHT_TEMPLE_2_2_3",
    2,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar2_3,
    "the next pillar to the east",
    "so the long side is facing east.",
    "MOURNING_LIGHT_TEMPLE_2_3_UP",
    2,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_3,
    "the pillar next to the ladder on the north side of the top floor",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_3_2_3",
    2,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_1,
    "the pillar in the north-west of the top floor",
    "so there is a line from north-east to south-west.",
    "MOURNING_LIGHT_TEMPLE_3_1_8",
    1,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_13,
    "the pillar in the south-west of the top floor",
    "so the long side is facing north.",
    "MOURNING_LIGHT_TEMPLE_1_13_UP",
    1,
    "==",
  },
  pillarsComplete = 10,
}

PuzzleLogic.puzzleSteps[5] = {
  PuzzleLogic.puzzleSteps[1][1],
  PuzzleLogic.puzzleSteps[1][2],
  PuzzleLogic.puzzleSteps[1][3],
  PuzzleLogic.puzzleSteps[1][4],
  PuzzleLogic.puzzleSteps[1][5],
  { "blue crystal", Data.loc_Pillar2_16, "the pillar in the south-east of the middle floor", "" },
  pillarsComplete = 6,
}

PuzzleLogic.puzzleSteps[6] = {
  {
    "mirror",
    Data.loc_Pillar2_15,
    "the pillar next to the ladder on the south wall",
    "",
    "MOURNING_LIGHT_TEMPLE_2_15_EAST",
    0,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar2_6,
    "the pillar on the middle floor where the paths cross, south of the blocked corridor",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_2_6_UP",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_6,
    "the pillar north-east of the north stairs on the top floor",
    "so the long side is facing south.",
    "MOURNING_LIGHT_TEMPLE_3_6_11",
    7,
    "==",
  },
  {
    "fractured crystal (horizontal)",
    Data.loc_Pillar3_11,
    "the pillar south-east of the south stairs on the top floor",
    "",
    {
      { "MOURNING_LIGHT_TEMPLE_3_11_15", 7, "==" },
      { "MOURNING_LIGHT_TEMPLE_3_11_12", 7, "==" },
      { "MOURNING_LIGHT_TEMPLE_3_10_11", 7, "==" },
    },
  },
  {
    "mirror",
    Data.loc_Pillar3_10,
    "the next pillar to the west",
    "so the long side is facing east.",
    "MOURNING_LIGHT_TEMPLE_2_10_UP",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_15,
    "the pillar next to the ladder on the south wall on the top floor",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_3_15_16",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_16,
    "the pillar in the south-east of the top floor",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_2_16_UP",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar1_10,
    "one pillar south and one pillar west of the stairs on the bottom floor",
    "so the long side is facing north.",
    "MOURNING_LIGHT_TEMPLE_1_10_14",
    3,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar1_14,
    "the next pillar to the south",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_1_14_EAST",
    3,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar1_16,
    "the pillar in the south-east of the bottom floor",
    "so the long side is facing south.",
    "MOURNING_LIGHT_TEMPLE_1_16_NORTH",
    5,
    "==",
  },
  pillarsComplete = 10,
}

PuzzleLogic.puzzleSteps[7] = {
  PuzzleLogic.puzzleSteps[1][1],
  {
    "mirror",
    Data.loc_Pillar2_7,
    "the next pillar to the north",
    "so the long side is facing south.",
    "MOURNING_LIGHT_TEMPLE_1_7_UP",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar1_7,
    "the pillar north of the stairs and crystal on the bottom floor",
    "so the long side is facing east.",
    "MOURNING_LIGHT_TEMPLE_1_6_7",
    7,
    "==",
  },
  {
    "fractured crystal (vertical)",
    Data.loc_Pillar1_6,
    "the next pillar to the west",
    "",
    {
      { "MOURNING_LIGHT_TEMPLE_1_6_7", 7, "==" },
      { "MOURNING_LIGHT_TEMPLE_1_6_11", 7, "==" },
      { "MOURNING_LIGHT_TEMPLE_1_3_6", 7, "==" },
    },
  },
  {
    "mirror",
    Data.loc_Pillar1_3,
    "the pillar directly north (go round the corridor)",
    "so the long side is facing north.",
    "MOURNING_LIGHT_TEMPLE_1_3_UP",
    7,
    "==",
  },
  {
    "fractured crystal (horizontal)",
    Data.loc_Pillar1_11,
    "one pillar south and one pillar west of the stairs on the bottom floor",
    "",
    {
      { "MOURNING_LIGHT_TEMPLE_1_10_11", 7, "==" },
      { "MOURNING_LIGHT_TEMPLE_1_11_12", 7, "==" },
      { "MOURNING_LIGHT_TEMPLE_1_11_SOUTH", 7, "==" },
    },
  },
  {
    "mirror",
    Data.loc_Pillar1_10,
    "the next pillar to the west",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_1_10_UP",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar1_12,
    "the pillar to the south of the stairs and crystal on the bottom floor",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_1_12_UP",
    7,
    "==",
  },
  {
    "yellow crystal",
    Data.loc_Pillar2_3,
    "the pillar to the west of the pillar next to the ladder on the north wall on the middle floor",
    "",
    "MOURNING_LIGHT_TEMPLE_2_3_UP",
    2,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_3,
    "the pillar next to the ladder on the north wall on the top floor",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_3_2_3",
    2,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_12,
    "the pillar south of the black crystal on the top floor",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_3_11_12",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_11,
    "the next pillar to the west",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_3_6_11",
    7,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_10,
    "the next pillar to the west",
    "so the long side is facing west.",
    "MOURNING_LIGHT_TEMPLE_3_10_WEST",
    3,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_6,
    "the pillar north-east of the north stairs on the top floor",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_3_5_6",
    7,
    "==",
  },
  {
    "blue crystal",
    Data.loc_Pillar3_5,
    "the next pillar to the west",
    "",
    "MOURNING_LIGHT_TEMPLE_3_5_WEST",
    5,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_1,
    "the pillar in the north-west of the top floor",
    "so there is a line from south-west to north-east.",
    "MOURNING_LIGHT_TEMPLE_3_1_8",
    1,
    "==",
  },
  {
    "mirror",
    Data.loc_Pillar3_8,
    "the next pillar to the south",
    "so there is a line from north-west to south-east.",
    "MOURNING_LIGHT_TEMPLE_3_8_EAST",
    1,
    "==",
  },
  pillarsComplete = 17,
}

-- Create a table of pillars
function PuzzleLogic.pillarKey(loc, fallbackLevel)
  loc = loc and (loc.loc or loc)
  if not loc then return nil end

  local x = loc.x or loc.coordGridX
  local z = loc.z or loc.coordGridZ
  local level = loc.level or loc.coordGridLevel or fallbackLevel
  if x == nil or z == nil or level == nil then return nil end

  return tostring(x) .. ":" .. tostring(z) .. ":" .. tostring(level)
end

-- collectorCount provides the value of the given varPlayer
local function collectorCount(name)
  local entry = var and var.VarPlayer and var.VarPlayer[name]
  return entry and tonumber(entry.value) or nil
end

-- Create custom QuestHelper requirement.
local function requirement(name, check) return CheckRequirement:new(name, check) end

-- nearPillar confirms whether the player is next to the target pillar or not (for ensuring correct dialog highlights)
-- Without this, if the next step has the same dialog, it remains highlighted for the previous pillar.
local function nearPillar(pillar)
  return requirement("Near pillar", function()
    if not Player.IsAvailable() then return false end
    local entity = Player.GetEntity()
    local player, target = entity and entity.coordGrid, pillar.loc
    if not player or not target then return false end
    if RegionMap.isRegion() then player = RegionMap.toSource(player) or player end
    return player.level == target.level and math.max(math.abs(player.x - target.x), math.abs(player.z - target.z)) <= 2
  end)
end

-- Step's pillar holds its item
local function pillarHasObject(puzzle, step)
  local key = PuzzleLogic.pillarKey(step.pillar)
  return requirement("Pillar contains " .. PuzzleLogic.puzzleItems[step.type].name, function() return puzzle.holds(step.type, key) end)
end

-- Count items that do not match the final arrangement, including any unneeded pillars
local function countWrongPillars(puzzle, pillarContents)
  local expected = {}
  local allowedRemovals = {}
  local count = 0

  for _, config in ipairs(PuzzleLogic.puzzleSteps[puzzle]) do
    local pillar = PuzzleLogic.pillarKey(config[2])

    if pillar then
      if config[7] == "~=" then
        -- These items can remain until their removal steps.
        allowedRemovals[pillar] = PuzzleLogic.puzzleItems[config[1]].name
      else
        expected[pillar] = PuzzleLogic.puzzleItems[config[1]].name
      end
    end
  end

  for pillar, item in pairs(pillarContents) do
    if item ~= expected[pillar] and item ~= allowedRemovals[pillar] then count = count + 1 end
  end

  return count
end

-- Create a completion requirement from one or multiple variables
local function stepCompletion(config)
  if type(config[5]) == "table" then
    local requirements = {}

    for _, condition in ipairs(config[5]) do
      requirements[#requirements + 1] = VarRequirement:new(condition[1], condition[2], condition[3])
    end

    if #requirements > 0 then return Logic.AND(table.unpack(requirements)) end

    return nil
  end

  if config[5] then return VarRequirement:new(config[5], config[6], config[7]) end

  return nil
end

-- Collector requirements and what each pillar holds
-- A puzzle hands out exactly what it needs
function PuzzleLogic.create(puzzle, pillarContents, previous)
  local required = assert(PuzzleLogic.puzzleRequirements[puzzle], "Missing requirements for puzzle " .. puzzle)
  local items = {}

  for itemType, amount in pairs(required) do
    local item = PuzzleLogic.puzzleItems[itemType]
    items[itemType] = ItemRequirement:new(item.name, item.id, amount)
  end

  -- Items out on pillars that no click recorded
  local function untracked(itemType)
    if previous and not previous.complete:_check() then return 0 end
    local item = PuzzleLogic.puzzleItems[itemType]
    local inventory = items[itemType]:inventoryCount()
    local collector = collectorCount(item.collectorVar)
    if inventory == nil or collector == nil then return 0 end

    local count = required[itemType] - inventory - collector
    for _, name in pairs(pillarContents) do
      if name == item.name then count = count - 1 end
    end
    return count
  end

  -- First empty pillar a step puts this item on, where a beam wanted at 0 is a removal
  local function nextPillar(itemType)
    for _, config in ipairs(PuzzleLogic.puzzleSteps[puzzle]) do
      local key = PuzzleLogic.pillarKey(config[2])
      local adds = config[7] ~= "~=" and config[6] ~= 0 and config[2] ~= Data.loc_Pillar1_1
      if config[1] == itemType and adds and pillarContents[key] == nil then return key end
    end
  end

  local PuzzleData = {}

  -- Recorded item, else one stray for the next step
  function PuzzleData.holds(itemType, key)
    local held = pillarContents[key]
    if held then return held == PuzzleLogic.puzzleItems[itemType].name end
    return untracked(itemType) == 1 and nextPillar(itemType) == key
  end

  local name = "Puzzle " .. puzzle
  local complete

  if puzzle == 3 then
    complete = VarRequirement:new("MOURNING_TEMPLE_PARTS_5", 1, "==")
  elseif puzzle == 4 then
    complete = VarRequirement:new("MOURNING_TEMPLE_PARTS_4", 1, "==")
  elseif puzzle == 5 then
    -- Compose a live VarRequirement rather than creating one repeatedly
    -- or reading a VarRequirement that was never registered for updates.
    local crystalPlaced = requirement(
      "Blue crystal placed",
      function() return PuzzleData.holds("blue crystal", PuzzleLogic.pillarKey(Data.loc_Pillar2_16)) end
    )
    complete = Logic.OR(crystalPlaced, VarRequirement:new("MOURNING_TEMPLE_PARTS_6", 1, "=="))
  elseif puzzle == 6 then
    complete = VarRequirement:new("MOURNING_TEMPLE_PARTS_6", 1, "==")
  elseif puzzle == 7 then
    complete = Logic.OR(
      Logic.AND(
        VarRequirement:new("MOURNING_LIGHT_TEMPLE_1_B_EAST", 1, "=="),
        VarRequirement:new("MOURNING_LIGHT_TEMPLE_1_D_WEST", 4, "==")
      ),
      Logic.AND(
        Logic.AND(
          VarRequirement:new("MOURNING_LIGHT_TEMPLE_1_B_EAST", 0, "=="),
          VarRequirement:new("MOURNING_LIGHT_TEMPLE_1_D_WEST", 7, "==")
        )
      )
    )
  else
    complete = VarRequirement:new("MOURNING_TEMPLE_PARTS_" .. (puzzle + 1), 1, "==")
  end

  PuzzleData.complete = complete

  PuzzleData.CollectorNeedsPulling = requirement(name .. ": pull collector", function()
    if complete:_check() or (PuzzleData.pillarsComplete and PuzzleData.pillarsComplete:_check()) then return false end

    local wrong = countWrongPillars(puzzle, pillarContents)

    if wrong > 1 then return true end
    if wrong == 1 then return false end

    -- Strays the next step can't explain
    for itemType in pairs(required) do
      local count = untracked(itemType)
      if count > 1 or (count == 1 and not nextPillar(itemType)) then return true end
    end
    return false
  end)

  PuzzleData.CollectorNeedsCollecting = requirement(name .. ": collect items", function()
    if complete:_check() or (PuzzleData.pillarsComplete and PuzzleData.pillarsComplete:_check()) then return false end

    for itemType in pairs(required) do
      if (collectorCount(PuzzleLogic.puzzleItems[itemType].collectorVar) or 0) > 0 then return true end
    end
    return false
  end)

  return PuzzleData
end

-- For each puzzle, use the puzzlesteps data to create the puzzle steps objects.
function PuzzleLogic.setup(quest)
  ---@class MourningsEndPartII
  local quest = quest
  local previous
  for number, configs in ipairs(PuzzleLogic.puzzleSteps) do
    local puzzle = PuzzleLogic.create(number, quest.pillarContents, previous)
    quest["puzzle" .. number] = puzzle
    previous = puzzle

    for index, config in ipairs(configs) do
      local step = {
        puzzle = number,
        step = index,
        type = config[1],
        pillar = config[2],
        position = config[3],
        rotate = config[4],
      }

      local hasObject = pillarHasObject(puzzle, step)
      local completion = stepCompletion(config)

      step.nearPillar = nearPillar(step.pillar)
      if config[2] == Data.loc_Pillar1_1 then
        -- This pillar permanently contains a mirror, so only check its rotation.
        step.complete = Logic.OR(completion, puzzle.complete)
      elseif config[7] == "==" and completion then
        -- Placement must have both the correct item and configuration.
        step.complete = Logic.OR(Logic.AND(hasObject, completion), puzzle.complete)
      else
        step.complete = Logic.OR(completion or hasObject, puzzle.complete)
      end

      step.hasReqObject = Logic.OR(hasObject, puzzle.complete)

      puzzle["step" .. index] = step
    end

    puzzle.pillarsComplete = puzzle["step" .. configs.pillarsComplete].complete
  end
end

return PuzzleLogic
