local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local Step = require("src/steps/step")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local SkillRequirement = require("src/requirements/skill")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")

local Lodestones = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local wp = Coords.worldPoint

local CrabInCaveNpc = { id.NPC.WENDLE_CRAB_CAVE_1, id.NPC.WENDLE_CRAB_CAVE_2, id.NPC.WENDLE_CRAB_CAVE_3 }
local BeachCrabsNpc = { id.NPC.WENDLE_CRAB_LEADER_1, id.NPC.WENDLE_CRAB_LEADER_2, id.NPC.WENDLE_CRAB_LEADER_3 }
local ShellyShopNpc = { id.NPC.QUEST_CRAB_SMALL_CRAB_SPOKESPERSON, id.NPC.QUEST_CRAB_SMALL_CRAB_SPOKESPERSON_VILLAGE_MULTI }
local ShellyCaveNpc = { id.NPC.QUEST_CRAB_SMALL_CRAB_SPOKESPERSON_CAVE_MULTI }
local ShellyTrailNpc = { id.NPC.WENDLE_SMALL_CRAB_SPOKESPERSON_BEACH_MULTI, id.NPC.QUEST_CRAB_SMALL_CRAB_SPOKESPERSON_TRAIL_MULTI }
local AdamNpc = { id.NPC.WENDLE_LEADER_CARPENTER, 32857, 32860 }
local ZekeNpc = { id.NPC.WENDLE_LEADER_HUNTER, 32859, 32862 }
local EstherNpc = { id.NPC.WENDLE_LEADER_HERBALIST, 32858, 32861 }
local VillagersNpc = {
  id.NPC.WENDLE_VILLAGER_CHATTING_M,
  id.NPC.WENDLE_VILLAGER_1_WANDER_M,
  id.NPC.WENDLE_VILLAGER_2_WANDER_M,
  id.NPC.WENDLE_VILLAGER_3_WANDER_M,
  id.NPC.WENDLE_VILLAGER_CHATTING_F,
  id.NPC.WENDLE_VILLAGER_1_WANDER_F,
  id.NPC.WENDLE_VILLAGER_2_WANDER_F,
  id.NPC.WENDLE_VILLAGER_3_WANDER_F,
  id.NPC.WENDLE_MARKET_SELLER_BAKER,
  id.NPC.WENDLE_MARKET_SELLER_FISH,
  id.NPC.WENDLE_MARKET_SELLER_GROCER,
}

local Noticeboard = { id.Loc.WENDLE_NOTICEBOARD_MULTI, id.Loc.WENDLE_NOTICEBOARD, id.Loc.WENDLE_NOTICEBOARD_INACTIVE }
local CrabHut1 =
  { id.Loc.QUEST_CRAB_HUT_1_MULTI, id.Loc.QUEST_CRAB_HUT_BUILT, id.Loc.QUEST_CRAB_HUT_INACTIVE, id.Loc.QUEST_CRAB_HUT_UNBUILT }
local CrabHut2 =
  { id.Loc.QUEST_CRAB_HUT_2_MULTI, id.Loc.QUEST_CRAB_HUT_BUILT_V2, id.Loc.QUEST_CRAB_HUT_INACTIVE, id.Loc.QUEST_CRAB_HUT_UNBUILT }
local CrabHut3 =
  { id.Loc.QUEST_CRAB_HUT_3_MULTI, id.Loc.QUEST_CRAB_HUT_BUILT_V3, id.Loc.QUEST_CRAB_HUT_INACTIVE, id.Loc.QUEST_CRAB_HUT_UNBUILT }

local TalkAboutChatLine = "Talk about 'Hermit Permits'"

---@class HermitPermits: QuestHelper
local HermitPermits = QuestHelper:new("Hermit Permits", "QUEST_CRAB")

