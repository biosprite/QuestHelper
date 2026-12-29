-- To reset:
-- !setvar MISC_QUEST 0
-- !setvar MISC_VARBIT_1 0
-- !setvar MISC_VARBIT_2 0
-- !setvar MISC_VARBIT_3 0
-- !setvar MISC_VARBIT_4 0
-- !setvar GLOMEM_BASEVAR 0

local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local EmoteStep = require("src/steps/emote")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local VARGAS = wp(2503, 3860, 1)
local GHRIM = wp(2499, 3857, 1)
local BRAND = wp(2502, 3852, 1)
local ASTRID = wp(2502, 3867, 1)
local NORTH_STAIRS_BOTTOM = wp(2505, 3871, 0)
local NORTH_STAIRS_TOP = wp(2505, 3871, 1)
local SOUTH_STAIRS_BOTTOM = wp(2505, 3848, 0)
local ETCETERIA_STAIRS_BOTTOM = wp(2613, 3867, 0)
local ETCETERIA_STAIRS_TOP = wp(2614, 3867, 1)
local SIGRID = wp(2613, 3875, 1)
local SAILOR = wp(2629, 3693, 0)
local FLOWER_GIRL = wp(2511, 3865, 0)
local DERRIK = wp(2550, 3895, 0)
local LOG_TREE_COORD = wp(2530, 3864, 0)
local MAPLE_TREES_COORD = wp(2533, 3857, 0)
local COAL_MINE_COORD = wp(2531, 3890, 0)
local FISHING_DOCKS_COORD = wp(2574, 3855, 0)
local RAKING_COORD = wp(2526, 3854, 0)

-- MISC_APPROVAL runs up to 127 and shows as a percentage rounded down, so 96 is the first value at 75%
local MAX_APPROVAL = 127
local REQUIRED_APPROVAL = 96
local NORMAL_TREE = id.Loc.FFH_EVERGREEN_TREE_TRUNK
local MAPLE_TREE = id.Loc.MAPLETREE_MISC
local COAL_ROCKS = {
  id.Loc.MINING_ROCK_MISCELLANIA_COAL_LARGE_MIDGREY,
  id.Loc.MINING_ROCK_MISCELLANIA_COAL_SMALL_MIDGREY_01,
  id.Loc.MINING_ROCK_MISCELLANIA_COAL_SMALL_MIDGREY_02,
}
local FISHING_SPOT = id.NPC.MISCELLANIA_RAREFISH_HARPOON
local RAKE_PATCHES = {
  id.Loc.MISC_FLAX_HEAVYWEEDS,
  id.Loc.MISC_FLAX_MEDWEEDS,
  id.Loc.MISC_FLAX_LIGHTWEEDS,
  id.Loc.MISC_HERB_HEAVYWEEDS,
  id.Loc.MISC_HERB_MEDWEEDS,
  id.Loc.MISC_HERB_LIGHTWEEDS,
}

local MISCELLANIA_STAIRS_UP = id.Loc.SPIRALSTAIRS_WOODEN
local MISCELLANIA_STAIRS_DOWN = { id.Loc.SPIRALSTAIRSMIDDLE_WOODEN, id.Loc.SPIRALSTAIRSTOP_WOODEN }
local MISCELLANIA_TOP_STAIRS_DOWN = { id.Loc.SPIRALSTAIRSMIDDLE_WOODEN, id.Loc.SPIRALSTAIRSMIDDLE, id.Loc.SPIRALSTAIRSTOP_WOODEN }

local VARGAS_ID = id.NPC.MISC_KING_VARGAS
local GHRIM_ID = id.NPC.MISC_ADVISOR_GHRIM
local BRAND_ID = id.NPC.MISC_PRINCE_BRAND
local ASTRID_ID = id.NPC.MISC_PRINCESS_ASTRID
local SIGRID_ID = id.NPC.MISC_QUEEN_SIGRID

