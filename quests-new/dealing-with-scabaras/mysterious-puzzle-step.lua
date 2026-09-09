local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local WidgetStep = require("src/steps/widget")

local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local SEED_EVENT = "dws-mysterious-step"

---@class DWSMysteriousStep: ConditionalStep
---@field private _solvedFor integer?
---@field private _solution table<integer, integer[]>
---@field private _var VarEntry
---@field private _conditional DWSMysteriousStep
---@field private _fixedBranches integer Branches kept when the solution is rebuilt
local DWSMysteriousStep = setmetatable({}, ConditionalStep)
DWSMysteriousStep.__index = DWSMysteriousStep

---@param helper Helper
---@param thievingZone Zone
---@return DWSMysteriousStep
function DWSMysteriousStep:new(helper, thievingZone)
  local puzzleActive = WidgetRequirement:new("static", { id.Component.SCAB_RUNE_GAME__CONTENT_LAYER }, true)

  local clickDevice = LocStep:new(
    helper,
    "DO NOT CLICK OUT OF THE INTERFACE ONCE OPEN, or you'll have to restart. Interact with the mysterious mechanism in the south-western room.",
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
  s:addStep(Logic.NOT(puzzleActive), clickDevice)
  s._fixedBranches = #s.branches

  s._var = var.VarPlayer.SCAB_SEED_SERVERSIDE
  s:_solve()
  s:_watchSeed()

  return s
end

function DWSMysteriousStep:_addSolutionSteps()
  local s = self._conditional

  for i = #s.branches, s._fixedBranches + 1, -1 do
    s.branches[i].req:unregister()
    s.branches[i].step:shutDown()
    s.branches[i] = nil
  end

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

  if self._solvedFor == val then return end

  self._solution = findTriplets(val)
  self._solvedFor = val
  self:_addSolutionSteps()
end

---The puzzle reseeds on every attempt, and this step is nested so its lifecycle hooks
---are not driven by the helper: poll rather than rely on a transmit arriving.
function DWSMysteriousStep:_watchSeed()
  Event.Logic.Subscribe(SEED_EVENT, function() self:_solve() end)
end

function DWSMysteriousStep:startUp()
  ConditionalStep.startUp(self)
  self:_watchSeed()
  self:_solve()
end

function DWSMysteriousStep:shutDown()
  ConditionalStep.shutDown(self)
  Event.Logic.Unsubscribe(SEED_EVENT)
end

return DWSMysteriousStep