function HermitPermits:setupRequirements()
  self.ballOfWool = ItemRequirement:new("Ball of wool", id.Obj.BALL_OF_WOOL)
  self.seaweed = ItemRequirement:new("Seaweed", id.Obj.SEAWEED, 6):setObtainableDuringQuest()
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE, 3)

  -- Quest Obtained Items
  self.freshCrabClaw = ItemRequirement:new("Fresh crab claw", id.Obj.HUNDRED_PIRATE_CRAB_SHELL_CLAW):setHighlightInInventory()
  self.freshCrabClawDropped = GroundItemRequirement:new(id.Obj.HUNDRED_PIRATE_CRAB_SHELL_CLAW)
  self.unstrungCrabAmulet = ItemRequirement:new("Crab amulet (unstrung)", id.Obj.CRAB_AMULET_UNSTRUNG):setHighlightInInventory()
  self.crabAmulet = ItemRequirement:new("Crab amulet", id.Obj.CRAB_AMULET)
  self.crabulet = ItemRequirement:new("Crabulet", id.Obj.CRABULET)
  self.permissionForm = ItemRequirement:new("Planning permission form", id.Obj.QUEST_CRAB_PLANNING_PERMISSION_FORM)

  self.isHermitNearby = NPCRequirement:new("Hermit", id.NPC.WENDLE_HERMIT)
  self.isEstherNearby = NPCRequirement:new("", EstherNpc)
  self.allSignaturesCollected = VarCountRequirement:new("Villager Signatures", "QUEST_CRAB_SIGNATURE_COUNT", 5)
  self.adamPlanningPermission = VarRequirement:new("QUEST_CRAB_PLANNING_PERMISSION_ADAM", 1, "==", "VarPlayer")
  self.zekePlanningPermission = VarRequirement:new("QUEST_CRAB_PLANNING_PERMISSION_ZEKE", 1, "==", "VarPlayer")

  self.itemReqs = { self.ballOfWool, self.seaweed, self.rope }
  self.skillReqs = { SkillRequirement:new(SkillType.CONSTRUCTION, 5, false), SkillRequirement:new(SkillType.CRAFTING, 15, false) }
end

function HermitPermits:setupZones() end

