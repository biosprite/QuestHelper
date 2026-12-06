--[[To reset:
!setvar 100_OGRE_PROG 0
!setvar 100OGREVISIBLE 1
!setvar 100_OGRE_RANTZ_VISIBLE 0
!setvar 100_OGRE_JUBBLY_PUSH_TREE 0
!setvar 100_OGRE_JUBBLY_ARROW_TREE 0
!setvar 100_OGRE_JUBBLY_BOAT_VISIBLE 0
!setvar 100_OGRE_BOAT_FREE_RIDE 0
!setvar OGRE_SPIT_ROASTER 0
!setvar HUNDRED_SUBQUEST_TALLY 5

There's a bunch of overlap, so varbits
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local RfdShared = require("quests/recipe-for-disaster/rfd-shared")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local skrach = id.Loc.HUNDRED_OGRE_BASE
local skrachLoc = wp(1863, 5328, 0)

local aemad = { id.NPC.AEMAD, id.NPC.KORTAN }
local aemadLoc = wp(2614, 3295, 0)

local caveRantz = id.NPC.THCHOMP_RANTZ_MULTI
local caveRantzLoc = wp(2632, 2982, 0)
local rantz = id.NPC._100_RANTZ_MULTI_NPC
local rantzLoc = wp(2651, 2962, 0)
local caveEntrance = id.Loc.RANTZOGRECAVEENTRANCE
local caveEntranceLoc = wp(2629, 2998, 0)
local ogreChest = id.Loc.CHOMPYBIRD_CHEST_MULTI
local ogreChestLoc = wp(2637, 9398, 0)
local caveExit = { id.Loc.DI2_CAVE_EXIT1R, id.Loc.DI2_CAVE_EXIT1L }
local caveExitLoc = wp(2646, 9377, 0)
local deadTree = id.Loc.FAI_DRAYNOR_SMALL_DEAD_TREE_1
local deadTreeLoc = wp(2625, 2992, 0)
local oldTree = id.Loc._100_JUBBLY_MULTI_PUSH_TREE
local oldTreeLoc = wp(2653, 2963, 0)
local swampBubbles = id.Loc.SWAMPBUBBLES_FILL
local swampBubblesLoc = wp(2601, 2967, 0)
local swampToad = id.NPC.TOAD
local swampToadLoc = wp(2602, 2968, 0)
local swampRock = id.Loc.MINING_HUNDRED_OGRE_ROCK1
local swampRockLoc = wp(2587, 2997, 0)
local spitRoast = id.Loc.MULTI_CHOMPYBIRD_SPITROAST_ENTITY
local spitRoastLoc = wp(2629, 2992, 0)

local chompy = id.NPC.CHOMPYBIRD
local deadChompy = id.NPC.CHOMPYBIRD_DEAD
local jubbly = id.NPC._100_JUBBLY_BIRD
local deadJubbly = id.NPC._100_JUBBLY_BIRD_DEAD
local bloatedToadNpc = id.NPC.BLOATED_TOAD
local balloonToadNpcs = {
  id.NPC._100_JUBBLY_BALLOON_TOAD_BROWN,
  id.NPC._100_JUBBLY_BALLOON_TOAD_WHITE, --I never found this, but I bet it's a toad from somewhere, so I'm keeping it in.
}
local huntLoc = wp(2637, 2957, 0)

local ogreBoat = id.NPC._100_JUBBLY_MULTI_BOAT_KARAMJA
local ogreBoatLoc = wp(2753, 3081, 0)
local fires = {
  id.Loc.BONFIRE_LOGS,
  id.Loc.BONFIRE_ACHEY,
  id.Loc.BONFIRE_OAK,
  id.Loc.BONFIRE_WILLOW,
  id.Loc.BONFIRE_TEAK,
  id.Loc.BONFIRE_ARCTIC_PINE,
  id.Loc.BONFIRE_MAPLE,
  id.Loc.BONFIRE_MAHOGANY,
  id.Loc.BONFIRE_EUCALYPTUS,
  id.Loc.BONFIRE_YEW,
  id.Loc.BONFIRE_MAGIC,
  id.Loc.BONFIRE_BLISTERWOOD,
  id.Loc.BONFIRE_BLUE,
  id.Loc.BONFIRE_GREEN,
  id.Loc.BONFIRE_RED,
  id.Loc.BONFIRE_PURPLE,
  id.Loc.BONFIRE_WHITE,
  id.Loc.BONFIRE_ELDER,
  id.Loc.BONFIRE_TRH52_PROTEAN_LOGS,
  id.Loc.BONFIRE_ACADIA,
  id.Loc.BONFIRE_TRH_PROTEAN_LESSER_LOGS,
  id.Loc.BONFIRE_ETERNAL,
}
local fireLoc = wp(2768, 3092, 0)
local karamjaTree = id.Loc.DEADTREE2
local karamjaTreeLoc = wp(2778, 3007, 0)

---@class FreeingSkrachUglogwee: QuestHelper
local FreeingSkrachUglogwee = QuestHelper:new("Recipe for Disaster: Freeing Skrach Uglogwee", "RECIPE_FOR_DISASTER_OGRE")

function FreeingSkrachUglogwee:setupZones()
  self.cave = Zone:new(wp(2632, 9376, 0), wp(2660, 9401, 0))
  self.huntArea = Zone:new(wp(2633, 2953, 0), wp(2641, 2961, 0)) --Rantz turns toads away north-west of here
  self.fireTile = Zone:new(fireLoc)
end

function FreeingSkrachUglogwee:setupRequirements()
  self.ogreBow = ItemRequirement:new("Ogre bow", { id.Obj.OGRE_BOW, id.Obj.ZOGRE_BOW })
  self.ogreArrows = ItemRequirement:new("Ogre arrows", {
    id.Obj.OGRE_ARROW,
    id.Obj.ZOGRE_BRUTAL_BRONZE,
    id.Obj.ZOGRE_BRUTAL_IRON,
    id.Obj.ZOGRE_BRUTAL_STEEL,
    id.Obj.ZOGRE_BRUTAL_BLACK,
    id.Obj.ZOGRE_BRUTAL_MITHRIL,
    id.Obj.ZOGRE_BRUTAL_ADAMANT,
    id.Obj.ZOGRE_BRUTAL_RUNE,
  })
  self.bowWielded = self.ogreBow:copy():equipped()
  self.arrowsWielded = self.ogreArrows:copy():equipped()
  self.ironSpit = ItemRequirement:new("Iron spit", id.Obj.SPIT_IRON)
  self.bellows = ItemRequirement:new("Ogre bellows", {
    id.Obj.EMPTY_OGRE_BELLOWS,
    id.Obj.FILLED_OGRE_BELLOW3,
    id.Obj.FILLED_OGRE_BELLOW2,
    id.Obj.FILLED_OGRE_BELLOW1,
  })
  self.filledBellows =
    ItemRequirement:new("Filled ogre bellows", { id.Obj.FILLED_OGRE_BELLOW3, id.Obj.FILLED_OGRE_BELLOW2, id.Obj.FILLED_OGRE_BELLOW1 })
  self.wool = ItemRequirement:new("Ball of wool", id.Obj.BALL_OF_WOOL):costs(5)
  self.logs = ItemRequirement:category("Any logs you can light", id.Category.LOGS):setDisplayItemId(id.Obj.LOGS)
  self.rawChompy = ItemRequirement:new("Raw chompy", id.Obj.RAW_CHOMPY)
  self.skeweredChompy = ItemRequirement:new("Skewered chompy", id.Obj.SPIT_SKEWERED_CHOMPY)
  self.anyChompy = ItemRequirement:new("Raw chompy", { id.Obj.RAW_CHOMPY, id.Obj.SPIT_SKEWERED_CHOMPY })
  self.bloatedToad = ItemRequirement:new("Bloated toad", id.Obj.BLOATED_TOAD)
  self.rock = ItemRequirement:new("Rock", id.Obj.SWAMPROCKS1)
  self.balloonToad = ItemRequirement:new("Balloon toad", { id.Obj._100_JUBBLY_BALLOON_TOAD_BROWN, id.Obj._100_JUBBLY_BALLOON_TOAD_WHITE })
  self.rawJubbly = ItemRequirement:new("Raw jubbly", id.Obj._100_JUBBLY_MEAT_RAW)
  self.cookedJubbly = ItemRequirement:new("Cooked jubbly", id.Obj._100_JUBBLY_MEAT_COOKED)
  self.spareRocks =
    ItemRequirement:new("Rock", id.Obj.SWAMPROCKS1, 3):hideConditioned(Logic.NOT(self.rock)):setNote("Spares in case no jubbly comes")
  self.spareToads = ItemRequirement:new("Bloated toad", id.Obj.BLOATED_TOAD, 3)
    :hideConditioned(Logic.NOT(self.bloatedToad))
    :setNote("Spares in case no jubbly comes")

  self.noLiftYet = VarRequirement:new("_100_OGRE_BOAT_FREE_RIDE", 0)

  self.inCave = ZoneRequirement:new(self.cave)
  self.nearBoat = DistanceRequirement:new("Near the ogre boat", ogreBoatLoc, 30)
  self.aemadShopOpen = RfdShared.shopOpenAt("At Aemad's shop", aemadLoc)
  self.fireLit = LocRequirement:new("Fire burning", fires):addCoords(fireLoc)
  self.bloatedToadDown = NpcRequirement:new("Bloated toad down", bloatedToadNpc, self.huntArea)
  self.balloonToadDown = NpcRequirement:new("Balloon toad down", balloonToadNpcs, self.huntArea)
  self.chompyNear = NpcRequirement:new("Chompy bird", chompy)
  self.deadChompyNear = NpcRequirement:new("Dead chompy bird", deadChompy)
  self.jubblyNear = NpcRequirement:new("Jubbly bird", jubbly)
  self.deadJubblyNear = NpcRequirement:new("Dead jubbly bird", deadJubbly)
  self.chompyOnGround = GroundItemRequirement:new(id.Obj.RAW_CHOMPY)
  self.jubblyOnGround = GroundItemRequirement:new(id.Obj._100_JUBBLY_MEAT_RAW)

  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.itemReqs = {
    self.ogreBow,
    self.ogreArrows,
    self.ironSpit,
    self.bellows:copy():setObtainableDuringQuest(),
    self.wool:copy():setObtainableDuringQuest(),
    self.logs:copy():setObtainableDuringQuest(),
    self.rawChompy:copy():setObtainableDuringQuest(),
    CostRequirement:new({ self.wool }),
  }
  self.firemakingLevel = SkillRequirement:new(SkillType.FIREMAKING, 20, true, "20 Firemaking")
  self.cookingLevel = SkillRequirement:new(SkillType.COOKING, 41, true, "41 Cooking")
  self.skillReqs = {
    SkillRequirement:new(SkillType.COOKING, 41, true),
    SkillRequirement:new(SkillType.FIREMAKING, 20, true),
    SkillRequirement:new(SkillType.MINING, 10):setNote("To make the iron spit"):ironman(),
    SkillRequirement:new(SkillType.SMITHING, 10):setNote("To make the iron spit"):ironman(),
  }
end

function FreeingSkrachUglogwee:setupSteps()
  local notArmed = Logic.OR(Logic.NOT(self.bowWielded), Logic.NOT(self.arrowsWielded))
  local needGathering = Logic.OR(self.inCave, Logic.NOT(self.bellows), Logic.NOT(self.logs), Logic.NOT(self.anyChompy))

  self.inspect = LocStep:new(self, "Inspect Skrach Uglogwee.", skrach, skrachLoc)
    :addDialogStep("Yes, I'm sure I can get some Jubbly Chompy.", "Oh Ok then, I guess I'll talk to Rantz.")
  self.enterCave = LocStep:new(self, "Enter Rantz's cave.", caveEntrance, caveEntranceLoc)
  self.takeBellows = LocStep:parent(self, "Take ogre bellows from the ogre chest.", ogreChest, ogreChestLoc)
  self.leaveCave = LocStep:new(self, "Leave the cave.", caveExit, caveExitLoc)
  self.chopDeadTree = LocStep:new(self, "Chop a dead tree nearby for some logs.", deadTree, deadTreeLoc)
  self.fillBellowsForChompy = LocStep:new(self, "Fill your ogre bellows at the swamp bubbles.", swampBubbles, swampBubblesLoc, self.bellows)
  self.trimRoots = LocStep:parent(self, "Trim the roots of the old tree.", oldTree, oldTreeLoc)
  self.hollowTree = LocStep:parent(self, "Hollow out the old tree.", oldTree, oldTreeLoc)
  self.chopKaramjaTree =
    LocStep:new(self, "Chop the dead tree far to the south for some logs.", karamjaTree, karamjaTreeLoc, self.logs, self.gatherSlots)
      :addTele()
  self.cookOnFire = LocStep:new(self, "Use the skewered chompy on the fire.", fires, fireLoc, self.skeweredChompy)
    :addCoords(fireLoc)
    :addIcon(id.Obj.SPIT_SKEWERED_CHOMPY)
  self.mineRock = LocStep:new(self, "Mine a Feldip swamp rock, north-west of the swamp.", swampRock, swampRockLoc)
  self.fillBellows = LocStep:new(self, "Fill your ogre bellows at the swamp bubbles.", swampBubbles, swampBubblesLoc, self.bellows)
    :makes(id.Obj.FILLED_OGRE_BELLOW3, id.Obj.FILLED_OGRE_BELLOW2, id.Obj.FILLED_OGRE_BELLOW1)
  self.cookJubbly = LocStep:parent(
    self,
    "Use the raw jubbly on the ogre spit-roast outside Rantz's cave.",
    spitRoast,
    spitRoastLoc,
    self.rawJubbly,
    self.cookingLevel
  ):addIcon(id.Obj._100_JUBBLY_MEAT_RAW)
  self.useJubbly = LocStep:new(self, "Use the cooked jubbly on Skrach Uglogwee.", skrach, skrachLoc, self.cookedJubbly)
    :addIcon(id.Obj._100_JUBBLY_MEAT_COOKED)

  self.tradeAemad = NpcStep:new(self, "Trade Aemad, south-west of the Ardougne lodestone.", aemad, aemadLoc):addTele()
  self.talkCaveRantz = NpcStep:new(self, "Talk to Rantz outside his cave in the eastern Feldip Hills.", caveRantz, caveRantzLoc)
    :addDialogStep("I'm trying to free Skrach. Can you help?", "Ok, I'll do it.")
    :addTele()
  self.bloatToadForChompy = NpcStep:new(self, "Inflate a swamp toad with the filled bellows.", swampToad, swampToadLoc, self.filledBellows)
  self.killChompy = NpcStep:new(self, "Kill the chompy bird with your ogre bow.", chompy, huntLoc):hideArrow()
  self.pluckChompy = NpcStep:new(self, "Pluck the chompy bird.", deadChompy, huntLoc)
  self.talkRantzWater = NpcStep:new(self, "Talk to Rantz by the old tree on the coast, south-east of his cave.", rantz, rantzLoc)
    :addDialogStep("I guess this is the watery place. What now?")
  self.talkRantzBoat = NpcStep:new(self, "Talk to Rantz.", rantz, rantzLoc)
    :addDialogStep("Okay, the boat's ready; now tell me how to get a jubbly.")
  self.boardBoat = NpcStep:new(self, "Board the ogre boat.", ogreBoat, ogreBoatLoc)
    :addDialogStep("Yes please, I'll get a lift back with you.")
  self.talkRantzJubbly = NpcStep:new(self, "Talk to Rantz on the east coast of the Feldip Hills.", rantz, rantzLoc)
    :addDialogStep("Okay, now tell me how to get jubbly.")
    :addTele()
  self.bloatToad = NpcStep:new(self, "Inflate a swamp toad with the filled bellows.", swampToad, swampToadLoc, self.filledBellows)
  self.killJubbly = NpcStep:new(self, "Kill the jubbly bird with your ogre bow.", jubbly, huntLoc):hideArrow()
  self.pluckJubbly = NpcStep:new(self, "Pluck the jubbly bird.", deadJubbly, huntLoc)

  self.pickUpChompy = ObjStep:new(self, "Pick up the raw chompy.", id.Obj.RAW_CHOMPY)
  self.pickUpJubbly = ObjStep:new(self, "Pick up the raw jubbly.", id.Obj._100_JUBBLY_MEAT_RAW, nil, self.freeSlot)

  self.buyBallOfWool = ShopStep:new(self, "Buy a ball of wool.", id.Obj.BALL_OF_WOOL, aemadLoc)

  self.wieldForChompy = DetailedStep:new(
    self,
    "Wield your ogre bow and arrows.",
    nil,
    self.ogreBow:copy():setHighlightInInventory(),
    self.ogreArrows:copy():setHighlightInInventory()
  )
  self.wieldForJubbly = self.wieldForChompy:copy()
  self.dropBloatedToad = DetailedStep
    :new(self, "Drop the bloated toad in the marked area.", huntLoc, self.bloatedToad:copy():setHighlightInInventory())
    :addHighlightZones(self.huntArea, { item = id.Obj.BLOATED_TOAD })
  self.waitForChompy = DetailedStep:new(self, "Wait for a chompy bird to spawn.", huntLoc):hideArrow():addHighlightZones(self.huntArea)
  self.skewer = DetailedStep:new(
    self,
    "Use the iron spit on the raw chompy.",
    nil,
    self.ironSpit:copy():setHighlightInInventory(),
    self.rawChompy:copy():setHighlightInInventory(),
    self.firemakingLevel
  ):makes(id.Obj.SPIT_SKEWERED_CHOMPY)
  self.lightFire = DetailedStep:new(
    self,
    "Light a fire on the marked tile, south of the Karamja lodestone.",
    fireLoc,
    self.logs:copy():setHighlightInInventory(),
    self.anyChompy
  )
    :addTele()
    :addHighlightZones(self.fireTile, { item = id.Obj.LOGS })
  self.inflateBalloon = DetailedStep:new(
    self,
    "Use the filled bellows on the bloated toad.",
    nil,
    self.filledBellows:copy():setHighlightInInventory(),
    self.bloatedToad:copy():setHighlightInInventory(),
    self.rock,
    self.wool
  ):makes(id.Obj._100_JUBBLY_BALLOON_TOAD_BROWN, id.Obj._100_JUBBLY_BALLOON_TOAD_WHITE)
  self.dropBalloonToad = DetailedStep
    :new(self, "Drop the balloon toad in the marked area.", huntLoc, self.balloonToad:copy():setHighlightInInventory())
    :addHighlightZones(self.huntArea, { item = id.Obj._100_JUBBLY_BALLOON_TOAD_BROWN })
  self.waitForJubbly =
    DetailedStep:new(self, "Wait for a jubbly bird to come to the balloon toad.", huntLoc):hideArrow():addHighlightZones(self.huntArea)

  self.inspectSkrach = RfdShared.goToFrozenRoom(self, "Inspect Skrach Uglogwee in the Lumbridge Castle dining room.", self.inspect)
  self.feedSkrach =
    RfdShared.goToFrozenRoom(self, "Use the cooked jubbly on Skrach Uglogwee in the Lumbridge Castle dining room.", self.useJubbly)

  self.buyWool = ConditionalStep:new(self, self.tradeAemad, "Buy a ball of wool from Aemad in East Ardougne.")
    :addStep(self.aemadShopOpen, self.buyBallOfWool)
  self.startRantz = ConditionalStep:new(self, self.talkCaveRantz)
    :addRequirements({ self.wool, self.gatherSlots, self.coins })
    :addStep(Logic.NOT(self.wool), self.buyWool)

  self.enterCaveAgain = self.enterCave:copy()
  self.takeBellowsAgain = self.takeBellows:copy()
  self.gather = ConditionalStep:new(self, self.fillBellowsForChompy, "Get ogre bellows, logs and a raw chompy.")
    :addRequirements({ self.bellows, self.logs, self.anyChompy, self.gatherSlots })
    :addStep(Logic.AND(self.inCave, self.bellows), self.leaveCave)
    :addStep(self.inCave, self.takeBellows)
    :addStep(Logic.NOT(self.bellows), self.enterCave)
    :addStep(Logic.NOT(self.logs), self.chopDeadTree)
    :addStep(self.chompyOnGround, self.pickUpChompy)
    :addStep(self.deadChompyNear, self.pluckChompy)
    :addStep(self.chompyNear, self.killChompy)
    :addStep(self.bloatedToadDown, self.waitForChompy)
    :addStep(Logic.AND(self.bloatedToad, notArmed), self.wieldForChompy)
    :addStep(self.bloatedToad, self.dropBloatedToad)
    :addStep(self.filledBellows, self.bloatToadForChompy)
  self.meetRantz = ConditionalStep:new(self, self.talkRantzWater):addStep(needGathering, self.gather)

  self.cookChompy = ConditionalStep:new(self, self.lightFire, "Find the arrow on Karamja and cook a chompy at it.")
    :addStep(Logic.AND(self.skeweredChompy, self.fireLit), self.cookOnFire)
    :addStep(Logic.AND(self.rawChompy, Logic.NOT(self.skeweredChompy), self.fireLit), self.skewer)
    :addStep(Logic.NOT(self.anyChompy), self.gather)
    :addStep(Logic.AND(Logic.NOT(self.logs), Logic.NOT(self.fireLit)), self.chopKaramjaTree)

  --did it this way so players that teleport away won't be forced to go back to the boat
  self.returnToRantz = ConditionalStep:new(self, self.talkRantzJubbly):addStep(Logic.AND(self.noLiftYet, self.nearBoat), self.boardBoat)

  self.makeBalloon = ConditionalStep:new(self, self.inflateBalloon, "Make a balloon toad.")
    :addRequirements({ self.balloonToad, self.bellows, self.gatherSlots, self.coins })
    :addRecommended(self.spareRocks, self.spareToads)
    :addStep(Logic.AND(self.inCave, self.bellows), self.leaveCave)
    :addStep(self.inCave, self.takeBellowsAgain)
    :addStep(Logic.NOT(self.bellows), self.enterCaveAgain)
    :addStep(Logic.NOT(self.wool), self.buyWool)
    :addStep(Logic.NOT(self.rock), self.mineRock)
    :addStep(Logic.NOT(self.filledBellows), self.fillBellows)
    :addStep(Logic.NOT(self.bloatedToad), self.bloatToad)
  self.huntJubbly = ConditionalStep:new(self, self.makeBalloon)
    :addStep(self.rawJubbly, self.cookJubbly)
    :addStep(self.jubblyOnGround, self.pickUpJubbly)
    :addStep(self.deadJubblyNear, self.pluckJubbly)
    :addStep(Logic.AND(self.jubblyNear, notArmed), self.wieldForJubbly)
    :addStep(self.jubblyNear, self.killJubbly)
    :addStep(self.balloonToadDown, self.waitForJubbly)
    :addStep(Logic.AND(self.balloonToad, notArmed), self.wieldForJubbly)
    :addStep(self.balloonToad, self.dropBalloonToad)
  self.finish = ConditionalStep:new(self, self.huntJubbly):addStep(self.cookedJubbly, self.feedSkrach)

  self.dropBalloonToad:addSubSteps(self.wieldForJubbly, self.waitForJubbly)
  self.killJubbly:addSubSteps(self.pluckJubbly, self.pickUpJubbly)
end

function FreeingSkrachUglogwee:loadSteps()
  return {
    [0] = self.inspectSkrach,
    [10] = self.startRantz,
    [20] = self.startRantz,
    [30] = self.meetRantz,
    [40] = self.meetRantz,
    [50] = self.trimRoots,
    [60] = self.hollowTree,
    [70] = self.talkRantzBoat,
    [80] = self.cookChompy,
    [90] = self.returnToRantz,
    [100] = self.returnToRantz,
    [110] = self.huntJubbly, --learned how to catch the jubbly
    [120] = self.huntJubbly, --made unspeakable things with a frog
    [130] = self.huntJubbly, --laid down a ritual offering to the jubbly
    [140] = self.huntJubbly, --jubbly graces us with its presence
    [150] = self.huntJubbly, --jubbly died for its arrogance
    [160] = self.finish,
  }
end

function FreeingSkrachUglogwee:getRequiredItems() return self.itemReqs end

function FreeingSkrachUglogwee:getSkillRequirements() return self.skillReqs end

function FreeingSkrachUglogwee:getCombatRequirements()
  return {
    Combat:new("Chompy bird, only without a raw chompy", chompy, 2),
    Combat:new("Jubbly bird", jubbly, 11),
  }
end

function FreeingSkrachUglogwee:getSections()
  return {
    Section:new("Starting out", {
      self.inspectSkrach,
      self.buyWool,
      self.talkCaveRantz,
      self.gather,
    }),
    Section:new("The boat", {
      self.talkRantzWater,
      self.trimRoots,
      self.hollowTree,
      self.talkRantzBoat,
      self.cookChompy,
      self.boardBoat,
    }),
    Section:new("The jubbly", {
      self.talkRantzJubbly,
      self.makeBalloon,
      self.dropBalloonToad,
      self.killJubbly,
      self.cookJubbly,
      self.feedSkrach,
    }),
  }
end

function FreeingSkrachUglogwee:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.WOODCUTTING, 1500),
    Reward:experience(SkillType.COOKING, 1500),
    Reward:experience(SkillType.CRAFTING, 1500),
    Reward:experience(SkillType.RANGED, 1500),
    Reward:new("Ogre boat trips between the Feldip Hills and Karamja"),
    Reward:new("The ability to hunt jubbly birds"),
    Reward:new("Further access to the Culinaromancer's chest"),
  }
end

function FreeingSkrachUglogwee:getReplayAction() return "Next subquest: Freeing Sir Amik Varze" end

function FreeingSkrachUglogwee:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Freeing Sir Amik Varze") end

return FreeingSkrachUglogwee
