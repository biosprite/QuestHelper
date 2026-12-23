-- Tracked via QUEST_WENDLE_SECRETS_MAIN (varbit in QUEST_WENDLE_SECRETS_BASEVAR1, mask 0xFF), values 0 -> 170.
-- Reset by setting QUEST_WENDLE_SECRETS_BASEVAR1 through QUEST_WENDLE_SECRETS_BASEVAR5 to 0.
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local DropdownStep = require("quests/secrets-of-amberfell/dropdown-step")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local FreeInvSlotReq = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Zone = Coords.Zone
local wp = Coords.worldPoint
local rp = Coords.regionRelativePoint

local ranger = id.NPC.WENDLE_RANGER_BRIDGE
local rangerLoc = wp(3644, 1589, 0)
local adam = id.NPC.WENDLE_LEADER_CARPENTER
local adamLoc = wp(3482, 1573, 0)
local sorrel = id.NPC.AMBERFELL_LEADER
local sorrelLoc = wp(3732, 1573, 0)
local inanna = {
  id.NPC.AMBERFELL_INANNA_MULTI,
  id.NPC.QUEST_WENDLE_SECRETS_INANNA_TEMPLE_MULTI,
  id.NPC.QUEST_WENDLE_SECRETS_INANNA_WOUNDED,
  id.NPC.QUEST_WENDLE_SECRETS_INANNA,
}
local inannaVillageLoc = wp(3728, 1589, 0)
local inannaTempleLoc = wp(3747, 1654, 0)
local inannaDenLoc = rp(98, 95, 1)
local farmerRowan = id.NPC.AMBERFELL_FARMER
local farmerRowanLoc = wp(3736, 1564, 0)
local heather = id.NPC.AMBERFELL_CRAFTER
local heatherLoc = wp(3724, 1553, 0)
local fern = id.NPC.AMBERFELL_GATHERER
local fernLoc = wp(3746, 1581, 0)
local heywood = id.NPC.AMBERFELL_RANGER
local heywoodLoc = wp(3731, 1589, 0)
local ash = { id.NPC.QUEST_WENDLE_SECRETS_ASH_TEMPLE_MULTI, id.NPC.AMBERFELL_HUNTER }
local ashLoc = wp(3760, 1563, 0)
local ashTemple = id.NPC.AMBERFELL_HUNTER_CUTSCENE
local ashTempleLoc = wp(3743, 1657, 0)
local anya = {
  id.NPC.QUEST_WENDLE_SANGUINE_ANYA_POST_QUEST_MULTI,
  id.NPC.QUEST_WENDLE_SECRETS_ANYA_FOLLOWER,
  id.NPC.QUEST_WENDLE_SECRETS_ANYA,
}
local anyaCampLoc = wp(3600, 1381, 0)
local anyaDenLoc = rp(97, 95, 1)
local joanna = id.NPC.WENDLE_PRIESTESS
local joannaLoc = wp(3549, 1420, 0)
local mossbrain = id.NPC.WENDLE_FIRE_GOBLIN
local mossbrainLoc = wp(3647, 1364, 0)
local spiritMoths = {
  id.NPC.HUNTER_CHARM_MOTH_GOLD,
  id.NPC.HUNTER_CHARM_MOTH_GREEN,
  id.NPC.HUNTER_CHARM_MOTH_CRIMSON,
  id.NPC.HUNTER_CHARM_MOTH_BLUE,
}
local esther = id.NPC.WENDLE_LEADER_HERBALIST
local estherLoc = wp(3455, 1502, 1)
local vampyre = id.NPC.QUEST_WENDLE_SECRETS_VENATOR
local sanguineCrawler = { id.NPC.QUEST_WENDLE_SECRETS_SANGUINE_CRAWLER, id.NPC.QUEST_WENDLE_SECRETS_SANGUINE_CRAWLER_WEAKLING }

