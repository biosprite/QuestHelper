local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local MysteriousPuzzleStep = require("quests/dealing-with-scabaras/mysterious-puzzle-step")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Requirement = require("src/requirements/requirement")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local INTENSITIES = { "THI", "STR", "AGI", "COM" }
local FAILURES = { "AGI", "COM", "STR", "THI" }
local C = CoordGrid.new

---@return integer[]
local function powerLevels()
  local levels = {}
  for _, i in ipairs(INTENSITIES) do
    local v = var.VarPlayer["SCAB_INTENSITY_" .. i]
    if v and type(v.value) == "number" then levels[#levels + 1] = v.value end
  end
  return levels
end

---@class DWSSetupReq: Requirement
local DWSSetupReq = setmetatable({}, Requirement)
DWSSetupReq.__index = DWSSetupReq

---@return DWSSetupReq
function DWSSetupReq:new() return Requirement.new(self, "Dungeon power set up") end

---Every room holds a different power level once the golem has run through all four.
---@return boolean
function DWSSetupReq:_check()
  local seen, distinct = {}, 0
  for _, level in ipairs(powerLevels()) do
    if not seen[level] then
      seen[level] = true
      distinct = distinct + 1
    end
  end
  return distinct == #INTENSITIES
end

---@class DWSPoweredRoomReq: Requirement
local DWSPoweredRoomReq = setmetatable({}, Requirement)
DWSPoweredRoomReq.__index = DWSPoweredRoomReq

---@return DWSPoweredRoomReq
function DWSPoweredRoomReq:new() return Requirement.new(self, "A room has been given power") end

---@return boolean
function DWSPoweredRoomReq:_check()
  for _, level in ipairs(powerLevels()) do
    if level ~= 0 then return true end
  end
  return false
end

---@return integer?
local function fireStatus()
  local v = var.VarPlayer.SCAB_FIRE_STATUS
  if v and type(v.value) == "number" then return v.value end
  return nil
end

---@param room string
---@return integer?
local function failStatus(room)
  local v = var.VarPlayer["SCAB_FAIL_" .. room]
  if v and type(v.value) == "number" then return v.value end
  return nil
end

---A room that has been failed and not since completed.
---@return boolean
local function unsolvedFailure()
  for _, f in ipairs(FAILURES) do
    local failed = var.VarPlayer["SCAB_FAIL_" .. f]
    local done = var.VarPlayer["SCAB_SUCCESS_" .. f]
    if failed and failed.value == 1 and (not done or done.value ~= 1) then return true end
  end
  return false
end

---@class DWSPowerNeededReq: Requirement
---@field private _needed boolean
---@field private _fireWas integer?
---@field private _failWas table<string, integer?>
---@field private _ref string
---@field private _registrations integer
local DWSPowerNeededReq = setmetatable({}, Requirement)
DWSPowerNeededReq.__index = DWSPowerNeededReq

---@return DWSPowerNeededReq
function DWSPowerNeededReq:new()
  local r = Requirement.new(self, "The rooms need powering again")
  r._needed = false
  r._failWas = {}
  r._ref = "dws-power-needed-" .. tostring(r)
  r._registrations = 0
  return r
end

---@return nil
function DWSPowerNeededReq:register()
  Requirement.register(self)
  self._registrations = self._registrations + 1
  if self._registrations > 1 then return end
  self._needed = unsolvedFailure()
  self._fireWas = fireStatus()
  for _, f in ipairs(FAILURES) do
    self._failWas[f] = failStatus(f)
  end

  -- leaving the puzzle spends the power without failing a room, and only says so in chat
  Event.ChatMessage.Subscribe(self._ref, function(e)
    if string.find((e.chatMessage or ""):lower(), "the power dissipated", 1, true) then self._needed = true end
  end)

  Event.Logic.Subscribe(self._ref, function()
    -- a room's first failure is worded differently in chat, so take it from the varbit
    for _, f in ipairs(FAILURES) do
      local now = failStatus(f)
      if self._failWas[f] == 0 and now == 1 then self._needed = true end
      self._failWas[f] = now
    end

    -- setting the levers diverts the furnace, so fire 1 -> 0 means the rooms are live again
    local fire = fireStatus()
    if self._fireWas == 1 and fire == 0 then self._needed = false end
    self._fireWas = fire
  end)
end

---@return nil
function DWSPowerNeededReq:unregister()
  Requirement.unregister(self)
  if self._registrations == 0 then return end
  self._registrations = self._registrations - 1
  if self._registrations > 0 then return end
  Event.ChatMessage.Unsubscribe(self._ref)
  Event.Logic.Unsubscribe(self._ref)
end

---@return boolean
function DWSPowerNeededReq:_check() return self._needed end

---@class DWSPuzzleStep: ConditionalStep
local DWSPuzzleStep = setmetatable({}, ConditionalStep)
DWSPuzzleStep.__index = DWSPuzzleStep

---@param helper DealingWithScabaras
---@param notDungeonReq Requirement
---@param logsReq ItemRequirement
---@return DWSPuzzleStep
function DWSPuzzleStep:new(helper, notDungeonReq, logsReq)
  local default = Step:new(helper, "TMP")

  local setupReq = DWSSetupReq:new()
  local notSetupReq = Logic.NOT(setupReq)
  local fireReq = VarRequirement:new("SCAB_FIRE_STATUS", 1)
  local notFireReq = Logic.NOT(fireReq)
  -- the furnace only powers the golem's levers: it dies on the first power pick and stays out
  local poweredReq = DWSPoweredRoomReq:new()

  -- a failed challenge dissipates the power: stoke the furnace, then have the golem divert it
  local powerNeededReq = DWSPowerNeededReq:new()

  local shouldLightFire = Logic.AND(notFireReq, Logic.OR(Logic.NOT(poweredReq), powerNeededReq))
  local shouldTalkGolem = Logic.OR(notSetupReq, Logic.AND(fireReq, powerNeededReq))

  -- the helper owns these so the dev tooling can list and edit them
  -- showArrow points the overlay at each room's centre while the player is still outside it
  local agilZone = helper.agilZone:showArrow()
  local agilLeverZone = helper.agilLeverZone
  local strengthZone = helper.strengthZone:showArrow()
  local thievingZone = helper.thievingZone:showArrow()
  local combatZone = helper.combatZone:showArrow()

  local cond = ConditionalStep.new(self, helper, default)

  local enterDung = LocStep:new(helper, "Enter the dungeon.", id.Loc.SCAB_DUNGEON_ENTRANCE, C(1, 53, 44, 19, 32))
  cond:addStep(notDungeonReq, enterDung)

  local setupGolem = NpcStep:new(
    helper,
    "Talk to the golem and set up the power. Doing this again clears every room you have already completed.",
    id.NPC.SCAB_GOLEM
  ):addDialogStep(
    "I am ready for you to operate the levers",
    "Set the mysterious box room to highest power",
    "Set the empty room to second highest power",
    "Set the narrow walkway room to second lowest power"
  )
  self.setupGolem = setupGolem

  local lightFire = LocStep:new(
    helper,
    "Stoke the furnace by using your logs on it, then set every power level in one go. Stopping partway means stoking it again.",
    { id.Loc.SCAB_DUNGEON_FURNACE_MULTI, id.Loc.SCAB_DUNGEON_FURNACE_INACTIVE }
  ):addRequirements(logsReq:setHighlightInInventory())
  lightFire:addIcon(id.Obj.LOGS)
  cond:addStep(shouldLightFire, lightFire)
  self.lightFire = lightFire
  lightFire:addSubSteps(enterDung)

  cond:addStep(shouldTalkGolem, setupGolem)

  local doThieving = PuzzleWrapperStep:new(
    helper,
    MysteriousPuzzleStep:new(helper, thievingZone),
    "Enter the room with the mysterious device and find triplets of runes. Click the three gears on the right to get more tries."
  )
  self.doThieving = doThieving

  local enterCombat = DetailedStep:new(helper, "Enter the scarab room and defeat the giant scarab."):addHighlightZones(combatZone)
  local doCombat = ConditionalStep:new(helper, enterCombat, "Enter the scarab room, kill the scarab and pull the lever.")
  doCombat:addStep(
    Logic.AND(ZoneRequirement:new(combatZone), Logic.NOT(NPCRequirement:new("Scarab", { id.NPC.SCAB_SCARAB_BOSS_PUZZLE }))),
    LocStep:new(helper, "Pull the lever.", id.Loc.SCAB_DUNGEON_LEVER01)
  )
  doCombat:addStep(ZoneRequirement:new(combatZone), NpcStep:new(helper, "Kill the Scarab.", id.NPC.SCAB_SCARAB_BOSS_PUZZLE))
  self.doCombat = doCombat

  local enterStrength = DetailedStep:new(helper, "Enter the empty room."):addHighlightZones(strengthZone)
  local doStrength = ConditionalStep:new(helper, enterStrength, "Enter the empty room and pull the lever.")
  doStrength:addStep(ZoneRequirement:new(strengthZone), LocStep:new(helper, "Pull the lever.", id.Loc.SCAB_DUNGEON_LEVER03))
  self.doStrength = doStrength

  local enterAgil = DetailedStep:new(helper, "Enter the narrow walkway room."):addHighlightZones(agilZone)
  local doAgil = ConditionalStep:new(helper, enterAgil, "Enter the narrow walkway room, cross the pipe and pull the lever.")
  self.doAgil = doAgil

  doAgil:addStep(
    ZoneRequirement:new(agilZone),
    LocStep:new(helper, "Cross the pipe.", { id.Loc.SCAB_DUNGEON_SLIPPERY_PIPE_GREASY, id.Loc.SCAB_DUNGEON_SLIPPERY_PIPE_CLEAN })
  )
  doAgil:addStep(ZoneRequirement:new(agilLeverZone), LocStep:new(helper, "Pull the lever.", id.Loc.SCAB_DUNGEON_LEVER02))

  local rooms = {
    { key = "AGI", step = doAgil, zones = { agilZone, agilLeverZone } },
    { key = "STR", step = doStrength, zones = { strengthZone } },
    { key = "COM", step = doCombat, zones = { combatZone } },
    { key = "THI", step = doThieving, zones = { thievingZone } },
  }

  for _, room in ipairs(rooms) do
    room.notDone = Logic.NOT(VarRequirement:new("SCAB_SUCCESS_" .. room.key, 1))
  end

  -- the room you are standing in wins, so the four can be done in any order
  for _, room in ipairs(rooms) do
    cond:addStep(Logic.AND(setupReq, room.notDone, ZoneRequirement:new(room.zones)), room.step)
  end

  for _, room in ipairs(rooms) do
    cond:addStep(Logic.AND(setupReq, room.notDone), room.step)
  end

  return cond
end

function DWSPuzzleStep:getIndividualSteps()
  return { self.lightFire, self.setupGolem, self.doAgil, self.doStrength, self.doCombat, self.doThieving }
end

return DWSPuzzleStep
