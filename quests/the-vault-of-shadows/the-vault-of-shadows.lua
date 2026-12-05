--[[To reset:
!setvar MINIQUEST_TRINDINE_PERM1 0
!setvar ARCH_MYSTERY_KHARIDET_SHADOW_VAULT_COMPLETED 0
!setvar ARCH_KHARIDET_MQ_VAULT_PROGRESS 0
!setvar ARCH_KHARIDET_MQ_ICE_PUZZLE 0
!setvar ARCH_KHARIDET_MQ_BLOOD_PUZZLE 0
!setvar ARCH_KHARIDET_MQ_SMOKE_PUZZLE 0
!setvar ARCH_KHARIDET_MQ_SHADOW_PUZZLE 0
!setvar ARCH_KHARIDET_MQ_VAULT_ENGRAMMETER 0
!setvar ARCH_KHARIDET_TRINDINE_MULTI 0
!setvar ARCH_MAHMEM_TRINDINE 0
!setvar ARCH_MAHMEM_CHARGES 0
!setvar ARCH_KHARIDET_PUZZLE_TEMP1 0
!setvar ARCH_KHARIDET_MQ_VAULT_STATUS 0
!setvar QUEST_AZZANADRA_MAIN 0
!setvar EGWD_PRERELEASE_MAIN 0
!setvar QUEST_SENNTISTEN_MAIN 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_PART1_MAIN 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_PART2_MAIN 0
!setvar QUEST_EGW_FINALE_MAIN 0
!setvar QUEST_ZAMORAK_MAIN 0
!setvar MINIQUEST_AFTERMATH_MAIN 0

Bunch of subsequent quests get reset too, since I couldn't get the cutscene at the end to play. Maybe it was removed. 
the ARCH_KHARIDET vars have a bunch of mysteries, digsite status etc in it, so I only set varbits I saw move.

Time Served (fresh mechanism) and all shadow anchors off.
!setvar ARCH_KHARIDET_MQ_CELL_CONTROLLER 0
!setvar ARCH_MYSTERY_KHARIDET_CELL_CONTROLLER_COMPLETED 0
!setvar ARCH_KHARIDET_LIGHT_01 0
!setvar ARCH_KHARIDET_LIGHT_02 0
!setvar ARCH_KHARIDET_LIGHT_03 0
!setvar ARCH_KHARIDET_LIGHT_04 0
!setvar ARCH_KHARIDET_LIGHT_05 0
!setvar ARCH_KHARIDET_LIGHT_06 0
!setvar ARCH_KHARIDET_LIGHT_07 0
!setvar ARCH_KHARIDET_LIGHT_08 0
!give ARCH_ANCIENT_TIMEPIECE 1
!give ARCH_KHARIDET_PYLON_BATTERY 80

 Setting the anchors by setvar doesn't re-run the visibility check: put a ring of visibility on and off, or leave and re-enter the fort.

and finally here's a little boost to the charging, 500 being 'full'. Just setting 500 directly doesn't work.
!setvar ARCH_MAHMEM_CHARGES 498
!give DIV_MEMORY_SUPER12 1
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local DialPuzzle = require("quests/the-vault-of-shadows/dial-puzzle")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local nabanik = id.NPC.ARCH_KHARIDET_MANAGER
local nabanikLoc = wp(3352, 3195, 0)
local fortEntrance = id.Loc.ARCH_KHARIDET_ENTRANCE
local fortEntranceLoc = wp(3373, 3178, 0)
local rope = id.Loc.ARCH_KHARIDET_EXIT
local ropeLoc = wp(2447, 7619, 0)
local prisonDoor = id.Loc.ARCH_KHARIDET_PRISON_DOOR_MULTI
local prisonDoorLoc = wp(2437, 7584, 0)
local prisonExit = id.Loc.ARCH_KHARIDET_PRISON_BLOCK_EXIT
local prisonExitLoc = wp(2247, 7609, 0)
local mechanism = id.Loc.ARCH_KHARIDET_PRISON_CELL_CONTROLLER
local mechanismLoc = wp(2256, 7611, 0)
local solitaryDoor = id.Loc.ARCH_KHARIDET_SOLITARY_CONFINEMENT_ENTRANCE
local solitaryDoorLoc = wp(2267, 7599, 0)
local solitaryExit = id.Loc.ARCH_KHARIDET_SOLITARY_CONFINEMENT_EXIT
local solitaryExitLoc = wp(2437, 7406, 0)
local barrier = id.Loc.ARCH_KHARIDET_PONTIFEX_BARRIER
local barrierLoc = wp(2477, 7569, 0)
local barracksWall = id.Loc.ARCH_AGILITY_KHARIDET_CLIMB_OVER_2
local barracksWallLoc = wp(2441, 7565, 0)
local chapelWall = id.Loc.ARCH_AGILITY_KHARIDET_CLIMB_OVER_3
local chapelWallLoc = wp(2493, 7567, 0)
local warTable = id.Loc.ARCH_KHARIDET_PRAETORIUM_ENTRANCE
local warTableLoc = wp(2466, 7590, 0)
local warTableExit = id.Loc.ARCH_KHARIDET_PRAETORIUM_EXIT
local warTableExitLoc = wp(2652, 7581, 0)
local iceButton = id.Loc.ARCH_KHARIDET_VAULT_ACCESS_ICE_MULTI
local iceButtonLoc = wp(2436, 7386, 0)
local bloodButton = id.Loc.ARCH_KHARIDET_VAULT_ACCESS_BLOOD_MULTI
local bloodButtonLoc = wp(2490, 7575, 0)
local smokeButton = id.Loc.ARCH_KHARIDET_VAULT_ACCESS_SMOKE_MULTI
local smokeButtonLoc = wp(2479, 7590, 0)
local shadowButton = id.Loc.ARCH_KHARIDET_VAULT_ACCESS_SHADOW_MULTI
local shadowButtonLoc = wp(2645, 7580, 0)
local iceExit = id.Loc.ARCH_KHARIDET_VAULT_EXIT_ICE
local iceExitLoc = wp(2449, 7381, 0)
local bloodExit = id.Loc.ARCH_KHARIDET_VAULT_EXIT_BLOOD
local bloodExitLoc = wp(2490, 7368, 0)
local smokeExit = id.Loc.ARCH_KHARIDET_VAULT_EXIT_SMOKE
local smokeExitLoc = wp(2493, 7388, 0)
local shadowExit = id.Loc.ARCH_KHARIDET_VAULT_EXIT_SHADOW
local shadowExitLoc = wp(2464, 7406, 0)
local vaultCentreLoc = wp(2464, 7385, 0)
local engrammeter = id.Loc.ARCH_KHARIDET_SHADOW_ENGRAMMETER_MULTI
local trindine = id.NPC.ARCH_KHARIDET_TRINDINE_MULTI

local anchors = {
  { loc = id.Loc.ARCH_KHARIDET_LIGHT_MULTI_01, coord = wp(2440, 7595, 0), where = "south-west of the entrance" },
  { loc = id.Loc.ARCH_KHARIDET_LIGHT_MULTI_02, coord = wp(2436, 7570, 0), where = "south of the barracks" },
  { loc = id.Loc.ARCH_KHARIDET_LIGHT_MULTI_03, coord = wp(2475, 7561, 0), where = "on the wall south-west of the chapel" },
  { loc = id.Loc.ARCH_KHARIDET_LIGHT_MULTI_04, coord = wp(2486, 7563, 0), where = "on the chapel's south wall" },
  { loc = id.Loc.ARCH_KHARIDET_LIGHT_MULTI_05, coord = wp(2501, 7572, 0), where = "behind the chapel" },
  { loc = id.Loc.ARCH_KHARIDET_LIGHT_MULTI_06, coord = wp(2499, 7599, 0), where = "east of the kitchen" },
  { loc = id.Loc.ARCH_KHARIDET_LIGHT_MULTI_07, coord = wp(2483, 7602, 0), where = "behind the kitchen" },
  { loc = id.Loc.ARCH_KHARIDET_LIGHT_MULTI_08, coord = wp(2464, 7605, 0), where = "south-east of the entrance" },
}

local pontifexRing = id.Obj.ARCH_PONTIFEX_SIGNET_RING
local timepiece = id.Obj.ARCH_ANCIENT_TIMEPIECE
local battery = id.Obj.ARCH_KHARIDET_PYLON_BATTERY
local batteriesPerAnchor = 10
local visibilityRing = id.Obj.FD_RING_VISIBILITY
local journal = id.Obj.ARCH_JOURNAL
local inciteFear = { id.Obj.MINIQUEST_TRINDINE_SPELL_INCITE_FEAR, id.Obj.ARCH_SPELL_INCITE_FEAR }
local exsanguinate = { id.Obj.MINIQUEST_TRINDINE_SPELL_ENSANGUINATE, id.Obj.ARCH_SPELL_ENSANGUINATE }
local smokeCloud = { id.Obj.MINIQUEST_TRINDINE_SPELL_SMOKE_CLOUD, id.Obj.ARCH_SPELL_SMOKE_CLOUD }
local animateDead = { id.Obj.MINIQUEST_TRINDINE_SPELL_ANIMATE_DEAD, id.Obj.ARCH_SPELL_ANIMATE_DEAD }
local depletedEngrammeter = id.Obj.ARCH_KHARIDET_MQ_VAULT_ENGRAMMETER_DEPLETED
local chargedEngrammeter = id.Obj.ARCH_KHARIDET_MQ_VAULT_ENGRAMMETER
local memory = id.Obj.ARCH_KHARIDET_MQ_MEMORY_TRINDINE
local page1 = id.Obj.ARCH_KHARIDET_LORE_PRAETOR_PAGE01
local page1Loc = wp(2464, 7393, 0)
local page2 = id.Obj.ARCH_KHARIDET_LORE_PRAETOR_PAGE02
local page2Loc = wp(2464, 7377, 0)
local vibrantWisps = { id.NPC.DIV_WISP7, id.NPC.DIV_FOUNTAIN7 }
local vibrantWispsLoc = wp(2426, 2865, 0)

--met when all 8 anchors are lit; keeps the battery row at 10 per unlit anchor
---@class AllAnchorsLit: Requirement
---@field anchorLit Requirement[]
---@field batteries ItemRequirement
local AllAnchorsLit = setmetatable({}, { __index = Requirement })
AllAnchorsLit.__index = AllAnchorsLit

---@param anchorLit Requirement[]
---@param batteries ItemRequirement
function AllAnchorsLit:new(anchorLit, batteries)
  local r = Requirement.new(self, "All 8 shadow anchors powered")
  r.anchorLit = anchorLit
  r.batteries = batteries
  return r
end

function AllAnchorsLit:_check()
  local unlit = 0
  for _, lit in ipairs(self.anchorLit) do
    if not lit:check() then unlit = unlit + 1 end
  end
  self.batteries:setQuantity(batteriesPerAnchor * unlit)
  return unlit == 0
end

function AllAnchorsLit:indeterminate() return false end

---@class Trindine: QuestHelper
local Trindine = QuestHelper:new("The Vault of Shadows", "TRINDINE")

function Trindine:setupZones()
  self.mainFortress = Zone:new(wp(2418, 7559, 0), wp(2515, 7629, 0))
  self.chapelEntrance = Zone:new(wp(2478, 7568, 0), wp(2481, 7572, 0))
  self.chapel = Zone:new(wp(2482, 7564, 0), wp(2492, 7575, 0))
  self.behindChapel = Zone:new(wp(2493, 7563, 0), wp(2499, 7574, 0))
  self.behindBarracks = Zone:new(wp(2436, 7565, 0), wp(2441, 7573, 0))
  self.prisonBlock = Zone:new(wp(2244, 7574, 0), wp(2272, 7613, 0))
  self.solitary = Zone:new(wp(2434, 7377, 0), wp(2447, 7420, 0))
  self.solitaryEast = Zone:new(wp(2448, 7398, 0), wp(2450, 7405, 0))
  self.warRoom = Zone:new(wp(2644, 7566, 0), wp(2661, 7590, 0))
  self.vaultCentre = Zone:new(wp(2459, 7380, 0), wp(2469, 7390, 0))
  self.iceQuadrant = Zone:new(wp(2448, 7380, 0), wp(2458, 7390, 0))
  self.bloodHall = Zone:new(wp(2459, 7364, 0), wp(2491, 7372, 0))
  self.bloodPuzzleArea = Zone:new(wp(2459, 7372, 0), wp(2469, 7379, 0))
  self.smokeQuadrant = Zone:new(wp(2470, 7376, 0), wp(2494, 7400, 0))
  self.shadowQuadrant = Zone:new(wp(2455, 7391, 0), wp(2469, 7408, 0))
  self.iceCastSpot = Zone:new(wp(2437, 7386, 0), wp(2439, 7388, 0))
  self.bloodCastSpot = Zone:new(wp(2489, 7572, 0), wp(2491, 7574, 0))
  self.smokeCastSpot = Zone:new(wp(2480, 7588, 0), wp(2482, 7590, 0))
  self.shadowCastSpot = Zone:new(wp(2645, 7579, 0), wp(2647, 7581, 0))
end

function Trindine:setupRequirements()
  self.inMainFortress = ZoneRequirement:new(self.mainFortress)
  self.inChapel = ZoneRequirement:new({ self.chapelEntrance, self.chapel })
  self.inBehindChapel = ZoneRequirement:new(self.behindChapel)
  self.inBehindBarracks = ZoneRequirement:new(self.behindBarracks)
  self.inPrisonBlock = ZoneRequirement:new(self.prisonBlock)
  self.inSolitary = ZoneRequirement:new({ self.solitary, self.solitaryEast })
  self.inWarRoom = ZoneRequirement:new(self.warRoom)
  self.inVaultCentre = ZoneRequirement:new(self.vaultCentre)
  self.inIceQuadrant = ZoneRequirement:new(self.iceQuadrant)
  self.inBloodQuadrant = ZoneRequirement:new({ self.bloodHall, self.bloodPuzzleArea })
  self.inSmokeQuadrant = ZoneRequirement:new(self.smokeQuadrant)
  self.inShadowQuadrant = ZoneRequirement:new(self.shadowQuadrant)
  self.inVaultQuadrant =
    ZoneRequirement:new({ self.iceQuadrant, self.bloodHall, self.bloodPuzzleArea, self.smokeQuadrant, self.shadowQuadrant })
  self.inVault = Logic.OR(self.inVaultCentre, self.inVaultQuadrant)
  self.nearSmokeExit = Logic.OR(self.inVaultCentre, self.inSmokeQuadrant)

  self.iceDialActive = VarRequirement:new("ARCH_KHARIDET_MQ_ICE_PUZZLE", 1) --1 means scroll used
  self.iceSolved = VarRequirement:new("ARCH_KHARIDET_MQ_ICE_PUZZLE", 2, ">=") --2 is door opening, 3 is door open, same action
  self.bloodDialActive = VarRequirement:new("ARCH_KHARIDET_MQ_BLOOD_PUZZLE", 1)
  self.bloodSolved = VarRequirement:new("ARCH_KHARIDET_MQ_BLOOD_PUZZLE", 2, ">=")
  self.smokeDialActive = VarRequirement:new("ARCH_KHARIDET_MQ_SMOKE_PUZZLE", 1)
  self.smokeSolved = VarRequirement:new("ARCH_KHARIDET_MQ_SMOKE_PUZZLE", 2, ">=")
  self.shadowDialActive = VarRequirement:new("ARCH_KHARIDET_MQ_SHADOW_PUZZLE", 1)
  self.shadowSolved = VarRequirement:new("ARCH_KHARIDET_MQ_SHADOW_PUZZLE", 2, ">=")
  self.cellDoorOpen = VarRequirement:new("ARCH_KHARIDET_MQ_CELL_CONTROLLER", 2):named("Time Served mystery completed")
  self.warTableActive = VarRequirement:new("ARCH_KHARIDET_PRAETORIUM_DOOR", 1)
  self.vaultClosed = VarRequirement:new("ARCH_KHARIDET_MQ_VAULT_PROGRESS", 0)
  self.memoryNotHandedIn = VarRequirement:new("ARCH_KHARIDET_MQ_VAULT_PROGRESS", 1)
  self.engrammeterInVault = VarRequirement:new("ARCH_KHARIDET_MQ_VAULT_ENGRAMMETER", 1)
  self.trindineVisible = VarRequirement:new("ARCH_KHARIDET_TRINDINE_MULTI", 1, ">=")
  self.engrammeterCharge = VarCountRequirement:new("Engrammeter charge", "ARCH_MAHMEM_CHARGES", 500)

  self.anchorLit = {}
  for i = 1, #anchors do
    self.anchorLit[i] = VarRequirement:new("ARCH_KHARIDET_LIGHT_0" .. i, 1)
  end
  self.batteries = ItemRequirement:new("Pylon battery", battery, batteriesPerAnchor * #anchors)
  self.allAnchorsLit = AllAnchorsLit:new(self.anchorLit, self.batteries)
  self.pylonActive = VarRequirement:new("COMBATV2_TARGET_SIDE_PANEL_PLAYER_ARCH_KHARIDET_PYLON_EFFECT", 1):named("Pylon active")
  self.visibilityRing = ItemRequirement:new("Ring of visibility", visibilityRing):includeWorn()
  self.pylonAndRing = Logic.AND(self.pylonActive, self.visibilityRing):setText("Pylon active and a ring of visibility worn")
  self.shadowAccess = Logic.OR(self.allAnchorsLit, self.batteries, self.pylonAndRing)
    :setText("Access to the Praetorium")
    :setNote("The helper can only check the pylon inside the fortress.")

  self.pontifexRing = ItemRequirement:new("Pontifex signet ring", pontifexRing):includeToolBelt("TOOLBELT_PONTIFEX_RING"):includeWorn()
  self.timepiece = ItemRequirement:new("Ancient timepiece", timepiece):hideConditioned(self.cellDoorOpen)
  self.timeServedOrTimepiece = Logic.OR(self.cellDoorOpen, self.timepiece):setText("Time Served, or an ancient timepiece to complete it")
  self.memories = Requirement:new("500 vibrant or better memories (obtainable during quest)")
  self.archTutorialDone = VarRequirement:new("ARCH_TUTORIAL", 100, ">=")
  self.journal = ItemRequirement:new("Archaeology journal", journal):hideConditioned(Logic.NOT(self.archTutorialDone))
  --Dr Nabanik only lends the scrolls below 107 Archaeology; above it you restore your own
  self.archaeology107 = SkillRequirement:new(SkillType.ARCHAEOLOGY, 107)
  self.getsLoanedScrolls = Logic.NOT(self.archaeology107)
  self.iceScrollUsed = VarRequirement:new("ARCH_KHARIDET_MQ_ICE_PUZZLE", 1, ">=")
  self.bloodScrollUsed = VarRequirement:new("ARCH_KHARIDET_MQ_BLOOD_PUZZLE", 1, ">=")
  self.smokeScrollUsed = VarRequirement:new("ARCH_KHARIDET_MQ_SMOKE_PUZZLE", 1, ">=")
  self.shadowScrollUsed = VarRequirement:new("ARCH_KHARIDET_MQ_SHADOW_PUZZLE", 1, ">=")
  self.inciteFear = ItemRequirement:new("'Incite Fear' spell scroll", inciteFear):setHighlightInInventory()
  self.exsanguinate = ItemRequirement:new("'Exsanguinate' spell scroll", exsanguinate):setHighlightInInventory()
  self.smokeCloud = ItemRequirement:new("'Smoke Cloud' spell scroll", smokeCloud):setHighlightInInventory()
  self.animateDead = ItemRequirement:new("'Animate Dead' spell scroll", animateDead):setHighlightInInventory()
  self.depletedEngrammeter = ItemRequirement:new("Shadow engrammeter (depleted)", depletedEngrammeter):setHighlightInInventory()
  self.chargedEngrammeter = ItemRequirement:new("Shadow engrammeter", chargedEngrammeter):setHighlightInInventory()
  self.trindineMemory = ItemRequirement:new("Trindine's memory", memory)
  self.page1OnFloor = GroundItemRequirement:new(page1)
  self.page2OnFloor = GroundItemRequirement:new(page2)

  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.scrollSlots = FreeInventorySlotRequirement:new(4):hideConditioned(self.archaeology107)
  self.missingScrollSlots = FreeSlotsRequirement:new({
    self.inciteFear:copy():hideConditioned(self.iceScrollUsed),
    self.exsanguinate:copy():hideConditioned(self.bloodScrollUsed),
    self.smokeCloud:copy():hideConditioned(self.smokeScrollUsed),
    self.animateDead:copy():hideConditioned(self.shadowScrollUsed),
  })

  self.itemReqs = {
    self.pontifexRing,
    self.timepiece,
    self.inciteFear:copy():hideConditioned(self.getsLoanedScrolls, self.iceScrollUsed),
    self.exsanguinate:copy():hideConditioned(self.getsLoanedScrolls, self.bloodScrollUsed),
    self.smokeCloud:copy():hideConditioned(self.getsLoanedScrolls, self.smokeScrollUsed),
    self.animateDead:copy():hideConditioned(self.getsLoanedScrolls, self.shadowScrollUsed),
  }
  self.itemRecs = { self.journal }

  self.skillReqs = {
    SkillRequirement:new(SkillType.ARCHAEOLOGY, 58),
    SkillRequirement:new(SkillType.DIVINATION, 60),
  }
end

function Trindine:setupSteps()
  self.enterFortMain = LocStep:parent(self, "Go into the main fortress through the fort entrance.", fortEntrance, fortEntranceLoc)
    :addDialogStep("Main fortress")
    :addRecommended(self.journal)
    :addTele()
  self.enterFortPrison = LocStep:parent(self, "Go into the prison block through the fort entrance.", fortEntrance, fortEntranceLoc)
    :addDialogStep("Prison block")
    :addRecommended(self.journal)
    :addTele()
  self.enterFortWarRoom = LocStep:parent(self, "Go into the war room through the fort entrance.", fortEntrance, fortEntranceLoc)
    :addDialogStep("Praetorium")
    :addRecommended(self.journal)
    :addTele()
  self.climbRope = LocStep:new(self, "Climb the rope out of the fort.", rope, ropeLoc)
  self.goThroughPrisonDoor = LocStep:parent(self, "Go through the prison door in the west of the fortress.", prisonDoor, prisonDoorLoc)
  self.leavePrisonBlock = LocStep:new(self, "Leave the prison block through the door.", prisonExit, prisonExitLoc)
  self.useMechanism =
    LocStep:parent(self, "Inspect the ancient mechanism and insert the ancient timepiece.", mechanism, mechanismLoc, self.timepiece)
      :addDialogStep("Yes, insert it.")
  self.enterSolitary = LocStep:parent(self, "Go through the east door into solitary confinement.", solitaryDoor, solitaryDoorLoc)
  self.leaveSolitary = LocStep:new(self, "Leave solitary confinement through the door.", solitaryExit, solitaryExitLoc)
  self.passBarrier =
    LocStep:new(self, "Pass through the Pontifex barrier in the south-east of the fortress.", barrier, barrierLoc, self.pontifexRing)
  self.crossBarracksWall = LocStep:new(self, "Climb over the crumbled wall south of the barracks.", barracksWall, barracksWallLoc)
  self.crossChapelWall = LocStep:new(self, "Climb over the crumbled wall at the east end of the chapel.", chapelWall, chapelWallLoc)
  self.enterWarTable =
    LocStep:parent(self, "Enter the war room through the war table in the middle of the fortress.", warTable, warTableLoc)
  self.leaveWarRoom = LocStep:new(self, "Leave the war room through the war table.", warTableExit, warTableExitLoc):addDialogStep("Yes.")
  self.pressIceButton = LocStep:parent(self, "Press the ice button.", iceButton, iceButtonLoc):addDialogStep("Yes.")
  self.pressBloodButton = LocStep:parent(self, "Press the blood button.", bloodButton, bloodButtonLoc):addDialogStep("Yes.")
  self.pressSmokeButton = LocStep:parent(self, "Press the smoke button.", smokeButton, smokeButtonLoc):addDialogStep("Yes.")
  self.pressShadowButton = LocStep:parent(self, "Press the shadow button.", shadowButton, shadowButtonLoc):addDialogStep("Yes.")
  self.enterVault = LocStep:parent(self, "Press the smoke button west of the oven and enter the vault.", smokeButton, smokeButtonLoc)
    :addDialogStep("Enter the vault.")
  self.enterVaultFromWarRoom = LocStep:parent(self, "Press the shadow button and enter the vault.", shadowButton, shadowButtonLoc)
    :addDialogStep("Enter the vault.")
  self.leaveIceVault = LocStep:new(self, "Leave through the vault exit.", iceExit, iceExitLoc)
  self.leaveBloodVault = LocStep:new(self, "Leave through the vault exit.", bloodExit, bloodExitLoc)
  self.leaveSmokeVault = LocStep:new(self, "Leave through the vault exit.", smokeExit, smokeExitLoc)
  self.leaveShadowVault = LocStep:new(self, "Leave through the vault exit.", shadowExit, shadowExitLoc)
  self.resetIceDials =
    LocStep:new(self, "Leave through the vault exit, then press the ice button again to reset the dials.", iceExit, iceExitLoc)
  self.resetBloodDials =
    LocStep:new(self, "Leave through the vault exit, then press the blood button again to reset the dials.", bloodExit, bloodExitLoc)
  self.resetSmokeDials =
    LocStep:new(self, "Leave through the vault exit, then press the smoke button again to reset the dials.", smokeExit, smokeExitLoc)
  self.resetShadowDials =
    LocStep:new(self, "Leave through the vault exit, then press the shadow button again to reset the dials.", shadowExit, shadowExitLoc)
  self.takeEngrammeter =
    LocStep:parent(self, "Pick up the shadow engrammeter in the middle of the vault.", engrammeter, vaultCentreLoc, self.freeSlot)
  self.powerAnchor = {}
  for i, anchor in ipairs(anchors) do
    self.powerAnchor[i] = LocStep
      :parent(self, formatStr("Power the shadow anchor {}.", anchor.where), anchor.loc, anchor.coord, self.batteries)
      :addDialogStep("Yes.")
  end

  self.startQuest = NpcStep
    :new(self, "Talk to Dr Nabanik by the bank chest at the Kharid-et Dig Site.", nabanik, nabanikLoc, self.scrollSlots)
    :addDialogStep("Accept quest")
    :addRecommended(self.journal)
    :addTele()
  self.askForScroll = NpcStep:new(self, "Ask Dr Nabanik for the missing spell scrolls.", nabanik, nabanikLoc, self.missingScrollSlots)
  self.askForEngrammeter = NpcStep:new(self, "Ask Dr Nabanik for a new shadow engrammeter.", nabanik, nabanikLoc, self.freeSlot)
    :addDialogStep("I want to talk about mysteries.", "The Vault of Shadows.", "Yes.")
  self.handInMemory = NpcStep:new(self, "Bring Trindine's memory to Dr Nabanik.", nabanik, nabanikLoc, self.trindineMemory)
    :addDialogStep("I want to talk about mysteries.", "The Vault of Shadows.")
  self.talkToTrindine = NpcStep:new(self, "Talk to Praetor Trindine in the middle of the vault.", trindine, vaultCentreLoc)
  self.talkToNabanik = NpcStep:new(self, "Talk to Dr Nabanik.", nabanik, nabanikLoc)
  self.chargeEngrammeter = NpcStep:new(
    self,
    "Harvest and fill the engrammeter with vibrant memories in the South Feldip Hills. Higher-tier memories can be used as well.",
    vibrantWisps,
    vibrantWispsLoc,
    self.depletedEngrammeter,
    self.engrammeterCharge
  ):addTele()

  self.pickUpPage1 = ObjStep:new(self, "Pick up Praetor's log page 1.", page1, page1Loc)
  self.pickUpPage2 = ObjStep:new(self, "Pick up Praetor's log page 2.", page2, page2Loc)

  self.castInciteFear =
    DetailedStep
      :new(self, "Cast the 'Incite Fear' scroll next to the dial at the south end of the corridor.", iceButtonLoc, self.inciteFear)
      :addHighlightZones(self.iceCastSpot, { item = inciteFear[1] })
  self.castExsanguinate =
    DetailedStep:new(self, "Cast the 'Exsanguinate' scroll next to the dial north of the Orcus altar.", bloodButtonLoc, self.exsanguinate)
      :addHighlightZones(self.bloodCastSpot, { item = exsanguinate[1] })
  self.castSmokeCloud = DetailedStep
    :new(self, "Cast the 'Smoke Cloud' scroll next to the dial west of the oven.", smokeButtonLoc, self.smokeCloud)
    :addHighlightZones(self.smokeCastSpot, { item = smokeCloud[1] })
  self.castAnimateDead =
    DetailedStep:new(self, "Cast the 'Animate Dead' scroll next to the dial in the small west room.", shadowButtonLoc, self.animateDead)
      :addHighlightZones(self.shadowCastSpot, { item = animateDead[1] })
  self.waitForVault = DetailedStep:new(self, "Wait for the vault to open.")
  self.goToCentre = DetailedStep:new(self, "Walk to the middle of the vault.", vaultCentreLoc):addTileMarkers(vaultCentreLoc)
  self.operateEngrammeter =
    DetailedStep
      :new(self, "Operate the shadow engrammeter in the middle of the vault.", vaultCentreLoc, self.chargedEngrammeter, self.freeSlot)
      :addTileMarkers(vaultCentreLoc)
  self.seeTrindine = DetailedStep:new(self, "Wear a ring of visibility, or reactivate the pylon, to see Trindine.")

  self.icePuzzle = DialPuzzle.build(self, "ice", self.resetIceDials)
  self.bloodPuzzle = DialPuzzle.build(self, "blood", self.resetBloodDials)
  self.smokePuzzle = DialPuzzle.build(self, "smoke", self.resetSmokeDials)
  self.shadowPuzzle = DialPuzzle.build(self, "shadow", self.resetShadowDials)

  local function addExits(step)
    return step
      :addStep(self.inIceQuadrant, self.leaveIceVault)
      :addStep(Logic.AND(self.inBloodQuadrant, self.page2OnFloor, self.freeSlot), self.pickUpPage2)
      :addStep(self.inBloodQuadrant, self.leaveBloodVault)
      :addStep(self.nearSmokeExit, self.leaveSmokeVault)
      :addStep(Logic.AND(self.inShadowQuadrant, self.page1OnFloor, self.freeSlot), self.pickUpPage1)
      :addStep(self.inShadowQuadrant, self.leaveShadowVault)
      :addStep(self.inSolitary, self.leaveSolitary)
      :addStep(self.inPrisonBlock, self.leavePrisonBlock)
      :addStep(self.inWarRoom, self.leaveWarRoom)
      :addStep(self.inBehindChapel, self.crossChapelWall)
      :addStep(self.inChapel, self.passBarrier)
      :addStep(self.inBehindBarracks, self.crossBarracksWall)
  end

  local function fromFort(step, text) return addExits(ConditionalStep:new(self, step, text)):addStep(self.inMainFortress, self.climbRope) end

  self.goToNabanik = fromFort(self.startQuest, "Talk to Dr Nabanik by the bank chest at the Kharid-et Dig Site.")
  self.replaceScroll = fromFort(self.askForScroll, "Ask Dr Nabanik for the missing spell scrolls.")
  self.replaceEngrammeter = fromFort(self.askForEngrammeter, "Ask Dr Nabanik for a new shadow engrammeter.")
  self.bringMemory = fromFort(self.handInMemory, "Bring Trindine's memory to Dr Nabanik.")
  self.finishQuest = fromFort(self.talkToNabanik, "Talk to Dr Nabanik.")

  --walks the player through all anchors, assuming a start from the rope
  self.anchorRoute = ConditionalStep:new(self, self.enterWarTable, "Power all eight shadow anchors.")
    :addStep(Logic.AND(self.inBehindBarracks, Logic.NOT(self.anchorLit[2])), self.powerAnchor[2])
    :addStep(self.inBehindBarracks, self.crossBarracksWall)
    :addStep(Logic.AND(self.inBehindChapel, Logic.NOT(self.anchorLit[5])), self.powerAnchor[5])
    :addStep(self.inBehindChapel, self.crossChapelWall)
    :addStep(Logic.AND(self.inChapel, Logic.NOT(self.anchorLit[4])), self.powerAnchor[4])
    :addStep(Logic.AND(self.inChapel, Logic.NOT(self.anchorLit[5])), self.crossChapelWall)
    :addStep(self.inChapel, self.passBarrier)
    :addStep(Logic.NOT(self.anchorLit[8]), self.powerAnchor[8])
    :addStep(Logic.NOT(self.anchorLit[7]), self.powerAnchor[7])
    :addStep(Logic.NOT(self.anchorLit[1]), self.powerAnchor[1])
    :addStep(Logic.NOT(self.anchorLit[2]), self.crossBarracksWall)
    :addStep(Logic.NOT(self.anchorLit[3]), self.powerAnchor[3])
    :addStep(Logic.NOT(self.anchorLit[4]), self.passBarrier)
    :addStep(Logic.NOT(self.anchorLit[5]), self.passBarrier)
    :addStep(Logic.NOT(self.anchorLit[6]), self.powerAnchor[6])
  self.powerAnchors = PuzzleWrapperStep:new(
    self,
    self.anchorRoute,
    formatStr("Power all eight shadow anchors in the fortress, {} pylon batteries each.", batteriesPerAnchor)
  )

  self.iceVault = ConditionalStep:new(self, self.enterFortPrison, "Activate the ice dial in solitary confinement and solve its puzzle.")
    :addStep(Logic.AND(Logic.NOT(self.iceDialActive), Logic.NOT(self.inciteFear), self.getsLoanedScrolls), self.replaceScroll)
    :addStep(Logic.AND(self.inIceQuadrant, self.iceDialActive), self.icePuzzle)
    :addStep(Logic.AND(self.inSolitary, self.iceDialActive), self.pressIceButton)
    :addStep(self.inSolitary, self.castInciteFear)
    :addStep(Logic.AND(self.inPrisonBlock, self.cellDoorOpen), self.enterSolitary)
    :addStep(self.inPrisonBlock, self.useMechanism)
  addExits(self.iceVault):addStep(self.inMainFortress, self.goThroughPrisonDoor)

  self.bloodVault = ConditionalStep:new(self, self.enterFortMain, "Activate the blood dial in the chapel and solve its puzzle.")
    :addStep(Logic.AND(Logic.NOT(self.bloodDialActive), Logic.NOT(self.exsanguinate), self.getsLoanedScrolls), self.replaceScroll)
    :addStep(Logic.AND(self.inBloodQuadrant, self.bloodDialActive), self.bloodPuzzle)
    :addStep(Logic.AND(self.inChapel, self.bloodDialActive), self.pressBloodButton)
    :addStep(self.inChapel, self.castExsanguinate)
  addExits(self.bloodVault):addStep(self.inMainFortress, self.passBarrier)

  self.smokeVault = ConditionalStep:new(self, self.enterFortMain, "Activate the smoke dial west of the oven and solve its puzzle.")
    :addStep(Logic.AND(Logic.NOT(self.smokeDialActive), Logic.NOT(self.smokeCloud), self.getsLoanedScrolls), self.replaceScroll)
    :addStep(Logic.AND(self.inSmokeQuadrant, self.smokeDialActive), self.smokePuzzle)
  addExits(self.smokeVault)
    :addStep(Logic.AND(self.inMainFortress, self.smokeDialActive), self.pressSmokeButton)
    :addStep(self.inMainFortress, self.castSmokeCloud)

  self.shadowVault = ConditionalStep:new(
    self,
    self.enterFortMain,
    "Power the shadow anchors if needed, then activate the shadow dial in the war room and solve its puzzle."
  )
    :addStep(Logic.AND(Logic.NOT(self.shadowDialActive), Logic.NOT(self.animateDead), self.getsLoanedScrolls), self.replaceScroll)
    :addStep(Logic.AND(self.inShadowQuadrant, self.shadowDialActive), self.shadowPuzzle)
    :addStep(Logic.AND(self.inWarRoom, self.shadowDialActive), self.pressShadowButton)
    :addStep(self.inWarRoom, self.castAnimateDead)
    :addStep(Logic.AND(self.inMainFortress, Logic.NOT(self.warTableActive)), self.powerAnchors)
  addExits(self.shadowVault):addStep(self.inMainFortress, self.enterWarTable):addStep(self.allAnchorsLit, self.enterFortWarRoom)

  self.toVault = ConditionalStep:new(self, self.enterFortMain, "Go to the middle of the vault.")
    :addStep(self.inVaultQuadrant, self.goToCentre)
    :addStep(self.inWarRoom, self.enterVaultFromWarRoom)
  addExits(self.toVault):addStep(self.inMainFortress, self.enterVault):addStep(self.allAnchorsLit, self.enterFortWarRoom)

  self.getMemory = ConditionalStep:new(self, self.replaceEngrammeter, "Charge the shadow engrammeter and operate it in the vault.")
    :addStep(Logic.AND(self.chargedEngrammeter, self.inVaultCentre), self.operateEngrammeter)
    :addStep(self.chargedEngrammeter, self.toVault)
    :addStep(self.depletedEngrammeter, self.chargeEngrammeter)
    :addStep(Logic.AND(self.engrammeterInVault, self.inVault), self.takeEngrammeter)
    :addStep(self.engrammeterInVault, self.toVault)

  --Trindine shows once the anchors, the pylon or a ring of visibility let you see her (the game rechecks on leaving or entering the fort)
  self.freeTrindine = ConditionalStep:new(self, self.enterFortMain, "Talk to Praetor Trindine in the middle of the vault.")
    :addStep(Logic.AND(self.inVaultCentre, self.trindineVisible), self.talkToTrindine)
    :addStep(self.trindineVisible, self.toVault)
    :addStep(self.inVault, self.seeTrindine)
    :addStep(self.inMainFortress, self.toVault)
  addExits(self.freeTrindine):addStep(self.allAnchorsLit, self.toVault)

  self.openTheVault = ConditionalStep
    :new(self, self.freeTrindine, "Open the vault.")
    :addStep(Logic.NOT(self.shadowSolved), self.shadowVault) --I switched the wiki order to start with Shadow so people with just pylon can rush it
    :addStep(Logic.NOT(self.bloodSolved), self.bloodVault)
    :addStep(Logic.NOT(self.smokeSolved), self.smokeVault)
    :addStep(Logic.NOT(self.iceSolved), self.iceVault)
    :addStep(self.vaultClosed, self.waitForVault)
    :addStep(Logic.AND(self.memoryNotHandedIn, self.trindineMemory), self.bringMemory)
    :addStep(self.memoryNotHandedIn, self.getMemory)
end

function Trindine:loadSteps()
  return {
    [0] = self.goToNabanik,
    [1] = self.openTheVault,
    [2] = self.finishQuest,
  }
end

function Trindine:getGeneralRequirements() return { self.timeServedOrTimepiece, self.shadowAccess, self.memories } end

function Trindine:getWatchedRequirements()
  return {
    self.shadowAccess,
    self.getsLoanedScrolls,
    self.iceScrollUsed,
    self.bloodScrollUsed,
    self.smokeScrollUsed,
    self.shadowScrollUsed,
    self.archTutorialDone,
    table.unpack(self.anchorLit),
  }
end

function Trindine:getRequiredItems() return self.itemReqs end

function Trindine:getRecommendedItems() return self.itemRecs end

function Trindine:getSkillRequirements() return self.skillReqs end

function Trindine:getSections()
  return {
    Section:new("Starting off", { self.goToNabanik }),
    Section:new("The vault doors", { self.shadowVault, self.bloodVault, self.smokeVault, self.iceVault }),
    Section:new("Trindine's memory", { self.waitForVault, self.getMemory, self.bringMemory, self.freeTrindine }),
    Section:new("Finishing up", { self.finishQuest }),
  }
end

function Trindine:getRewards()
  return {
    Reward:experience(SkillType.DIVINATION, 25000),
    Reward:new(
      "Two ghost praetorians by the smoke and shadow buttons each give a one-off batch of materials (needs a ring of visibility or Sliske's gift, and all shadow anchors powered)"
    ),
  }
end

return Trindine