local GOLD_RING = id.Obj.GOLD_RING
local FLOWERS = id.Obj.FLOWERS_WATERFALL_QUEST_MIXED
local FLOWER_IDS = {
  id.Obj.FLOWERS_WATERFALL_QUEST,
  id.Obj.FLOWERS_WATERFALL_QUEST_RED,
  id.Obj.FLOWERS_WATERFALL_QUEST_BLUE,
  id.Obj.FLOWERS_WATERFALL_QUEST_YELLOW,
  id.Obj.FLOWERS_WATERFALL_QUEST_PURPLE,
  id.Obj.FLOWERS_WATERFALL_QUEST_ORANGE,
  FLOWERS,
  id.Obj.FLOWERS_WATERFALL_QUEST_WHITE,
  id.Obj.FLOWERS_WATERFALL_QUEST_BLACK,
}
local METAL_RING_IDS = {
  GOLD_RING,
  id.Obj.SAPPHIRE_RING,
  id.Obj.EMERALD_RING,
  id.Obj.RUBY_RING,
  id.Obj.DIAMOND_RING,
  id.Obj.DRAGONSTONE_RING,
  id.Obj.RING_OF_LIFE,
}

local ASTRID_FIRST_TALK = { "Hahahaha!", "He's been very helpful.", "Archery is a noble art!" }
local BRAND_FIRST_TALK = { "Be still, my heart.", "You will be the greatest bard!", "They don't understand your poetry as I do." }
local COURTSHIP_ORDER = { "firstTalk", "flowers", "emote", "secondTalk", "gift", "thirdTalk", "kiss", "ring" }

---@param stage integer
---@return Requirement[]
local function talksOf(stage)
  local talks = {}
  for talk = 1, 3 do
    talks[talk] = VarRequirement:new(formatStr("MISC_S{}_D{}", stage, talk), 1, "==")
  end
  return talks
end

---@param approval integer
---@return integer
local function approvalPercent(approval) return approval * 100 // MAX_APPROVAL end

---@param steps table<string, Step>
---@return Step[]
local function courtshipRows(steps)
  local rows = {}
  for i, key in ipairs(COURTSHIP_ORDER) do
    rows[i] = steps[key]
  end
  return rows
end

---@class ThroneOfMiscellania: QuestHelper
local ThroneOfMiscellania = QuestHelper:new("Throne of Miscellania", "THRONE_OF_MISCELLANIA")

function ThroneOfMiscellania:setupZones()
  self.islands = Zone:new(wp(2491, 3835, 0), wp(2627, 3904, 0))
  self.miscellaniaCastleUpper = Zone:new(wp(2497, 3843, 1), wp(2524, 3877, 1))
  self.miscellaniaCastleTop = { Zone:new(wp(2497, 3843, 2), wp(2524, 3877, 2)), Zone:new(wp(2497, 3843, 3), wp(2524, 3877, 3)) }
  self.castleGrounds = Zone:new(wp(2498, 3843, 0), wp(2525, 3880, 0))
  self.coalMine = Zone:new(wp(2523, 3884, 0), wp(2534, 3898, 0))
  self.fishingDocks = Zone:new(wp(2564, 3844, 0), wp(2584, 3865, 0))
  self.rakingPatches = Zone:new(wp(2524, 3846, 0), wp(2529, 3856, 0))
  self.flowerGirlArea = Zone:new(wp(2508, 3864, 0), wp(2521, 3875, 0))
  self.etceteriaCastleUpper = Zone:new(wp(2597, 3862, 1), wp(2619, 3888, 1))
end

