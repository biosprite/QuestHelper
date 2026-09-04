local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInvSlotReq = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local MysteriousPuzzleStep = require("quests-new/dealing-with-scabaras/mysterious-puzzle-step")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local INTENSITIES = { "THI", "STR", "AGI", "COM" }
local C = CoordGrid.new

---@class DWSSetupReq: Requirement
---@field private _intensities table<string, integer>
local DWSSetupReq = setmetatable({}, Requirement)
DWSSetupReq.__index = DWSSetupReq

function DWSSetupReq:new()
  local r = Requirement.new(self, "Dungeon setup requirement")
  r._intensities = {}

  r:register()
  r:_checkIntensities()

  return r
end

function DWSSetupReq:register()
  Event.VarTransmit.Subscribe("dws-intensity-setup", function(e)
    if e.var.configName == "SCAB_1" then self:_checkIntensities() end
  end)
end

function DWSSetupReq:_checkIntensities()
  for _, i in ipairs(INTENSITIES) do
    local v = var.VarPlayer["SCAB_INTENSITY_" .. i]
    if v then self._intensities[i] = v.value end
  end
end

function DWSSetupReq:unregister()
  Event.VarTransmit.Unsubscribe("dws-intensity-setup")
  Requirement.unregister(self)
end

---Check if the puzzle has been set up by talking to the golem
---@private
function DWSSetupReq:check()
  local check = {
    [0] = 0,
    [1] = 0,
    [2] = 0,
    [3] = 0,
  }

  for _, v in pairs(self._intensities) do
    check[v] = 1
  end

  for i, v in pairs(check) do
    if v == 0 then return false end
  end

  return true
end

---@class DWSPuzzleStep: ConditionalStep
local DWSPuzzleStep = setmetatable({}, ConditionalStep)
DWSPuzzleStep.__index = DWSPuzzleStep

-- This is quite a tough one, as many states are changing during the puzzle.
-- 1. Furnace must be lit
-- 2. Must talk to golem, after the first dialog the furnace will go out
-- 3. Even though furnace is out, we must continue our dialogue with golem
-- 4. Then we must re-enable the furnace
-- 5. Do all the challenges
-- 6. If the fire goes out -> instruct to restart somehow