function HermitPermits:setupSteps()
  self.startQuest = LocStep:new(self, "Read the Village Noticeboard", Noticeboard, wp(3490, 1516, 0))
    :addDialogStep("HELP NEEDED! Crabs running amok.", "Accept Quest")

  self.talkToHannah = NpcStep:new(self, "Talk to Grocer Hannah in the food shop.", id.NPC.WENDLE_GROCER, wp(3493, 1546, 0))
    :addDialogStep(TalkAboutChatLine, "That is quite a lot of crabs.", "I've seen more crabs than this on my adventures.")
  self.noStrikethroughChat = VarRequirement:new("CHAT_STRIKETHROUGH_CHAT_VAR", 0, "==", "VarPlayer")
  self.firstStrikethroughChat = VarRequirement:new("CHAT_STRIKETHROUGH_CHAT_VAR", 1, "==", "VarPlayer")
  self.secondStrikethroughChat = VarRequirement:new("CHAT_STRIKETHROUGH_CHAT_VAR", 3, "==", "VarPlayer")

  self.talkToHannahWithCrabs = ConditionalStep:new(self, self.talkToHannah:copy(), "Continue talking with Grocer Hannah.")
    :addStep(self.noStrikethroughChat, self.talkToHannah:copy():addDialogStep("I could try herding them out?"))
    :addStep(self.firstStrikethroughChat, self.talkToHannah:copy():addDialogStep("What if I threatened them?"))
    :addStep(self.secondStrikethroughChat, self.talkToHannah:copy():addDialogStep("I could just kill them all."))

  self.talkToShelly = NpcStep:new(self, "Talk to Shelly, the crab.", ShellyShopNpc, wp(3492, 1546, 0))
  self.talkToShellyTrail = NpcStep:new(self, "Follow and talk to Shelly when stopped.", ShellyTrailNpc)
  self.talkToShellyInMarket = self.talkToShellyTrail:copy():setWorldPoint(wp(3477, 1563, 0))
  self.talkToShellyOnPath = self.talkToShellyTrail:copy():setWorldPoint(wp(3455, 1591, 0))
  self.talkToShellyOnBeach = self.talkToShellyTrail:copy():setWorldPoint(wp(3440, 1597, 0))
  self.talkToShellyNearCave = self.talkToShellyTrail:copy():setWorldPoint(wp(3450, 1622, 0))

  local function getFollowState(desired) return VarRequirement:new("QUEST_CRAB_FOLLOW_SMALL_CRAB", desired, "==", "VarPlayer") end

  self.followAndTalkToShelly = ConditionalStep
    :new(self, self.talkToShelly, "Follow Shelly's trail and Talk to Shelly until you reach the cave.")
    :addStep(getFollowState(1), self.talkToShellyInMarket)
    :addStep(getFollowState(2), self.talkToShellyOnPath)
    :addStep(getFollowState(3), self.talkToShellyOnBeach)
    :addStep(getFollowState(4), self.talkToShellyNearCave)
  self.enterTheCave = LocStep:new(self, "Enter the cave to the east.", id.Loc.WENDLE_HERMIT_CAVE_ENTRANCE, wp(3458, 1619, 0))
  self.talkToHermit = NpcStep:new(self, "Talk to Hermit inside the cave.", id.NPC.WENDLE_HERMIT, wp(3413, 8031, 0))
  self.enterCaveTalkToHermit = ConditionalStep:new(self, self.enterTheCave):addStep(self.isHermitNearby, self.talkToHermit)

  self.killCrab = NpcStep:new(self, "Kill a Crab nearby.", CrabInCaveNpc)
  self.talkToHermitAgain =
    self.talkToHermit:copy():addDialogStep("Thank you, my crab brethren!", "...", "No thanks. This is all a bit weird.")
  self.craftStrungAmulet =
    DetailedStep
      :new(self, "Use the Crab amulet (unstrung) on a ball of wool to create the crabulet.", nil, self.unstrungCrabAmulet, self.ballOfWool)
      :makes(id.Obj.CRAB_AMULET)
  self.craftUnstrungAmulet = DetailedStep:new(self, "Click on the crab claw to craft it.", nil, self.freshCrabClaw)
    :makes(id.Obj.CRAB_AMULET_UNSTRUNG)
  self.pickUpFreshClaw = ObjStep:new(self, "Pick up the fresh crab claw", id.Obj.HUNDRED_PIRATE_CRAB_SHELL_CLAW)
  self.makeCrabulet = ConditionalStep:new(self, self.killCrab, "Craft a crabulet.")
    :addStep(
      self.crabAmulet,
      self.talkToHermitAgain:setText("Talk to Hermit again and complete the dialog in the cutscene."):setAllowInCutscene(true)
    )
    :addStep(self.unstrungCrabAmulet, self.craftStrungAmulet)
    :addStep(self.freshCrabClaw, self.craftUnstrungAmulet)
    :addStep(self.freshCrabClawDropped, self.pickUpFreshClaw)
  self.talkToShellyInCave = NpcStep:new(self, "Equip the Crabulet and talk to Shelly.", ShellyCaveNpc, wp(3413, 8031, 0))
    :addRequirements(self.crabulet:setHighlightInInventory():equipped())
  self.talkToShellyInFoodShop =
    self.talkToShelly:copy():setText("Return to Wendlewick and talk to Shelly in the food shop."):addTele(Lodestones.Wendlewick)
  self.talkToCrabsOnBeach = NpcStep:new(
    self,
    "Talk to Finn, Sandy, or Kai at the beach south of the Shrine of Inanna. Continue through all dialog.",
    BeachCrabsNpc,
    wp(3565, 1344, 0)
  )

  self.talkToEstherInLighthouse = NpcStep:new(self, "Talk to Esther.", EstherNpc, wp(3457, 1499, 1)):addDialogStep(TalkAboutChatLine)
  self.goUpLighthouseStairs = LocStep:new(self, "Climb up the lighthouse stairs.", id.Loc.WENDLE_LIGHTHOUSE_STAIRS_UP, wp(3449, 1495, 0))
  self.talkToEsther = ConditionalStep:new(self, self.talkToEstherInLighthouse, "Talk to Esther in the lighthouse.")
    :addStep(Logic.NOT(self.isEstherNearby), self.goUpLighthouseStairs)
  self.talkToAdam = NpcStep:new(self, "Talk to Adam in the northern building in Wendlewick.", AdamNpc, wp(3482, 1573, 0))
    :addTele(Lodestones.Wendlewick)
    :addDialogStep(TalkAboutChatLine)
  self.talkToZeke = NpcStep:new(self, "Talk to Zeke in the building to the east.", ZekeNpc, wp(3496, 1565, 0))
    :addDialogStep(TalkAboutChatLine)

  self.getPlanningPermission = ConditionalStep:new(self, self.talkToEsther)
    :addStep(Logic.NOT(self.adamPlanningPermission), self.talkToAdam)
    :addStep(Logic.NOT(self.zekePlanningPermission), self.talkToZeke)

  self.talkToAdamAgain = self.talkToAdam:copy():addRequirements(self.permissionForm)
  self.goDownLighthouseStairs =
    LocStep:new(self, "Climb down the lighthouse stairs.", id.Loc.WENDLE_LIGHTHOUSE_STAIRS_DOWN, wp(3451, 1495, 1))
  self.collectSignatures =
    NpcStep:new(self, "Get five villagers around Wendlewick to sign the planning permission form.", VillagersNpc, nil, self.permissionForm)
      :addDialogStep(TalkAboutChatLine)
      :addTele(Lodestones.Wendlewick)
  self.collectSignaturesForAdam = ConditionalStep:new(self, self.talkToAdamAgain, "Collect the signatures and return to Adam.")
    :addStep(self.isEstherNearby, self.goDownLighthouseStairs)
    :addStep(Logic.NOT(self.allSignaturesCollected), self.collectSignatures)

  self.talkToCrabsOnBeach2 = self.talkToCrabsOnBeach:copy()
  self.collectSeaweed = ObjStep:new(self, "Collect 6 seaweed from the beach to the west.", id.Obj.SEAWEED, wp(3543, 1333, 0))
  self.talkToCrabsAboutHuts = ConditionalStep
    :new(self, self.talkToCrabsOnBeach2, "Return to the crab leaders on the beach to talk about hut building.")
    :addStep(Logic.NOT(self.seaweed), self.collectSeaweed)

  self.builtHut1 = VarRequirement:new("QUEST_CRAB_HUT_1_PROGRESS", 5, "==", "VarPlayer")
  self.builtHut2 = VarRequirement:new("QUEST_CRAB_HUT_2_PROGRESS", 5, "==", "VarPlayer")
  self.builtHut3 = VarRequirement:new("QUEST_CRAB_HUT_3_PROGRESS", 5, "==", "VarPlayer")
  self.buildCrabHut1 = LocStep:new(self, "Build the Pile of driftwood.", CrabHut1, wp(3579, 1338, 0)):allowMultipleHighlights(false)
  self.buildCrabHut2 = LocStep:new(self, "Build the Pile of driftwood.", CrabHut2, wp(3575, 1338, 0)):allowMultipleHighlights(false)
  self.buildCrabHut3 = LocStep:new(self, "Build the Pile of driftwood.", CrabHut3, wp(3583, 1334, 0)):allowMultipleHighlights(false)

  self.talkToCrabsOnBeach3 = self.talkToCrabsOnBeach:copy()
  self.buildHuts = ConditionalStep:new(self, self.talkToCrabsOnBeach3)
    :addStep(Logic.NOT(self.builtHut3), self.buildCrabHut3)
    :addStep(Logic.NOT(self.builtHut1), self.buildCrabHut1)
    :addStep(Logic.NOT(self.builtHut2), self.buildCrabHut2)

  self.questComplete = Step:new(self, "Quest Complete!")