function ThroneOfMiscellania:setupRequirements()
  self.ironBar = ItemRequirement:new("Iron bar", id.Obj.IRON_BAR)
  -- Using explicit ids here since a category can not be highlighted.
  self.logs = ItemRequirement:new("Logs (any)", {
    id.Obj.LOGS,
    id.Obj.OAK_LOGS,
    id.Obj.WILLOW_LOGS,
    id.Obj.MAPLE_LOGS,
    id.Obj.YEW_LOGS,
    id.Obj.MAGIC_LOGS,
    id.Obj.TEAK_LOGS,
    id.Obj.MAHOGANY_LOGS,
    id.Obj.ACHEY_TREE_LOGS,
    id.Obj.EUCALYPTUS_LOGS,
    id.Obj.ELDER_LOGS,
  })
    :setHighlightInInventory(true)
    :setObtainableDuringQuest()
  self.flowers = ItemRequirement:new("Flowers (15 coins from the Flower Girl)", FLOWER_IDS):setHighlightInInventory(true)
  self.ring = ItemRequirement:new("Tradeable metal ring, such as a gold ring", METAL_RING_IDS):setHighlightInInventory(true)
  self.bow = ItemRequirement:new("Any bow, if marrying Princess Astrid", {
    id.Obj.SHORTBOW,
    id.Obj.LONGBOW,
    id.Obj.OAK_SHORTBOW,
    id.Obj.OAK_LONGBOW,
    id.Obj.WILLOW_SHORTBOW,
    id.Obj.WILLOW_LONGBOW,
    id.Obj.MAPLE_SHORTBOW,
    id.Obj.MAPLE_LONGBOW,
    id.Obj.YEW_SHORTBOW,
    id.Obj.YEW_LONGBOW,
    id.Obj.MAGIC_SHORTBOW,
    id.Obj.MAGIC_LONGBOW,
  }):setHighlightInInventory(true)
  self.cake = ItemRequirement:new("Cake, if marrying Prince Brand", { id.Obj.CAKE, id.Obj.CHOCOLATE_CAKE }):setHighlightInInventory(true)

  self.runRestore = Requirement:new("Weight-reducing clothing, or mint cakes to restore run energy")
  self.teleports = Requirement:new("Miscellania teleports")

  self.itemReqs = { self.ironBar, self.logs, self.flowers, self.ring, self.bow, self.cake }
  self.itemRecs = { self.runRestore, self.teleports }

  self.awfulAnthem = ItemRequirement:new("Awful anthem", id.Obj.MISC_AWFUL_ANTHEM)
  self.goodAnthem = ItemRequirement:new("Good anthem", id.Obj.MISC_GOOD_ANTHEM)
  self.treaty = ItemRequirement:new("Treaty", id.Obj.MISC_TREATY)
  self.giantNib = ItemRequirement:new("Giant nib", id.Obj.MISC_GIANT_NIB):setHighlightInInventory(true)
  self.giantPen = ItemRequirement:new("Giant pen", id.Obj.MISC_GIANT_PEN)

  self.onIslands = ZoneRequirement:new(self.islands)
  self.inMiscellaniaCastleUpper = ZoneRequirement:new(self.miscellaniaCastleUpper)
  self.inMiscellaniaCastleTop = ZoneRequirement:new(self.miscellaniaCastleTop)
  self.inEtceteriaCastleUpper = ZoneRequirement:new(self.etceteriaCastleUpper)
  self.inCastleGrounds = ZoneRequirement:new(self.castleGrounds)
  self.atCoalMine = ZoneRequirement:new(self.coalMine)
  self.atFishingDocks = ZoneRequirement:new(self.fishingDocks)
  self.atRakingPatches = ZoneRequirement:new(self.rakingPatches)
  self.nearFlowerGirl = ZoneRequirement:new(self.flowerGirlArea)

  self.grantedAudience = VarRequirement:new("MISC_GRANTEDAUDIENCE", 1, "==")
  self.lostTreaty = Logic.AND(VarRequirement:new("MISC_QUEST", 70, "=="), Logic.NOT(self.treaty))
  local atPenStage = VarRequirement:new("MISC_QUEST", 80, "==")
  self.passingFlowerGirl =
    Logic.AND(atPenStage, Logic.NOT(self.giantNib), Logic.NOT(self.giantPen), self.inCastleGrounds, Logic.NOT(self.flowers))
  self.needsLogsForPen = Logic.AND(atPenStage, self.giantNib, Logic.NOT(self.logs))
  self.partnerNotChosen = VarRequirement:new("MISC_PRINCE_OR_PRINCESS", 0, "==")
  self.courtingBrand = VarRequirement:new("MISC_PRINCE_OR_PRINCESS", 1, "==")
  self.astridInReach = Logic.NOT(self.courtingBrand)
  self.brandInReach = Logic.OR(self.partnerNotChosen, self.courtingBrand)
  self.bow:hideConditioned(Logic.NOT(self.astridInReach))
  self.cake:hideConditioned(Logic.NOT(self.brandInReach))
  self.stage1Talks = talksOf(1)
  self.talkedStage1 = Logic.AND(self.stage1Talks)
  self.givenFlowers = VarRequirement:new("MISC_S1_GIVE", 1, "==")
  self.doneEmote = VarRequirement:new("MISC_S1_EMOTE", 1, "==")
  self.stage2Talks = talksOf(2)
  self.talkedStage2 = Logic.AND(self.stage2Talks)
  self.pastFirstStage = Logic.OR(Logic.AND(self.doneEmote, self.givenFlowers), table.unpack(self.stage2Talks))
  self.needsFlowers = Logic.AND(
    VarRequirement:new("MISC_QUEST", 90, "=="),
    Logic.NOT(Logic.OR(self.givenFlowers, self.pastFirstStage)),
    Logic.NOT(self.flowers)
  )
  self.givenGift = VarRequirement:new("MISC_S2_GIVE", 1, "==")
  self.stage3Talks = talksOf(3)
  self.talkedStage3 = Logic.AND(self.stage3Talks)
  self.pastSecondStage = Logic.OR(self.givenGift, table.unpack(self.stage3Talks))
  self.blownKiss = VarRequirement:new("MISC_S3_EMOTE", 1, "==")
  -- There is no var for giving the ring itself, it takes affection from 34 to 40
  self.givenRing = VarRequirement:new("MISC_AFFECTION", 40, ">=")
  self.married = VarRequirement:new("MISC_TOLDKING", 1, "==")
  self.enoughSupport = VarCountRequirement:new("Approval", "MISC_APPROVAL", REQUIRED_APPROVAL)
  function self.enoughSupport:getQuantityText() return formatStr("[{}%/{}%]", approvalPercent(self:count()), approvalPercent(self.needed)) end