---@param helper Helper
---@param notDungeonReq Requirement
---@param logsReq ItemRequirement
---@return DWSPuzzleStep
function DWSPuzzleStep:new(helper, notDungeonReq, logsReq)
  local default = Step:new(helper, "TMP")

  local setupReq = DWSSetupReq:new()
  local notSetupReq = Logic.NOT(setupReq)
  local fireReq = VarRequirement:new("SCAB_FIRE_STATUS", 1)
  local notFireReq = Logic.NOT(fireReq)
  local inDialog = DialogRequirement:active(true, false)
  local notInDialog = Logic.NOT(inDialog)

  local shouldLightFire = Logic.AND(notFireReq, notInDialog)
  local shouldTalkGolem = Logic.OR(notSetupReq, inDialog)
  local shouldDoRoom1 = Logic.AND(fireReq, setupReq)
  local shouldDoRoom2 = Logic.AND(fireReq, setupReq, VarRequirement:new("SCAB_SUCCESS_AGI", 1))
  local shouldDoRoom3 = Logic.AND(fireReq, setupReq, VarRequirement:new("SCAB_SUCCESS_STR", 1))
  local shouldDoRoom4 = Logic.AND(fireReq, setupReq, VarRequirement:new("SCAB_SUCCESS_COM", 1))

  local agilZone = Coords.Zone:new(C(1, 53, 144, 38, 40), C(1, 53, 144, 49, 46))
  local agilLeverZone = Coords.Zone:new(C(1, 53, 144, 39, 48), C(1, 53, 144, 43, 49))
  local strengthZone = Coords.Zone:new(C(1, 53, 144, 44, 32), C(1, 53, 144, 38, 25))
  local thievingZone = Coords.Zone:new(C(1, 53, 144, 31, 32), C(1, 53, 144, 37, 25))
  local combatZone = Coords.Zone:new(C(1, 53, 144, 37, 40), C(1, 53, 144, 27, 50))

  local cond = ConditionalStep.new(self, helper, default)

  local enterDung = LocStep:new(helper, "Enter the dungeon.", id.Loc.SCAB_DUNGEON_ENTRANCE, C(1, 53, 44, 19, 32))
  cond:addStep(notDungeonReq, enterDung)

  local setupGolem = NpcStep:new(helper, "Talk to the golem and set up the power.", id.NPC.SCAB_GOLEM):addDialogStep(
    "I am ready for you to operate the levers",
    "Set the mysterious box room to highest power",
    "Set the empty room to second highest power",
    "Set the narrow walkway room to second lowest power"
  )
  self.setupGolem = setupGolem

  local lightFire = LocStep:new(
    helper,
    "Stoke the furnace by using your logs on it. Talking to the golem puts it out again, so expect to stoke it twice.",
    id.Loc.SCAB_DUNGEON_FURNACE_INACTIVE
  ):addItemRequirements(logsReq:setHighlightInInventory())
  cond:addStep(shouldLightFire, lightFire)
  self.lightFire = lightFire
  lightFire:addSubSteps(enterDung)

  cond:addStep(shouldTalkGolem, setupGolem)

  local doThieving = MysteriousPuzzleStep:new(helper, thievingZone)
  self.doThieving = doThieving
  cond:addStep(shouldDoRoom4, doThieving)

  local enterCombat = DetailedStep:new(helper, "Enter the scarab room and defeat the giant scarab."):addHighlightZones(combatZone)
  local doCombat = ConditionalStep:new(helper, enterCombat, "Enter the scarab room, kill the scarab and pull the lever.")
  doCombat:addStep(
    Logic.AND(ZoneRequirement:new(combatZone), Logic.NOT(NPCRequirement:new("Scarab", { id.NPC.SCAB_SCARAB_BOSS_PUZZLE }))),
    LocStep:new(helper, "Pull the lever.", id.Loc.SCAB_DUNGEON_LEVER01)
  )
  doCombat:addStep(ZoneRequirement:new(combatZone), NpcStep:new(helper, "Kill the Scarab.", id.NPC.SCAB_SCARAB_BOSS_PUZZLE))
  self.doCombat = doCombat
  cond:addStep(shouldDoRoom3, doCombat)

  local enterStrength = DetailedStep:new(helper, "Enter the empty room."):addHighlightZones(strengthZone)
  local doStrength = ConditionalStep:new(helper, enterStrength, "Enter the empty room and pull the lever.")
  doStrength:addStep(ZoneRequirement:new(strengthZone), LocStep:new(helper, "Pull the lever.", id.Loc.SCAB_DUNGEON_LEVER03))
  self.doStrength = doStrength
  cond:addStep(shouldDoRoom2, doStrength)

  local enterAgil = DetailedStep:new(helper, "Enter the narrow walkway room."):addHighlightZones(agilZone)
  local doAgil = ConditionalStep:new(helper, enterAgil, "Enter the narrow walkway room, cross the pipe and pull the lever.")
  self.doAgil = doAgil

  doAgil:addStep(
    ZoneRequirement:new(agilZone),
    LocStep:new(helper, "Cross the pipe.", { id.Loc.SCAB_DUNGEON_SLIPPERY_PIPE_GREASY, id.Loc.SCAB_DUNGEON_SLIPPERY_PIPE_CLEAN })
  )
  doAgil:addStep(ZoneRequirement:new(agilLeverZone), LocStep:new(helper, "Pull the lever.", id.Loc.SCAB_DUNGEON_LEVER02))

  cond:addStep(shouldDoRoom1, doAgil)

  return cond
end

function DWSPuzzleStep:getIndividualSteps()
  return { self.lightFire, self.setupGolem, self.doAgil, self.doStrength, self.doCombat, self.doThieving }
end

return DWSPuzzleStep
