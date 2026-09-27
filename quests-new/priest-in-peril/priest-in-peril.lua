local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

-- locs
local TEMPLE_DOORS = { id.Loc.FAI_MORYTANIA_DOORL, id.Loc.FAI_MORYTANIA_DOOR }
local TEMPLE_STAIRS =
  { id.Loc.MYQ7_PATERDOMUS_STAIRS_LVL0_LEFT, id.Loc.MYQ7_PATERDOMUS_STAIRS_LVL0_RIGHT, id.Loc.MYQ7_PATERDOMUS_STAIRS_LVL1 }
local TRAPDOOR = { id.Loc.PATERDOMUS_MISTHALIN_ENTRY_TRAPDOOR_CLOSED, id.Loc.PATERDOMUS_MISTHALIN_ENTRY_TRAPDOOR_OPEN }
local UNDERGROUND_DOOR = { id.Loc.PIP_UNDERGROUND_DOOR1 }
local CELLAR_LADDER = { id.Loc.MYQ4_LADDER_FROM_CELLAR }
local PRISON_DOOR = { id.Loc.PIP_PRISONDOOR }
local MONUMENTS = { id.Loc.PRIESTPERIL_GRAVE_BASE3 }
local WELL = { id.Loc.PRIESTPERIL_WELL }
local COFFIN = { id.Loc.FAI_MORYTANIA_COFFIN }

-- npcs
local EVIL_MONKS = { id.NPC.PRIESTPERILEVILMONK1_VISIBLE, id.NPC.PRIESTPERILEVILMONK2_VISIBLE, id.NPC.PRIESTPERILEVILMONK3_VISIBLE }
local DREZEL = { id.NPC.PRIESTPERILTRAPPEDMONK_MULTICHILD, id.NPC.PRIESTPERILTRAPPEDMONK, id.NPC.PRIESTPERILTRAPPEDMONK2 }

---@class PriestInPeril: QuestHelper
local PriestInPeril = QuestHelper:new("Priest in Peril", "PRIEST_IN_PERIL")

function PriestInPeril:setupRequirements()
  -- required
  self.runeEssence = ItemRequirement:new("Rune essence", id.Obj.BLANKRUNE, 50):setHighlightInInventory(true)
  self.pureEssence = ItemRequirement:new("Pure essence", id.Obj.BLANKRUNE_HIGH, 25):setHighlightInInventory(true)
  self.runeOrPureEssence = Logic.OR(self.runeEssence, self.pureEssence)
  self.bucket = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY):setHighlightInInventory(true)
  self.itemReqs = { self.runeOrPureEssence, self.bucket }

  -- recommended
  self.varrockTeleportsRec = ItemRequirement:new("Varrock teleports", id.Obj.POH_TABLET_VARROCKTELEPORT, 3)
  self.recommendedReqs = { self.varrockTeleportsRec }

  -- picked up during the quest
  self.goldenKey = ItemRequirement:new("Golden key", id.Obj.PIPKEY_GOLD):setHighlightInInventory(true)
  self.ironKey = ItemRequirement:new("Iron key", id.Obj.PIPKEY_IRON):setHighlightInInventory(true)
  self.murkyWater = ItemRequirement:new("Bucket of murky water", id.Obj.BUCKET_MURKYWATER):setHighlightInInventory(true)
  self.blessedWater = ItemRequirement:new("Bucket of blessed water", id.Obj.BUCKET_BLESSEDWATER):setHighlightInInventory(true)
end

function PriestInPeril:setupZones()
  self.mausoleum = Zone:new(wp(3401, 9878, 0), wp(3445, 9909, 0))
  self.monumentRoom = Zone:new(wp(3415, 9881, 0), wp(3431, 9899, 0))
  self.hallway = Zone:new(wp(3404, 9885, 0), wp(3406, 9894, 0))
end

