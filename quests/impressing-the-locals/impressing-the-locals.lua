-- To reset:
-- !setvar ELR0_BASEVAR1 0

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class ImpressingTheLocals: QuestHelper
local ImpressingTheLocals = QuestHelper:new("Impressing the Locals", "ELR0")

local stan = id.NPC.SAILING_TRANSPORT_TRADER_STAN
local stanLoc = wp(3033, 3190, 0)
local roarkwin = id.NPC.ELR0_PRISON_GUARD_CAPTAIN
local roarkwinLoc = wp(3013, 3185, 0)
local umi = id.NPC.POP_SEASINGER
local umiLoc = wp(4456, 7525, 0)
local barmaid = id.NPC.POP_BARMAID
local barmaidLoc = wp(4124, 7542, 0)
local gully = id.NPC.ELR0_QUARTERMASTER_PORTS_MULTINPC
local gullyLoc = wp(4135, 7544, 1)
local sergeant = id.NPC.ELR0_BOSUN_DRAYNOR_MULTINPC
local sergeantLoc = wp(3092, 3284, 1)
local jemi = id.NPC.ELR0_NAVIGATOR_RIMMINGTON_MULTINPC
local jemiLoc = wp(2956, 3208, 0)

local portPortal = id.Loc.POP_PORT_SARMIN_TELEPORT_CLICKZONE
local portPortalLoc = wp(3032, 3241, 0)
local barStairs = id.Loc.POP_BAR_STAIRS_1A
local barStairsLoc = wp(4121, 7547, 0)
local draynorStairs = id.Loc.BUILD_IMP_DRAYNOR_STAIRS_BOTTOM
local draynorStairsLoc = wp(3092, 3281, 0)

function ImpressingTheLocals:setupRequirements()
  self.coins = ItemRequirement:new("1000 Coins", id.Obj.COINS, 1000):includeMoneyPouch()
  self.itemReqs = { self.coins }

  self.crewNotAsked =
    Logic.OR(VarRequirement:new("ELR0_CREW1", 0), VarRequirement:new("ELR0_CREW2", 0), VarRequirement:new("ELR0_CREW3", 0))
  self.quartermasterAsked = VarRequirement:new("ELR0_CREW1", 0)
  self.navigatorAsked = VarRequirement:new("ELR0_CREW2", 0)
  self.bosunAsked = VarRequirement:new("ELR0_CREW3", 0)
  self.bosunLead = VarRequirement:new("ELR0_CREW3", 1)
  self.quarterMasterLead = VarRequirement:new("ELR0_CREW1", 1)
  self.navigatorLead = VarRequirement:new("ELR0_CREW2", 1)
  self.barmaidBribed = VarRequirement:new("ELR0_CREW1", 2)
  self.umiFound = VarRequirement:new("ELR0_CREW2", 2)
  self.roarkwinFound = VarRequirement:new("ELR0_CREW3", 2)
  self.inPorts = ZoneRequirement:new(self.ports)
  self.onBarUpstairs = ZoneRequirement:new(self.barUpstairs)
  self.onDraynorUpstairs = ZoneRequirement:new(self.draynorUpstairs)
end

function ImpressingTheLocals:setupZones()
  self.ports = Zone:new(wp(4413, 7554, 0), wp(4479, 7492, 0))
  self.barUpstairs = Zone:new(wp(4122, 7541, 1), wp(4138, 7549, 1))
  self.draynorUpstairs = Zone:new(wp(3089, 3281, 1), wp(3094, 3286, 1))
end