end

---@return Requirement[]
function ThroneOfMiscellania:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function ThroneOfMiscellania:getRecommendedItems() return self.itemRecs end

---The partner rows hide on these, whatever stage of the quest is active.
---@return Requirement[]
function ThroneOfMiscellania:getWatchedRequirements() return { self.partnerNotChosen, self.courtingBrand } end

---The conversations of a courtship stage come in a random order, so they are counted rather than
---given a step each. The count only shows on the active step, the vars are shared by both partners.
---@param text string
---@param npcId integer
---@param coord StepCoord?
---@param talks Requirement[]
---@return NpcStep
function ThroneOfMiscellania:talkStep(text, npcId, coord, talks)
  local step = NpcStep:new(self, text, npcId, coord)

  local function progressText()
    if self:getCurrentLeaf() ~= step then return text end
    local done = 0
    for _, talk in ipairs(talks) do
      if talk:check() then done = done + 1 end
    end
    return formatStr("{} ({}/{})", text, done, #talks)
  end

  function step:getActiveText() return progressText() end
  function step:getText() return { progressText() } end

  return step
end

---@param text string
---@param ... Requirement
---@return NpcStep
function ThroneOfMiscellania:flowerGirlStep(text, ...)
  return NpcStep:new(self, text, id.NPC.MISC_FLOWERGIRL, FLOWER_GIRL, ...):addDialogStep("Yes, please.")
end

---The maple trees are marked by default: The Fremennik Trials requires 40 Woodcutting, so every player
---can chop them. The other activities are named in the text, walking to one switches the step to it.
---@return ConditionalStep
function ThroneOfMiscellania:buildSupportActivities()
  self.getSupport = LocStep
    :new(
      self,
      "Reach 75% approval by chopping the marked maple trees. Raking weeds east of the castle, mining coal on the north shore (30 Mining), fishing at the southern docks (35 Fishing) or buying mixed flowers from the Flower Girl outside the castle also work.",
      MAPLE_TREE,
      MAPLE_TREES_COORD,
      self.enoughSupport
    )
    :allowMultipleHighlights(true)

  local mine = LocStep:new(
    self,
    "Reach 75% approval by mining the marked coal rocks (requires 30 Mining).",
    COAL_ROCKS,
    COAL_MINE_COORD,
    self.enoughSupport
  ):allowMultipleHighlights(true)
  local rake = LocStep:new(
    self,
    "Reach 75% approval by raking the marked flax or herbs (requires 10 Farming).",
    RAKE_PATCHES,
    RAKING_COORD,
    self.enoughSupport
  ):allowMultipleHighlights(true)
  local fish = NpcStep:exact(
    self,
    "Reach 75% approval by fishing at the marked fishing spot (requires 35 Fishing).",
    FISHING_SPOT,
    FISHING_DOCKS_COORD,
    self.enoughSupport
  ):setAllowMultipleHighlights(false)
  local buy = self:flowerGirlStep("Reach 75% approval by buying mixed flowers from the Flower Girl.", self.enoughSupport)
  self.getSupport:addSubSteps(mine, rake, fish, buy)

  return ConditionalStep:new(self, self.getSupport)
    :addStep(self.atCoalMine, mine)
    :addStep(self.atFishingDocks, fish)
    :addStep(self.atRakingPatches, rake)
    :addStep(self.nearFlowerGirl, buy)
end

---@return Step
function ThroneOfMiscellania:travelStep()
  return NpcStep:new(
    self,
    "Travel to Miscellania: take the longboat from the sailor in Rellekka, use fairy ring CIP or read a Miscellania teleport scroll.",
    id.NPC.VIKING_SAILOR,
    SAILOR
  )
end

---@return Step
function ThroneOfMiscellania:goDownEtceteriaStep()
  return LocStep:new(self, "Go down the stairs in Etceteria castle.", id.Loc.SPIRALSTAIRSTOP, ETCETERIA_STAIRS_TOP)
end

---@return Step
function ThroneOfMiscellania:goDownMiscellaniaStep()
  return LocStep:new(self, "Go down the northern stairs in Miscellania castle.", MISCELLANIA_STAIRS_DOWN, NORTH_STAIRS_TOP)
    :addCoords({ NORTH_STAIRS_TOP })
    :addDialogStep("Climb down the stairs.")
end

---On the floors above the normal route, any staircase leads down.
---@return Step
function ThroneOfMiscellania:goDownMiscellaniaTopStep()
  return LocStep:new(self, "Go down the stairs in Miscellania castle.", MISCELLANIA_TOP_STAIRS_DOWN):addDialogStep("Climb down the stairs.")
end

---Picks the step for wherever the player is. The destination is one of the three given steps.
---@param owner Step The step shown in the sidebar for the route
---@param miscUpper Step
---@param etcUpper Step
---@param islands Step
---@return ConditionalStep
function ThroneOfMiscellania:route(owner, miscUpper, etcUpper, islands)
  local travel = self:travelStep()
  local goDownTop = self:goDownMiscellaniaTopStep()
  for _, step in ipairs({ travel, goDownTop, miscUpper, etcUpper, islands }) do
    if step ~= owner then owner:addSubSteps(step) end
  end

  return ConditionalStep:new(self, travel)
    :addStep(self.inMiscellaniaCastleUpper, miscUpper)
    :addStep(self.inMiscellaniaCastleTop, goDownTop)
    :addStep(self.inEtceteriaCastleUpper, etcUpper)
    :addStep(self.onIslands, islands)
end

---@param name string
---@param coord CoordGrid
---@return Step
function ThroneOfMiscellania:goUpMiscellaniaStep(name, coord)
  return LocStep:new(self, formatStr("Go up the {} stairs in Miscellania castle.", name), MISCELLANIA_STAIRS_UP, coord):addCoords({ coord })
end

---Routes the player to a step on the upper floor of Miscellania castle, using the north staircase
---since the doors on the way there are usually open.
---@param step Step
---@return ConditionalStep
function ThroneOfMiscellania:viaMiscellaniaCastle(step)
  return self:route(step, step, self:goDownEtceteriaStep(), self:goUpMiscellaniaStep("northern", NORTH_STAIRS_BOTTOM))
end

---Routes the player to Prince Brand's room, which is next to the south staircase.
---@param step Step
---@return ConditionalStep
function ThroneOfMiscellania:viaBrandRoom(step)
  return self:route(step, step, self:goDownEtceteriaStep(), self:goUpMiscellaniaStep("southern", SOUTH_STAIRS_BOTTOM))
end

---Routes the player to a step on the upper floor of Etceteria castle.
---@param step Step
---@return ConditionalStep
function ThroneOfMiscellania:viaEtceteriaCastle(step)
  local goUp = LocStep
    :new(self, "Go up the stairs in Etceteria castle, on the eastern island.", id.Loc.SPIRALSTAIRS, ETCETERIA_STAIRS_BOTTOM)
    :addCoords({ ETCETERIA_STAIRS_BOTTOM })
  return self:route(step, self:goDownMiscellaniaStep(), step, goUp)
end

---Routes the player to a step outside, somewhere on the islands.
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function ThroneOfMiscellania:viaIslands(step, owner)
  return self:route(owner or step, self:goDownMiscellaniaStep(), self:goDownEtceteriaStep(), step)
end

---The steps of a courtship that only differ in who they are aimed at.
---@param name string
---@param npcId integer
---@param coord CoordGrid
---@param emote string
---@param gift { text: string, req: Requirement, icon: integer }
---@return table<string, Step>
function ThroneOfMiscellania:partnerSteps(name, npcId, coord, emote, gift)
  local function useOn(text, req, icon)
    return NpcStep:new(self, formatStr("Use {} on {}.", text, name), npcId, coord, req):addIcon(icon):addDialogStep("Yes")
  end

  return {
    flowers = useOn("the flowers", self.flowers, FLOWERS),
    emote = EmoteStep:new(self, formatStr("Perform the {} emote in {}'s room.", emote, name), emote, coord),
    gift = useOn(gift.text, gift.req, gift.icon),
    kiss = EmoteStep:new(self, formatStr("Perform the Blow Kiss emote at {}.", name), "Blow Kiss", coord),
    ring = useOn("the ring", self.ring, GOLD_RING),
  }
end

---Astrid and Brand are courted in the same order, the steps only differ in what they ask for.
---@param steps table<string, Step>
---@param via fun(self: ThroneOfMiscellania, step: Step): ConditionalStep The route to the partner's room
---@return ConditionalStep
function ThroneOfMiscellania:courtship(steps, via)
  local function inRoom(step) return via(self, step) end

  return ConditionalStep:new(self, inRoom(steps.firstTalk))
    :addStep(Logic.AND(self.talkedStage3, self.givenRing), self.vargasMarriedRoute)
    :addStep(Logic.AND(self.talkedStage3, self.blownKiss), inRoom(steps.ring))
    :addStep(self.talkedStage3, inRoom(steps.kiss))
    :addStep(self.pastSecondStage, inRoom(steps.thirdTalk))
    :addStep(self.talkedStage2, inRoom(steps.gift))
    :addStep(self.pastFirstStage, inRoom(steps.secondTalk))
    :addStep(Logic.AND(self.talkedStage1, self.givenFlowers), inRoom(steps.emote))
    :addStep(self.talkedStage1, inRoom(steps.flowers))
end

function ThroneOfMiscellania:setupSteps()
  -- Starting out
  self.travelToMiscellania = self:travelStep()
  self.openThroneRoom =
    NpcStep:new(self, "Talk to the guard at the throne room door upstairs in Miscellania castle.", id.NPC.MISC_ULBY_DOORGUARD, VARGAS)
      :addDialogStep("I am a member of the Heroes' Guild")
  self.talkToVargas = NpcStep:new(self, "Talk to King Vargas in Miscellania castle to start the quest.", VARGAS_ID, VARGAS)
    :addDialogStep("Accept Quest", "If I may be so bold...")

  -- Being the messenger
  self.talkToSigrid = NpcStep:new(self, "Talk to Queen Sigrid in Etceteria castle.", SIGRID_ID, SIGRID)
  self.talkToVargasAgain = NpcStep:new(self, "Return to King Vargas.", VARGAS_ID, VARGAS)
  self.talkToSigridAgain = NpcStep:new(self, "Return to Queen Sigrid.", SIGRID_ID, SIGRID)
  self.getAnthem = NpcStep:new(self, "Talk to Prince Brand in the bedroom south of King Vargas's room for the anthem.", BRAND_ID, BRAND)
  self.talkToGhrim = NpcStep
    :new(self, "Talk to Advisor Ghrim to turn the awful anthem into a good anthem.", GHRIM_ID, GHRIM, self.awfulAnthem)
    :addDialogStep("How do I make peace with Etceteria?")
  self.giveAnthem = NpcStep:new(self, "Take the good anthem to Queen Sigrid.", SIGRID_ID, SIGRID, self.goodAnthem)
  self.getTreaty = NpcStep:new(self, "Talk to Queen Sigrid in Etceteria castle for the treaty.", SIGRID_ID, SIGRID)
    :setVisibleWhen(self.lostTreaty)
  self.giveTreaty = NpcStep:new(self, "Talk to King Vargas.", VARGAS_ID, VARGAS, self.treaty)
  self.buyFlowersEarly = self
    :flowerGirlStep(
      "Optional: buy flowers from the Flower Girl for 15 coins now, you'll need them later. To skip this, walk east, away from the castle."
    )
    :setVisibleWhen(self.passingFlowerGirl)
  self.getLogs = LocStep:new(self, "Chop one of the marked trees east of the castle for logs.", NORMAL_TREE, LOG_TREE_COORD)
    :allowMultipleHighlights(true)
    :setVisibleWhen(self.needsLogsForPen)
  self.talkToDerrik = NpcStep:new(
    self,
    "Talk to Derrik at the anvil in the north of the island, with an iron bar in your inventory.",
    id.NPC.MISC_SMITHY,
    DERRIK,
    self.ironBar
  ):addDialogStep("I have a slightly strange request...")
  self.makePen = DetailedStep:new(self, "Use the giant nib on your logs.", nil, self.giantNib, self.logs)
  self.givePen = NpcStep:new(self, "Talk to King Vargas with the giant pen.", VARGAS_ID, VARGAS, self.giantPen)

  -- Getting married
  self.buyFlowers =
    self:flowerGirlStep("Buy flowers from the Flower Girl for 15 coins, if you don't have any yet."):setVisibleWhen(self.needsFlowers)
  self.talkToVargasMarried = NpcStep:new(self, "Talk to King Vargas.", VARGAS_ID, VARGAS)
  self.vargasMarriedRoute = self:viaMiscellaniaCastle(self.talkToVargasMarried)

  self.choosePartner = NpcStep:new(
    self,
    "Talk to Princess Astrid in the room north of King Vargas's, or Prince Brand in the south room, to choose who to marry.",
    { ASTRID_ID, BRAND_ID },
    VARGAS
  )
    :addDialogStep("Yes", table.unpack(ASTRID_FIRST_TALK))
    :addDialogStep(table.unpack(BRAND_FIRST_TALK))

  self.astrid = self:partnerSteps("Princess Astrid", ASTRID_ID, ASTRID, "Dance", { text = "a bow", req = self.bow, icon = id.Obj.SHORTBOW })
  self.astrid.firstTalk = self
    :talkStep("Talk to Princess Astrid in the room north of King Vargas's 3 times, agreeing with her.", ASTRID_ID, ASTRID, self.stage1Talks)
    :addDialogStep("Yes", table.unpack(ASTRID_FIRST_TALK))
  self.astrid.secondTalk = self
    :talkStep("Tell Princess Astrid your name, then talk to her 3 more times, agreeing with her.", ASTRID_ID, ASTRID, self.stage2Talks)
    :addDialogStep("What happened next?", "That sounds like a good idea.", "I'm quite fond of it myself.")
  self.astrid.thirdTalk = self
    :talkStep("Talk to Princess Astrid 3 more times, agreeing with her.", ASTRID_ID, ASTRID, self.stage3Talks)
    :addDialogStep("I suppose you don't have much opportunity to.", "It's a lovely little country.", "And what a great bard he makes!")

  self.brand = self:partnerSteps("Prince Brand", BRAND_ID, BRAND, "Clap", { text = "a cake", req = self.cake, icon = id.Obj.CAKE })
  self.brand.firstTalk = self
    :talkStep("Talk to Prince Brand in the south room 3 times, impressing and agreeing with him.", BRAND_ID, BRAND, self.stage1Talks)
    :addDialogStep("Yes", table.unpack(BRAND_FIRST_TALK))
  self.brand.secondTalk = self
    :talkStep("Listen to the saga, then talk to Prince Brand 3 more times, agreeing with him.", BRAND_ID, BRAND, self.stage2Talks)
    :addDialogStep("A much nobler pursuit, to be sure.", "How inspiring!", "How poetic.")
  self.brand.thirdTalk = self
    :talkStep("Talk to Prince Brand 3 more times, agreeing with him, until he calls you 'Dear'.", BRAND_ID, BRAND, self.stage3Talks)
    :addDialogStep("I'm glad to hear it.", "I wouldn't presume to have the skill...", "That was lovely. I'm touched!")

  for _, step in ipairs(courtshipRows(self.astrid)) do
    step:setVisibleWhen(self.astridInReach)
  end
  for _, step in ipairs(courtshipRows(self.brand)) do
    step:setVisibleWhen(self.brandInReach)
  end

  -- Helping the population
  local supportActivities = self:buildSupportActivities()
  self.finishQuest = NpcStep:new(self, "Talk to King Vargas to finish the quest.", VARGAS_ID, VARGAS)

  self.sigridRoute = self:viaEtceteriaCastle(self.talkToSigrid)
  self.sigridAgainRoute = self:viaEtceteriaCastle(self.talkToSigridAgain)
  self.vargasRoute = self:viaMiscellaniaCastle(self.talkToVargasAgain)
  self.anthemRoute = self:viaBrandRoom(self.getAnthem)
  self.anthemStage = ConditionalStep:new(self, self.anthemRoute)
    :addStep(self.goodAnthem, self:viaEtceteriaCastle(self.giveAnthem))
    :addStep(self.awfulAnthem, self:viaMiscellaniaCastle(self.talkToGhrim))

  self.treatyStage = ConditionalStep:new(self, self:viaEtceteriaCastle(self.getTreaty))
    :addStep(self.treaty, self:viaMiscellaniaCastle(self.giveTreaty))

  local derrikRoute = ConditionalStep:new(self, self:viaIslands(self.talkToDerrik)):addStep(self.passingFlowerGirl, self.buyFlowersEarly)

  self.penStage = ConditionalStep:new(self, derrikRoute)
    :addStep(self.giantPen, self:viaMiscellaniaCastle(self.givePen))
    :addStep(self.needsLogsForPen, self:viaIslands(self.getLogs))
    :addStep(self.giantNib, self.makePen)

  local courting = ConditionalStep:new(self, self:courtship(self.astrid, self.viaMiscellaniaCastle))
    :addStep(self.needsFlowers, self:viaIslands(self.buyFlowers))
    :addStep(Logic.AND(self.partnerNotChosen, Logic.NOT(self.talkedStage1)), self:viaMiscellaniaCastle(self.choosePartner))
    :addStep(self.courtingBrand, self:courtship(self.brand, self.viaBrandRoom))

  self.finalStage = ConditionalStep:new(self, courting)
    :addStep(Logic.AND(self.married, self.enoughSupport), self:viaMiscellaniaCastle(self.finishQuest))
    :addStep(self.married, self:viaIslands(supportActivities, self.getSupport))

  local onMiscellania = Logic.OR(self.onIslands, self.inMiscellaniaCastleUpper, self.inMiscellaniaCastleTop, self.inEtceteriaCastleUpper)
  self.startQuest = ConditionalStep:new(self, self.travelToMiscellania)
    :addStep(Logic.AND(onMiscellania, self.grantedAudience), self:viaMiscellaniaCastle(self.talkToVargas))
    :addStep(onMiscellania, self:viaMiscellaniaCastle(self.openThroneRoom))
end

---@return table<integer, Step>
function ThroneOfMiscellania:loadSteps()
  return {
    [0] = self.startQuest,
    [10] = self.sigridRoute,
    [20] = self.vargasRoute,
    [30] = self.sigridAgainRoute,
    [40] = self.anthemRoute,
    [50] = self.anthemStage,
    [60] = self.anthemStage,
    [70] = self.treatyStage,
    [80] = self.penStage,
    [90] = self.finalStage,
  }
end

---@return Section[]
function ThroneOfMiscellania:getSections()
  return {
    Section:new("Starting out", { self.travelToMiscellania, self.openThroneRoom, self.talkToVargas }),
    Section:new("Being the messenger", {
      self.talkToSigrid,
      self.talkToVargasAgain,
      self.talkToSigridAgain,
      self.getAnthem,
      self.talkToGhrim,
      self.giveAnthem,
      self.getTreaty,
      self.giveTreaty,
      self.buyFlowersEarly,
      self.talkToDerrik,
      self.getLogs,
      self.makePen,
      self.givePen,
    }, { self.ironBar, self.logs }),
    Section:new("Choosing who to marry", { self.buyFlowers, self.choosePartner }),
    Section:new("Marrying the princess", courtshipRows(self.astrid), { self.flowers, self.bow, self.ring }),
    Section:new("Marrying the prince", courtshipRows(self.brand), { self.flowers, self.cake, self.ring }),
    Section:new("Helping the population", { self.talkToVargasMarried, self.getSupport, self.finishQuest }),
  }
end

---@return Reward[]
function ThroneOfMiscellania:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("Management of Miscellania", "UNLOCK"),
    Reward:new("Teleports to Miscellania with a Ring of Wealth, Ring of Fortune or Luck of the Dwarves", "UNLOCK"),
    Reward:new("The ability to buy the Miscellania Portrait from Sir Renitee", "UNLOCK"),
    Reward:new("10,000 coins through Managing Miscellania", "UNLOCK"),
  }
end

return ThroneOfMiscellania
