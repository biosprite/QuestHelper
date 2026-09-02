local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local WidgetStep = require("src/steps/widget")

local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

---@class DWSMysteriousStep: ConditionalStep
---@field puzzleActive WidgetRequirement
---@field private _solvedFor integer?
---@field private _solution table<integer, integer[]>
---@field private _var VarPlayer
---@field private _conditional ConditionalStep
local DWSMysteriousStep = setmetatable({}, ConditionalStep)
DWSMysteriousStep.__index = DWSMysteriousStep

---@param helper Helper
---@param thievingZone Zone
---@return DWSMysteriousStep
function DWSMysteriousStep:new(helper, thievingZone)
  local puzzleActive = WidgetRequirement:new("static", { id.Component.SCAB_RUNE_GAME__CONTENT_LAYER }, true)
  self.puzzleActive = puzzleActive

  local clickDevice = LocStep:new(
    helper,
    "DO NOT CLICK OUT OF THE INTERFACE ONCE OPEN, or you'll have to restart. Interact with the mysterious mechanism.",
    id.Loc.SCAB_DUNGEON_RUNE_PUZZLE
  )
  local s = ConditionalStep.new(
    self,
    helper,
    clickDevice,
    "Enter the room with the mysterious device and find triplets of runes. If not using the QuestHelper guidance, click the 3 gears on the right hand side to get more tries."
  )
  self._conditional = s

  local enter = DetailedStep:new(helper, "Go inside the room with the mysterious device."):addHighlightZones(thievingZone)
  s:addStep(ZoneRequirement:new(thievingZone, true), enter)

  s._var = var.VarPlayer.SCAB_SEED_SERVERSIDE
  s:_solve()

  Event.VarTransmit.Subscribe("dws-mysterious-step", function(e)
    if e.var.configName == "SCAB_TEMP_1" then s:_solve() end
  end)

  return s
end

function DWSMysteriousStep:_addSolutionSteps()
  local s = self._conditional

  for _, b in ipairs(s.branches) do
    b.req:unregister()
    b.step:shutDown()
  end
  s.branches = {}

  local clickDevice = LocStep:new(
    self.helper,
    "DO NOT CLICK OUT OF THE INTERFACE ONCE OPEN, or you'll have to restart. Interact with the mysterious mechanism.",
    id.Loc.SCAB_DUNGEON_RUNE_PUZZLE
  )
  s:addStep(Logic.NOT(self.puzzleActive), clickDevice)

  local varReqs = {}
  for i = 0, 11 do
    varReqs[#varReqs + 1] = VarRequirement:new("SCAB_CORRECT_CHOICES_TOTAL_SERVERSIDE", i)
  end

  local function addRuneStep(i)
    local locs = self._solution[i]
    local comps = {}
    for _, j in ipairs(locs) do
      comps[#comps + 1] = id.Component["SCAB_RUNE_GAME__SCAB_RUNE_" .. tostring(j + 1)]
    end
    s:addStep(varReqs[i], WidgetStep:new(self.helper, "Click the shown components", comps))
  end

  for i = 1, 12 do
    addRuneStep(i)
  end
end

-- Source: Jagex Fable
local function findTriplets(seed)
  local scabArray = {} -- the occopied ones
  for i = 0, 35 do
    scabArray[i] = 0
  end

  local tripletPos = {}

  local runeType = 1
  while runeType <= 12 do
    tripletPos[runeType] = {}

    local n = 1
    while n <= 3 do
      local pos = seed % 36

      while scabArray[pos] ~= 0 do
        pos = pos + 1
        if pos == 36 then pos = 0 end
      end

      tripletPos[runeType][n] = pos
      scabArray[pos] = runeType

      seed = seed * seed
      seed = seed - math.floor(seed / 1000000.0) * 1000000
      seed = math.floor(seed / 100.0)

      n = n + 1
    end
    runeType = runeType + 1
  end

  return tripletPos
end

function DWSMysteriousStep:_solve()
  local val = self._var.value
  if val == 0 then return end

  if self.solvedFor == val then return end

  self._solution = findTriplets(val)
  self.solvedFor = val
  self:_addSolutionSteps()
end

function DWSMysteriousStep:shutDown()
  ConditionalStep.shutDown(self)
  Event.VarTransmit.Unsubscribe("dws-mysterious-step")
end

return DWSMysteriousStep