local bridge = id.Loc.WENDLE_AMBERFELL_BRIDGE_CROSS_ACTIVE
local bridgeLoc = wp(3653, 1589, 0)
local templeEntrance = id.Loc.QUEST_WENDLE_SECRETS_ENTRY_MARKER
local templeEntranceLoc = wp(3743, 1658, 0)
-- Each hollow tree (CHARM_MOTH_STUMP_1 to 4) is a multiloc showing one of these.
local hollowTree = { id.Loc.CHARM_MOTH_STUMP_ACTIVE, id.Loc.CHARM_MOTH_STUMP_EMPTY }
local hollowTreeLoc = wp(3557, 1620, 0)
local jackalopeBurrow = id.Loc.HUNTING_JACKALOPE_BURROW
local jackalopeBurrowLoc = wp(3531, 1404, 0)
local fullSnare = id.Loc.QUEST_WENDLE_SECRETS_PART_5_BLESSED_HUNTING_SNARE_FULL
local brokenSnare = id.Loc.QUEST_WENDLE_SECRETS_PART_5_BLESSED_HUNTING_SNARE_FAILED
local denExit = id.Loc.QUEST_WENDLE_SECRETS_PART_5_DEN_EXIT
local altar = id.Loc.WENDLE_ALTAR
local altarLoc = wp(3542, 1422, 0)
local lighthouseStairs = id.Loc.WENDLE_LIGHTHOUSE_STAIRS_UP
local lighthouseStairsLoc = wp(3449, 1495, 0)

local deductionNotes = id.Obj.QUEST_WENDLE_SECRETS_PART_2_PUZZLE_NOTES
local offeringBowl = id.Obj.QUEST_WENDLE_SECRETS_PART_5_OFFERING_BOWL
local blessedSnare = id.Obj.QUEST_WENDLE_SECRETS_PART_5_BLESSED_HUNTING_SNARE
local sacredMeat = id.Obj.QUEST_WENDLE_SECRETS_PART_5_BLESSED_JACKALOPE_MEAT
local fullSpiritJar = id.Obj.QUEST_WENDLE_SECRETS_PART_5_SPIRIT_JAR_FULL
local vialOfBlood = id.Obj.QUEST_WENDLE_SECRETS_INANNA_BLOOD
local empoweredAntisanguine = id.Obj.QUEST_WENDLE_SECRETS_ANTISANGUINE_PLUS

local CHOICES = { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }
local SPEAKERS = {
  id.Component.CHAT_V2_LEFT__TITLE_TEXT,
  id.Component.CHAT_V3__CHAT_LEFT_NAME_TEXT,
  id.Component.CHAT_V3_OVERLAY__CHAT_LEFT_NAME_TEXT,
}
local REPLIES = { id.Component.CHAT_V2_RIGHT__CHAT_TEXT, id.Component.CHAT_V3__CHAT_TEXT, id.Component.CHAT_V3_OVERLAY__CHAT_TEXT }

-- The deduction notes' dropdowns, in the order they appear. option is the answer's position in its dropdown
-- (0 is "???"), and the dropdown's var holds 1 << the position picked.
local DEDUCTIONS = {
  {
    text = "Fern's first dropdown to ...in the woods...",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_FERN_LOCATION",
    option = 1,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__FERN_LOCATION_DROPDOWN,
  },
  {
    text = "Fern's second dropdown to ...gathering mushrooms.",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_FERN_ACTIVITY",
    option = 1,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__FERN_ACTIVITY_DROPDOWN,
  },
  {
    text = "Ash's first dropdown to ...by the river...",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_ASH_LOCATION",
    option = 2,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__ASH_LOCATION_DROPDOWN,
  },
  {
    text = "Ash's second dropdown to ...sending the message.",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_ASH_ACTIVITY",
    option = 2,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__ASH_ACTIVITY_DROPDOWN,
  },
  {
    text = "Heather's first dropdown to ...in someone's house...",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_HEATHER_LOCATION",
    option = 5,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__HEATHER_LOCATION_DROPDOWN,
  },
  {
    text = "Heather's second dropdown to ...arguing with Sorrel.",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_HEATHER_ACTIVITY",
    option = 5,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__HEATHER_ACTIVITY_DROPDOWN,
  },
  {
    text = "Rowan's first dropdown to ...in the vegetable patch...",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_ROWAN_LOCATION",
    option = 3,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__ROWAN_LOCATION_DROPDOWN,
  },
  {
    text = "Rowan's second dropdown to ...tending the pumpkins.",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_ROWAN_ACTIVITY",
    option = 3,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__ROWAN_ACTIVITY_DROPDOWN,
  },
  {
    text = "Heywood's first dropdown to ...on patrol...",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_HEYWOOD_LOCATION",
    option = 4,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__HEYWOOD_LOCATION_DROPDOWN,
  },
  {
    text = "Heywood's second dropdown to ...guarding the village.",
    var = "QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_HEYWOOD_ACTIVITY",
    option = 4,
    dropdown = id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__HEYWOOD_ACTIVITY_DROPDOWN,
  },
}