function ImpressingTheLocals:setupSteps()
  self.startQuest = NpcStep:new(self, "Right-click talk to Trader Stan on the south-eastern dock of Port Sarim.", stan, stanLoc)
    :addDialogStep("Talk about the Skulls pirate, Jed.", "Accept Quest")
  self.talkToStan = NpcStep:new(self, "Right-click talk to Trader Stan on the south-eastern dock of Port Sarim.", stan, stanLoc)
    :addDialogStep("Talk about the Skulls pirate, Jed.")
    :addDialogStepWithExclusion("About a quartermaster.", Logic.NOT(self.quartermasterAsked))
    :addDialogStepWithExclusion("About a navigator.", Logic.NOT(self.navigatorAsked))
    :addDialogStepWithExclusion("About a bosun.", Logic.NOT(self.bosunAsked))
  self.talkToRoarkwin = NpcStep:new(self, "Talk to Guard Captain Roarkwin in the Port Sarim jail.", roarkwin, roarkwinLoc)
  self.talkToUmi = NpcStep:new(self, "Talk to Seasinger Umi.", umi, umiLoc)
  self.talkToBarmaid = NpcStep:new(self, "Talk to the barmaid just north-west.", barmaid, barmaidLoc):addDialogStep("Yes.")
  self.talkToGully = NpcStep:new(self, "Talk to Mister Gully.", gully, gullyLoc)
  self.talkToSergeant = NpcStep:new(self, "Talk to the Black Knight sergeant.", sergeant, sergeantLoc)
  self.meetJemi = NpcStep:new(self, "Meet with Seasinger Jemi by the Rimmington well.", jemi, jemiLoc)
  self.returnToStan = NpcStep:new(self, "Return to Trader Stan.", stan, stanLoc):addDialogStep("Talk about the Skulls pirate, Jed.")

  self.enterPortPortal = LocStep:new(self, "Enter the ports portal to the north.", portPortal, portPortalLoc)
  self.goUpStairsBar = LocStep:new(self, "Climb up the stairs.", barStairs, barStairsLoc)
  self.goUpStairsDraynor = LocStep:new(self, "Climb up the stairs in the pottery house.", draynorStairs, draynorStairsLoc)
    :addCoords(draynorStairsLoc)

  self.goToDraynor = DetailedStep:new(self, "Make your way to Draynor Village.")
  self.finishDialogue = DetailedStep:new(self, "Finish the dialogue with Trader Stan.")

  self.meetUmi = ConditionalStep:new(self, self.enterPortPortal, "Meet with Seasinger Umi in the player-owned ports.")
    :addStep(self.inPorts, self.talkToUmi)
  self.meetGully = ConditionalStep:new(self, self.goUpStairsBar, "Meet with Mister Gully in the player-owned ports.")
    :addStep(self.onBarUpstairs, self.talkToGully)
  self.meetSergeant = ConditionalStep:new(self, self.goUpStairsDraynor, "Meet with the Black Knight sergeant in Draynor Village.")
    :addStep(self.onBarUpstairs, self.goToDraynor)
    :addStep(self.onDraynorUpstairs, self.talkToSergeant)
  self.runningAround = ConditionalStep:new(self, self.returnToStan)
    :addStep(self.crewNotAsked, self.talkToStan)
    :addStep(self.bosunLead, self.talkToRoarkwin)
    :addStep(self.navigatorLead, self.meetUmi)
    :addStep(self.quarterMasterLead, self.talkToBarmaid)
    :addStep(self.barmaidBribed, self.meetGully)
    :addStep(self.roarkwinFound, self.meetSergeant)
    :addStep(self.umiFound, self.meetJemi)
end

function ImpressingTheLocals:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[1] = self.runningAround
  steps[2] = self.finishDialogue

  return steps
end

function ImpressingTheLocals:getRequiredItems() return self.itemReqs end

function ImpressingTheLocals:getSections()
  return {
    Section:new("Getting Started", { self.startQuest }),
    Section:new(
      "Recruiting the Crew",
      { self.talkToStan, self.talkToRoarkwin, self.meetUmi, self.talkToBarmaid, self.meetGully, self.meetSergeant, self.meetJemi }
    ),
    Section:new("Finishing Up", { self.returnToStan, self.finishDialogue }),
  }
end

function ImpressingTheLocals:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("Access to The Arc region"),
    Reward:new("Stan-ing Around rest animation"),
    Reward:new("Ability to recruit Flippers McGraw"),
    Reward:new("Ability to use the teleport on the chests of the Elite Dungeons"),
  }
end

return ImpressingTheLocals