end

function HermitPermits:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[10] = self.talkToHannah
  steps[15] = self.talkToHannahWithCrabs
  steps[20] = self.followAndTalkToShelly
  steps[25] = self.followAndTalkToShelly
  steps[30] = self.enterCaveTalkToHermit
  steps[35] = self.makeCrabulet
  steps[40] = self.talkToShellyInCave
  steps[45] = self.talkToShellyInFoodShop
  steps[50] = self.talkToCrabsOnBeach
  steps[55] = self.getPlanningPermission
  steps[60] = self.collectSignaturesForAdam
  steps[65] = self.talkToCrabsAboutHuts
  steps[70] = self.buildHuts
  steps[80] = self.questComplete
  return steps
end

function HermitPermits:getCombatRequirements() return { Combat:new("Crab", CrabInCaveNpc, 29) } end

function HermitPermits:getRequiredItems() return self.itemReqs end

function HermitPermits:getSkillRequirements() return self.skillReqs end

function HermitPermits:getSections()
  return {
    Section:new("Getting started", {
      self.startQuest,
      self.talkToHannah,
      self.talkToHannahWithCrabs,
      self.talkToShelly,
      self.followAndTalkToShelly,
    }),
    Section:new("Obtaining the crabulet", {
      self.enterTheCave,
      self.talkToHermit,
      self.makeCrabulet,
      self.talkToShellyInCave,
      self.talkToShellyInFoodShop,
      self.talkToCrabsOnBeach,
    }, { self.ballOfWool }),
    Section:new("Getting permission", {
      self.talkToAdam,
      self.talkToZeke,
      self.talkToEsther,
      self.collectSignaturesForAdam,
    }),
    Section:new("Building the huts", {
      self.talkToCrabsAboutHuts,
      self.buildCrabHut3,
      self.buildCrabHut1,
      self.buildCrabHut2,
      self.talkToCrabsOnBeach3,
    }, { self.seaweed, self.rope }),
  }
end

function HermitPermits:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.CRAFTING, 1000, true),
    Reward:experience(SkillType.CONSTRUCTION, 500, true),
    Reward:new("Snippers, a feet slot cosmetic override"),
  }
end

return HermitPermits