function PriestInPeril:setupSteps()
  -- conditions the branches read
  self.inTheMausoleum = ZoneRequirement:new(self.mausoleum)
  self.inTheMonumentRoom = ZoneRequirement:new(self.monumentRoom)
  self.drezelNearby = NpcRequirement:new("Drezel", DREZEL)
  self.monksNearby = NpcRequirement:new("Monk of Zamorak", EVIL_MONKS)
  self.undergroundDoorNearby = LocRequirement:new("Underground door", UNDERGROUND_DOOR)

  -- start the quest
  self.speakToKingRoald = NpcStep:new(self, "Speak to King Roald in Varrock Castle.", id.NPC.KING_ROALD)

  -- the dupe
  self.goToTheTemple =
    LocStep:new(self, "Go to the temple east of Varrock by the river and click on the large door.", TEMPLE_DOORS, wp(3404, 3486, 0))
      :addDialogStep("Knock at the door.")
      :addDialogStep("Roald sent me to check on Drezel.")
      :addDialogStep("Yes.")
  self.killTheTempleGuardian = NpcStep:new(
    self,
    "Kill the Temple Guardian (level 30). It is immune to magic so you will need to use either ranged or melee.",
    id.NPC.PRIESTPERILGUARDDOG
  )
  self.returnToKingRoald = NpcStep:new(self, "Return to King Roald.", id.NPC.KING_ROALD):addDialogStep("Talk about Priest in Peril.")

  -- getting the golden key
  self.returnToTheTemple = NpcStep:new(self, "Go to the temple east of Varrock by the river and click on the large door.", EVIL_MONKS)
  self.killAMonkOf = NpcStep:new(
    self,
    "Kill a Monk of Zamorak (level 23) for a golden key. You can safespot using the pews.",
    EVIL_MONKS,
    nil,
    self.goldenKey
  )

  -- retrieving the iron key
  self.goToTheMausoleum = LocStep:new(self, "Go outside and north to the trapdoor, then climb down.", TRAPDOOR)
  self.enterTheMonumentRoom = LocStep:new(self, "Go through the door into the monument room.", UNDERGROUND_DOOR)
  self.studyTheMonuments =
    LocStep:new(self, "Study the monuments, then use the Golden key on the one holding the iron key.", MONUMENTS, nil, self.goldenKey)
  self.fillTheBucket = LocStep:new(self, "Fill your bucket at the well in the centre of the monument room.", WELL, nil, self.bucket)
  self.climbTheLadder = LocStep:new(self, "Head back out and climb the ladder.", CELLAR_LADDER):addTileMarkers(wp(3405, 9907, 0))

  -- freeing drezel
  self.climbTheStairs = LocStep:new(self, "Climb the stairs on the east side of the temple.", TEMPLE_STAIRS)
  self.talkThroughTheDoor = LocStep:new(self, "Talk to Drezel through the cell door on the top floor of the temple.", PRISON_DOOR)
    :addDialogStep("You're right, we don't.")
    :addDialogStep("Yes.")
  self.useTheKeyOnThe = LocStep:new(self, "Use the Iron key on the cell door.", PRISON_DOOR, nil, self.ironKey)
  self.talkToDrezelTo = NpcStep:new(self, "Talk to Drezel to bless the water.", DREZEL, nil, self.murkyWater)
  self.useTheBlessedWater = LocStep:new(self, "Use the bucket of blessed water on the coffin.", COFFIN, nil, self.blessedWater)
  self.talkToDrezelAgain = DetailedStep:new(self, "Talk to Drezel again.")

  -- curing the salve
  self.returnToTheMausoleum = LocStep:new(self, "Head back to the mausoleum and climb down.", TRAPDOOR)
  self.talkToDrezelIn = NpcStep:new(self, "Talk to Drezel in the east of the underground temple area.", DREZEL)
  self.bringDrezelUnnotedRune =
    NpcStep:new(self, "Talk to Drezel again to hand over the essence and finish the quest.", DREZEL, nil, self.runeOrPureEssence)

  self.freeDrezel = ConditionalStep:new(self, self.talkThroughTheDoor)
  self.freeDrezel:addStep(self.ironKey, self.useTheKeyOnThe)

  self.getTheGoldenKey = ConditionalStep:new(self, self.returnToTheTemple)
  self.getTheGoldenKey:addStep(self.drezelNearby, self.useTheKeyOnThe)
  self.getTheGoldenKey:addStep(Logic.AND(self.inTheMausoleum, self.murkyWater), self.climbTheLadder)
  self.getTheGoldenKey:addStep(Logic.AND(self.ironKey, self.murkyWater), self.climbTheStairs)
  self.getTheGoldenKey:addStep(self.blessedWater, self.climbTheStairs)
  self.getTheGoldenKey:addStep(Logic.AND(self.ironKey, self.bucket), self.fillTheBucket)
  self.getTheGoldenKey:addStep(Logic.AND(self.inTheMonumentRoom, self.goldenKey), self.studyTheMonuments)
  self.getTheGoldenKey:addStep(self.inTheMausoleum, self.enterTheMonumentRoom)
  self.getTheGoldenKey:addStep(self.goldenKey, self.goToTheMausoleum)
  self.getTheGoldenKey:addStep(self.monksNearby, self.killAMonkOf)

  self.blessTheWater = ConditionalStep:new(self, self.talkToDrezelTo)
  self.blessTheWater:addStep(self.blessedWater, self.useTheBlessedWater)

  self.returnToDrezel = ConditionalStep:new(self, self.returnToTheMausoleum)
  self.returnToDrezel:addStep(self.inTheMausoleum, self.talkToDrezelIn)