---@class QuestWendleSecrets: QuestHelper
local QuestWendleSecrets = QuestHelper:new("Secrets of Amberfell", "QUEST_WENDLE_SECRETS")

function QuestWendleSecrets:setupRequirements()
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE, 2)
  self.logs = ItemRequirement:category("Logs (one kind, core logs only)", id.Category.LOGS, 10)
  self.nails = ItemRequirement:category("Nails (one kind)", id.Category.NAIL, 20)
  self.butterflyNet = ItemRequirement:new("Butterfly net", {
    id.Obj.HUNTING_BUTTERFLY_NET,
    id.Obj.II_MAGIC_BUTTERFLY_NET,
    id.Obj.GIANT_MOTH_BUTTERFLY_NET,
  }):includeWorn(true)
  self.teasingStick = ItemRequirement:new("Teasing stick or ferret", { id.Obj.HUNTING_TEASING_STICK, id.Obj.HUNTING_FERRET })
  self.emptyVial = ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY)
  self.cookedFish = ItemRequirement:category("Cooked fish", id.Category.FISH, 5)
  self.antisanguine = ItemRequirement:new("Antisanguine (3) or (4)", { id.Obj._3DOSEANTISANGUINE, id.Obj._4DOSEANTISANGUINE })
    :setHighlightInInventory(true)
  self.combatGear =
    Requirement:new("Combat gear"):setGearPreference("combat"):setTooltip("A havensilver weapon is recommended against the vampyres.")
  self.food = Requirement:new("Food"):setGearPreference("food")

  self.fairyRing = Requirement:new("Dramen or lunar staff for the fairy rings (BKS, DLP), unless A Fairy Tale III is complete")
  self.freeSlots = FreeInvSlotReq:new(6)

  self.itemReqs = {
    self.rope,
    self.logs,
    self.nails,
    self.butterflyNet,
    self.teasingStick,
    self.emptyVial,
    self.cookedFish,
    self.antisanguine,
    self.combatGear,
    self.food,
  }
  self.itemRecs = { self.fairyRing }

  self.skillReqs = {
    SkillRequirement:new(SkillType.CONSTRUCTION, 30, false),
    SkillRequirement:new(SkillType.HERBLORE, 35, false),
    SkillRequirement:new(SkillType.HUNTER, 32, false),
    SkillRequirement:new(SkillType.SLAYER, 28, false),
  }

  self.deductionNotes = ItemRequirement:new("Deduction notes", deductionNotes):setHighlightInInventory(true)
  self.askedRowanPumpkins = VarRequirement:new("QUEST_WENDLE_SECRETS_ROWAN_LOCATION_GIVEN", 1)
  self.askedRowanNight = VarRequirement:new("QUEST_WENDLE_SECRETS_ROWAN_NEPHEW_CLUE_FOUND", 1)
  self.askedHeatherContact = VarRequirement:new("QUEST_WENDLE_SECRETS_HEATHER_LOCATION_GIVEN", 1)
  self.askedFernContact = VarRequirement:new("QUEST_WENDLE_SECRETS_FERN_BASKET_CLUE_FOUND", 1)
  self.askedFernNight = VarRequirement:new("QUEST_WENDLE_SECRETS_FERN_LOCATION_GIVEN", 1)
  self.askedHeywoodContact = VarRequirement:new("QUEST_WENDLE_SECRETS_SORREL_ARGUMENT_CLUE_FOUND", 1)
  self.askedHeywoodNight = VarRequirement:new("QUEST_WENDLE_SECRETS_HEYWOOD_LOCATION_GIVEN", 1)
  self.askedAshNight = VarRequirement:new("QUEST_WENDLE_SECRETS_ASH_LOCATION_GIVEN", 1)
  self.askedSorrel = VarRequirement:new("QUEST_WENDLE_SECRETS_SORREL_NUMBER_GIVEN", 1)
  self.doneRowan = Logic.AND(self.askedRowanPumpkins, self.askedRowanNight)
  self.doneFern = Logic.AND(self.askedFernContact, self.askedFernNight)
  self.doneHeywood = Logic.AND(self.askedHeywoodContact, self.askedHeywoodNight)
  self.deductionsSolved = VarRequirement:new("QUEST_WENDLE_SECRETS_PART_2_DEDUCTION_COMPLETE", 1)

  -- A villager is being talked to while they speak, or while their menu is up; each menu offers a line
  -- nobody else's does. A clue is given as they answer, so this keeps them until the conversation ends.
  -- Replies are lines the player says to them that would otherwise drop the step for a moment.
  local function talkingTo(name, line, replies)
    local checks = {
      WidgetTextRequirement:new("static", SPEAKERS, { name }, true, false),
      WidgetTextRequirement:new("interface", CHOICES, { line }, true, false),
    }
    if replies then checks[#checks + 1] = WidgetTextRequirement:new("static", REPLIES, replies, true, false) end
    return Logic.OR(checks)
  end
  self.talkingToRowan = talkingTo("Farmer Rowan", "Are these your pumpkins?")
  self.talkingToHeather = talkingTo("Heather", "I've come from Wendlewick.")
  self.talkingToFern = talkingTo("Fern", "Why is Sorrel not allowing visitors?")
  self.talkingToHeywood = talkingTo("Heywood", "What's your job around here?")
  self.talkingToAsh = talkingTo("Ash", "The blood plague?")
  self.talkingToSorrel = talkingTo("Sorrel", "I'll leave you be, then.", { "five potential messengers", "I'll leave you be, then." })

  self.inInstance = RegionRequirement:new()
  self.pastBridge = ZoneRequirement:new(self.amberfellPath)
  self.onLighthouseFloor1 = ZoneRequirement:new(self.lighthouseFloor1)

  self.offeringBowl = ItemRequirement:new("Offering bowl", offeringBowl)
  self.blessedSnare = ItemRequirement:new("Blessed rabbit snare", blessedSnare):setHighlightInInventory(true)
  self.snareFull = LocRequirement:new("Jackalope caught", fullSnare):addRange(10, jackalopeBurrowLoc)
  self.snareBroken = LocRequirement:new("Snare broken", brokenSnare):addRange(10, jackalopeBurrowLoc)
  self.sacredMeat = ItemRequirement:new("Blessed raw rabbit meat", sacredMeat)
  self.fullSpiritJar = ItemRequirement:new("Spirit jar (full)", fullSpiritJar)
  self.hasOffering = Logic.AND(self.offeringBowl, self.sacredMeat, self.fullSpiritJar)
  self.mothsNearby = NPCRequirement:new("Spirit moths nearby", spiritMoths)
  self.mothsCaught = VarCountRequirement:new("Spirit moths caught", "QUEST_WENDLE_SECRETS_PART_5_SPIRIT_COLLECTED", 5)
  self.askedMossbrain = VarRequirement:new("QUEST_WENDLE_SECRETS_PART_5_GOBLIN_TASK_PROGRESS", 1)

  self.vialOfBlood = ItemRequirement:new("Vial of blood", vialOfBlood):setHighlightInInventory(true)
  self.empoweredAntisanguine = ItemRequirement:new("Empowered antisanguine", empoweredAntisanguine)
end

function QuestWendleSecrets:setupZones()
  self.lighthouseFloor1 = Zone:new(wp(3443, 1488, 1), wp(3463, 1508, 1))
  self.amberfellPath = Zone:new(wp(3654, 1555, 0), wp(3700, 1600, 0))
end

function QuestWendleSecrets:setupSteps()
  -- Getting started
  self.startQuest = NpcStep:new(self, "Talk to the ranger guarding the ruined bridge east of Wendlewick.", ranger, rangerLoc)
    :addDialogStep("Start 'Secrets of Amberfell'.", "Accept quest")

  self.talkToAdam = NpcStep:new(self, "Take the S.O.S. note to Adam in Wendlewick.", adam, adamLoc)
    :addDialogStep("Talk about 'Secrets of Amberfell'.")

  self.bringMaterials = NpcStep:new(self, "Bring 2 ropes, 10 logs and 20 nails to Adam.", adam, adamLoc, self.rope, self.logs, self.nails)
    :addDialogStep("Talk about 'Secrets of Amberfell'.")

  self.repairBridge = NpcStep:new(self, "Repair the bridge with the ranger.", ranger, rangerLoc, self.rope, self.logs, self.nails)
    :addDialogStep("Continue 'Secrets of Amberfell'.")

  self.reportToAdam = NpcStep:new(self, "Tell Adam you fixed the bridge, then continue the dialogue when Anya arrives.", adam, adamLoc)
    :addDialogStep("Talk about 'Secrets of Amberfell'.")

  -- Deductions
  self.crossBridge = LocStep:new(self, "Cross the bridge to Amberfell.", bridge, bridgeLoc)

  self.followPath = DetailedStep:new(self, "Follow the path south-east until the cutscene with Inanna starts.", wp(3679, 1573, 0))

  self.reachAmberfell = ConditionalStep:new(self, self.crossBridge):addStep(self.pastBridge, self.followPath)

  self.talkToSorrel = NpcStep:new(self, "Talk to Sorrel by the well in Amberfell.", sorrel, sorrelLoc)

  self.talkToInanna = NpcStep:new(self, "Talk to Inanna north of the well to get the deduction notes.", inanna, inannaVillageLoc)

  local contact = "I'm looking for someone who contacted Wendlewick."
  local lastNight = "Can you tell me where everyone was last night?"

  self.askRowan = NpcStep:new(self, "Question Farmer Rowan in the pumpkin patch.", farmerRowan, farmerRowanLoc)
    :addDialogStepWithExclusion("Are these your pumpkins?", self.askedRowanPumpkins)
    :addDialogStepWithExclusion(lastNight, self.askedRowanNight)
    :addDialogStepWithExclusion("Bye.", Logic.NOT(self.talkingToRowan))

  self.askHeather = NpcStep:new(self, "Question Heather in the house to the south-west.", heather, heatherLoc)
    :addDialogStepWithExclusion(contact, self.askedHeatherContact)
    :addDialogStepWithExclusion("Bye.", Logic.NOT(self.talkingToHeather))

  self.askFern = NpcStep:new(self, "Question Fern, north-east of the well.", fern, fernLoc)
    :addDialogStepWithExclusion(contact, self.askedFernContact)
    :addDialogStepWithExclusion(lastNight, self.askedFernNight)
    :addDialogStepWithExclusion("Bye.", Logic.NOT(self.talkingToFern))

  self.askHeywood = NpcStep:new(self, "Question Heywood, patrolling with a bow.", heywood, heywoodLoc)
    :addDialogStepWithExclusion(contact, self.askedHeywoodContact)
    :addDialogStepWithExclusion(lastNight, self.askedHeywoodNight)
    :addDialogStepWithExclusion("Bye.", Logic.NOT(self.talkingToHeywood))

  self.askAsh = NpcStep:new(self, "Question Ash, by the south-east barricade.", ash, ashLoc)
    :addDialogStepWithExclusion(lastNight, self.askedAshNight)
    :addDialogStepWithExclusion("Bye.", Logic.NOT(self.talkingToAsh))

  self.askSorrel = NpcStep:new(self, "Question Sorrel by the well.", sorrel, sorrelLoc)
    :addDialogStepWithExclusion("I'm just here to help.", self.askedSorrel)
    :addDialogStepWithExclusion("I'll leave you be, then.", Logic.NOT(self.talkingToSorrel))

  self.pressCheck =
    WidgetStep:new(self, "Press Check in the deduction notes.", id.Component.QUEST_WENDLE_SECRETS_DEDUCTION_NOTES__CHECK_BUTTON_BUILD_LAYER)
      :addRequirements(self.deductionNotes)

  local solveDeductions = ConditionalStep:new(self, self.pressCheck)
  for _, d in ipairs(DEDUCTIONS) do
    solveDeductions:addStep(
      Logic.NOT(VarRequirement:new(d.var, 1 << d.option)),
      DropdownStep:new(self, "In the deduction notes, set " .. d.text, d.dropdown, d.option):addRequirements(self.deductionNotes)
    )
  end

  self.fillInDeductions = PuzzleWrapperStep:new(
    self,
    solveDeductions,
    DetailedStep:new(self, "Open the deduction notes and work out where everyone was last night.", nil, self.deductionNotes)
  )

  self.confrontAsh = NpcStep:new(self, "Tell Ash, by the south-east barricade, that you know he sent the message.", ash, ashLoc)

  -- Whoever's menu is open keeps their step, so their options light rather than the next villager's.
  self.deductions = ConditionalStep:new(self, self.fillInDeductions)
    :addStep(self.deductionsSolved, self.confrontAsh)
    :addStep(self.talkingToRowan, self.askRowan)
    :addStep(self.talkingToHeather, self.askHeather)
    :addStep(self.talkingToFern, self.askFern)
    :addStep(self.talkingToHeywood, self.askHeywood)
    :addStep(self.talkingToAsh, self.askAsh)
    :addStep(self.talkingToSorrel, self.askSorrel)
    :addStep(Logic.NOT(self.doneRowan), self.askRowan)
    :addStep(Logic.NOT(self.askedHeatherContact), self.askHeather)
    :addStep(Logic.NOT(self.doneFern), self.askFern)
    :addStep(Logic.NOT(self.doneHeywood), self.askHeywood)
    :addStep(Logic.NOT(self.askedAshNight), self.askAsh)
    :addStep(Logic.NOT(self.askedSorrel), self.askSorrel)

  -- Fighting the vampyres
  self.enterTemple =
    LocStep:new(self, "Head north to the Moonrise Temple and continue the quest at the entrance.", templeEntrance, templeEntranceLoc)
      :addDialogStep("Yes")

  self.talkToAshTemple = NpcStep:new(self, "Talk to Ash in the temple.", ashTemple, ashTempleLoc)
    :addDialogStep("I've heard enough. (Continue quest)")

  self.templeDialogue = DetailedStep:new(self, "Continue the dialogue with Inanna, Anya and Sorrel."):addDialogStep(
    "What do you want from me? (Continue quest)",
    "Say nothing. (Continue quest)",
    "I trust her. I can vouch for her.",
    "She's a vampyre, but she's here to help.",
    "I don't trust her either."
  )

  self.meetAsh = ConditionalStep:new(self, self.enterTemple):addStep(self.inInstance, self.talkToAshTemple)
  self.continueTemple = ConditionalStep:new(self, self.enterTemple):addStep(self.inInstance, self.templeDialogue)

  self.startFight = NpcStep:new(self, "Talk to Inanna at the temple when you are ready to fight.", inanna, inannaTempleLoc, self.combatGear)
    :addRecommended(self.food)
    :addDialogStep("Yes.")

  self.killVampyres = NpcStep:new(
    self,
    "Defeat the waves of vampyres and sanguine crawlers, crawlers first. If only crawlers are left, use Inanna's Howl.",
    { vampyre, sanguineCrawler[1], sanguineCrawler[2] }
  )
    :addRequirements(self.combatGear)
    :addRecommended(self.food)

  self.fight = ConditionalStep:new(self, self.startFight):addStep(self.inInstance, self.killVampyres)

  self.talkToInannaAfterFight = NpcStep:new(self, "Talk to Inanna after the fight.", inanna, inannaTempleLoc)

  self.talkToSorrelAfterFight = NpcStep:new(self, "Talk to Sorrel in Amberfell.", sorrel, sorrelLoc)

  -- Healing Inanna
  self.talkToAnya =
    NpcStep:new(self, "Talk to Anya at her camp south-east of the Shrine of Inanna. Fairy ring BKS lands nearby.", anya, anyaCampLoc)
      :addDialogStep("Continue 'Secrets of Amberfell'.")

  self.talkToJoanna = NpcStep:new(self, "Talk to Shrine Tender Joanna by the Shrine of Inanna.", joanna, joannaLoc)
    :addDialogStep("Talk about 'Secrets of Amberfell'.")

  self.askMossbrain = NpcStep:new(self, "Ask Mossbrain at the goblin camp about the offering bowl.", mossbrain, mossbrainLoc)
    :addDialogStep("Talk about 'Secrets of Amberfell'.")

  self.giveFish = NpcStep:new(
    self,
    "Give Mossbrain 5 cooked fish for the offering bowl. He takes the first 5 fish in your backpack.",
    mossbrain,
    mossbrainLoc,
    self.cookedFish
  ):addDialogStep("Talk about 'Secrets of Amberfell'.")

  self.getOfferingBowl = ConditionalStep:new(self, self.askMossbrain):addStep(self.askedMossbrain, self.giveFish)

  self.searchHollowTree = LocStep:new(self, "Search a hollow tree in Highweald Forest to attract spirit moths.", hollowTree, hollowTreeLoc)

  self.catchMoths = NpcStep:new(
    self,
    "Catch 5 spirit moths of any colour with your butterfly net.",
    spiritMoths,
    hollowTreeLoc,
    self.butterflyNet,
    self.mothsCaught
  ):addSubSteps(self.searchHollowTree)

  self.fillSpiritJar = ConditionalStep:new(self, self.searchHollowTree):addStep(self.mothsNearby, self.catchMoths)

  self.fixSnare = LocStep:new(self, "The snare broke. Dismantle it to get it back.", brokenSnare, jackalopeBurrowLoc)
  self.laySnare = DetailedStep:new(self, "Lay the blessed rabbit snare by the jackalope burrow.", jackalopeBurrowLoc, self.blessedSnare)
    :addSubSteps(self.fixSnare)
  self.flushBurrow = LocStep:new(
    self,
    "Flush the jackalope burrow until a jackalope is caught in the snare.",
    jackalopeBurrow,
    jackalopeBurrowLoc,
    self.teasingStick
  )
  self.checkSnare = LocStep:new(self, "Check the snare.", fullSnare, jackalopeBurrowLoc)

  -- Once laid, the snare is off the inventory until it's checked or dismantled.
  self.catchJackalope = ConditionalStep:new(self, self.flushBurrow)
    :addStep(self.blessedSnare, self.laySnare)
    :addStep(self.snareFull, self.checkSnare)
    :addStep(self.snareBroken, self.fixSnare)

  self.returnToJoanna =
    NpcStep
      :new(self, "Bring the offering to Shrine Tender Joanna.", joanna, joannaLoc, self.offeringBowl, self.sacredMeat, self.fullSpiritJar)
      :addDialogStep("Talk about 'Secrets of Amberfell'.")

  self.gatherOffering = ConditionalStep:new(self, self.getOfferingBowl)
    :addStep(self.hasOffering, self.returnToJoanna)
    :addStep(Logic.AND(self.offeringBowl, self.fullSpiritJar), self.catchJackalope)
    :addStep(self.offeringBowl, self.fillSpiritJar)

  self.enterDen = LocStep:new(self, "Pray at the Altar of Inanna to enter Inanna's Den.", altar, altarLoc):addDialogStep("Yes")

  self.talkToInannaDen = NpcStep:new(self, "Talk to Inanna.", inanna, inannaDenLoc)
    :addDialogStep("Move on. (Continue quest)", "Let's do it.")

  self.giveVial = NpcStep:new(self, "Give Anya an empty vial.", anya, anyaDenLoc, self.emptyVial)

  self.getBlood = NpcStep:new(self, "Talk to Anya to get the vial of blood.", anya, anyaDenLoc)

  self.inannaInDen = ConditionalStep:new(self, self.enterDen):addStep(self.inInstance, self.talkToInannaDen)
  self.vialInDen = ConditionalStep:new(self, self.enterDen):addStep(self.inInstance, self.giveVial)
  self.bloodInDen = ConditionalStep:new(self, self.enterDen):addStep(self.inInstance, self.getBlood)

  self.climbLighthouse = LocStep:new(self, "Climb up the stairs of the Wendlewick lighthouse.", lighthouseStairs, lighthouseStairsLoc)

  self.talkToEsther = NpcStep:new(self, "Talk to Esther at the top of the Wendlewick lighthouse.", esther, estherLoc, self.vialOfBlood)
    :addDialogStep(
      "Talk about 'Secrets of Amberfell'.",
      "Inanna gave it to me.",
      "Anya helped.",
      "I'll get going on that, then. (Continue quest)"
    )
    :addSubSteps(self.climbLighthouse)

  self.leaveDenForEsther = LocStep:new(self, "Leave Inanna's Den through the exit.", denExit, nil)
  self.talkToEsther:addSubSteps(self.leaveDenForEsther)

  self.esther = ConditionalStep:new(self, self.climbLighthouse)
    :addStep(self.inInstance, self.leaveDenForEsther)
    :addStep(self.onLighthouseFloor1, self.talkToEsther)

  self.makeEmpowered = DetailedStep:new(self, "Use the vial of blood on your antisanguine.", nil, self.vialOfBlood, self.antisanguine)

  self.useOnInanna = NpcStep:new(self, "Use the empowered antisanguine on Inanna.", inanna, inannaDenLoc, self.empoweredAntisanguine)
    :addIcon(empoweredAntisanguine)

  self.cureInanna = ConditionalStep:new(self, self.enterDen):addStep(self.inInstance, self.useOnInanna)

  self.talkToCuredInanna =
    NpcStep:new(self, "Talk to Inanna, then leave the den.", inanna, inannaDenLoc)
      :addDialogStep("Thank you for being honest.", "Why are you telling me that now?", "It's Lady Anastasia, then?", "Yes.")

  self.finishWithSorrel =
    NpcStep:new(self, "Talk to Sorrel in Amberfell to finish the quest. Fairy ring DLP lands nearby.", sorrel, sorrelLoc, self.freeSlots)
      :addDialogStep(
        "You should be thanking Ash.",
        "You're welcome.",
        "Don't ever treat me like that again.",
        "Don't call her that.",
        "Say nothing."
      )
end

function QuestWendleSecrets:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.startQuest
  steps[10] = self.talkToAdam
  steps[15] = self.bringMaterials
  steps[20] = self.repairBridge
  steps[25] = self.reportToAdam
  steps[30] = self.reachAmberfell
  steps[35] = self.talkToSorrel
  steps[36] = self.talkToInanna
  steps[37] = self.talkToInanna
  steps[40] = self.deductions
  steps[45] = self.enterTemple
  steps[50] = self.meetAsh
  steps[52] = self.continueTemple
  steps[55] = self.continueTemple
  steps[57] = self.continueTemple
  steps[60] = self.continueTemple
  steps[62] = self.continueTemple
  steps[64] = self.continueTemple
  steps[66] = self.continueTemple
  steps[68] = self.continueTemple
  steps[70] = self.startFight
  steps[75] = self.fight
  steps[80] = self.fight
  steps[85] = self.fight
  steps[90] = self.fight
  steps[95] = self.talkToInannaAfterFight
  steps[100] = self.talkToSorrelAfterFight
  steps[105] = self.talkToAnya
  steps[110] = self.talkToJoanna
  steps[115] = self.gatherOffering
  steps[120] = self.inannaInDen
  steps[125] = self.vialInDen
  steps[130] = self.bloodInDen
  steps[132] = self.bloodInDen
  steps[135] = self.bloodInDen
  steps[140] = self.esther
  steps[143] = self.makeEmpowered
  steps[145] = self.cureInanna
  steps[150] = self.talkToCuredInanna
  steps[152] = self.talkToCuredInanna
  steps[155] = self.finishWithSorrel
  steps[160] = self.finishWithSorrel
  steps[165] = self.finishWithSorrel

  return steps
end

function QuestWendleSecrets:getCombatRequirements()
  return {
    Combat:new("Vampyres", vampyre, 42),
    Combat:new("Sanguine crawlers", sanguineCrawler, 35),
  }
end

function QuestWendleSecrets:getRequiredItems() return self.itemReqs end

function QuestWendleSecrets:getRecommendedItems() return self.itemRecs end

function QuestWendleSecrets:getSkillRequirements() return self.skillReqs end

function QuestWendleSecrets:getSections()
  return {
    Section:new("Getting started", {
      self.startQuest,
      self.talkToAdam,
      self.bringMaterials,
      self.repairBridge,
      self.reportToAdam,
    }, { self.rope, self.logs, self.nails }),
    Section:new("Deductions", {
      self.crossBridge,
      self.followPath,
      self.talkToSorrel,
      self.talkToInanna,
      self.askRowan,
      self.askHeather,
      self.askFern,
      self.askHeywood,
      self.askAsh,
      self.askSorrel,
      self.fillInDeductions,
      self.confrontAsh,
    }),
    Section:new("Fighting the vampyres", {
      self.enterTemple,
      self.talkToAshTemple,
      self.templeDialogue,
      self.startFight,
      self.killVampyres,
      self.talkToInannaAfterFight,
      self.talkToSorrelAfterFight,
    }, { self.combatGear }, { self.food }),
    Section:new("Healing Inanna", {
      self.talkToAnya,
      self.talkToJoanna,
      self.askMossbrain,
      self.giveFish,
      self.catchMoths,
      self.laySnare,
      self.flushBurrow,
      self.checkSnare,
      self.returnToJoanna,
      self.enterDen,
      self.talkToInannaDen,
      self.giveVial,
      self.getBlood,
      self.talkToEsther,
      self.makeEmpowered,
      self.useOnInanna,
      self.talkToCuredInanna,
      self.finishWithSorrel,
    }, { self.butterflyNet, self.teasingStick, self.emptyVial, self.cookedFish, self.antisanguine }),
  }
end

function QuestWendleSecrets:getRewards()
  return {
    Reward:questPoints(3),
    Reward:experience(SkillType.CONSTRUCTION, 2500, true),
    Reward:experience(SkillType.HERBLORE, 2500, true),
    Reward:experience(SkillType.HUNTER, 2500, true),
    Reward:experience(SkillType.SUMMONING, 2500, true),
    Reward:new(
      "Combat XP lamp (requires level 30 in the chosen skill; grants 2,500 experience in one of: Attack, Strength, Defence, Constitution, Ranged, Magic, Prayer or Necromancy)"
    ),
    Reward:new("Inanna's gift"),
    Reward:new("Access to Amberfell, the Moonrise Temple, and the Moonrise Dig Site"),
  }
end

return QuestWendleSecrets