end

function PriestInPeril:loadSteps()
  local steps = {}
  steps[0] = self.speakToKingRoald
  steps[1] = self.goToTheTemple
  steps[2] = self.killTheTempleGuardian
  steps[3] = self.returnToKingRoald
  steps[4] = self.getTheGoldenKey
  steps[5] = self.blessTheWater
  steps[6] = self.blessTheWater
  steps[7] = self.talkToDrezelAgain
  steps[8] = self.returnToDrezel

  for v = 9, 59 do
    steps[v] = self.bringDrezelUnnotedRune
  end
  return steps
end

function PriestInPeril:getRequiredItems() return self.itemReqs end

function PriestInPeril:getRecommendedItems() return self.recommendedReqs end

function PriestInPeril:getSkillRequirements() return {} end

function PriestInPeril:getGeneralRequirements() return {} end

function PriestInPeril:getSections()
  local s = self
  return {
    Section:new("Start the quest", { s.speakToKingRoald }),
    Section:new("The Dupe", { s.goToTheTemple, s.killTheTempleGuardian, s.returnToKingRoald }),
    Section:new("Getting the Golden key", { s.returnToTheTemple, s.killAMonkOf }),
    Section:new(
      "Retrieving the Iron key",
      { s.goToTheMausoleum, s.enterTheMonumentRoom, s.studyTheMonuments, s.fillTheBucket, s.climbTheLadder }
    ),
    Section:new("Freeing Drezel", { s.climbTheStairs, s.useTheKeyOnThe, s.talkThroughTheDoor, s.useTheBlessedWater, s.talkToDrezelAgain }),
    Section:new("Curing the Salve", { s.returnToTheMausoleum, s.talkToDrezelIn, s.bringDrezelUnnotedRune }),
  }
end

function PriestInPeril:getRewards()
  return {
    Reward.questPoints(1),
    Reward.experience(SkillType.PRAYER, 1406),
    Reward.item("Wolfbane dagger", 1, id.Obj.DAGGER_WOLFBANE),
    Reward.unlock("5 Kudo's from Historian Minas at the Varrock Museum"),
  }
end

return PriestInPeril
