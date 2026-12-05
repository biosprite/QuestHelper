local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

-- NPC Locs
local MOSOL_REI_LOC = wp(2880, 2953, 0)
local TRUFITUS_LOC = wp(2809, 3085, 0)
local NAZASTAROOL_LOC = wp(2891, 9485, 0)

-- NPC IDs
local MOSOL_REI = id.NPC.MOSOL_REI
local TRUFITUS = id.NPC.TRUFITUS

-- Quest Locs
local AHZARHOON_ENTRANCE_LOC = wp(2921, 2999, 0)
local SECRETRUBBLE_LOC = wp(2886, 9371, 0)
local SECRETRUBBLEBOOK_LOC = wp(2885, 9317, 0)
local ZQSACKS_LOC = wp(2939, 9285, 0)
local ZQGALLOWS_LOC = wp(2934, 9325, 0)
local ZQROCKS_LOC = wp(2762, 2990, 0)
local ZADIMUS_BURIAL_LOC = wp(2795, 3089, 0)
local ZQDOLMEN_LOC = wp(2766, 9364, 0)
local HIDDEN_ENTRANCE_LOC = wp(2917, 3091, 0)
local ZQGATECLOSED_LOC = wp(2929, 9516, 0)
local ZQRASHROCKS_LOC = wp(2929, 9514, 0)
local ZQTOMBROOM_LOC = wp(2892, 9480, 0)
local ZQRASHDOLMEN_LOC = wp(2892, 9487, 0)

-- Quest LocIDs
local AHZARHOON_ENTRANCE = id.Loc.AHZARHOON_ENTRANCE
local AHZARHOON_ENTRANCE_FISSURE = id.Loc.AHZARHOON_ENTRANCE_FISSURE
local AHZARHOON_ENTRANCE_FISSURE_WITHROPE = id.Loc.AHZARHOON_ENTRANCE_FISSURE_WITHROPE
local SECRETRUBBLE = id.Loc.SECRETRUBBLE
local SECRETRUBBLEBOOK = id.Loc.SECRETRUBBLEBOOK
local ZQSACKS = id.Loc.ZQSACKS
local ZQGALLOWS = id.Loc.ZQGALLOWS
local ZQROCKS = id.Loc.ZQROCKS
local ZQDOLMEN = id.Loc.ZQDOLMEN
local HIDDEN_ENTRANCE = {
  id.Loc.ZQQUEST_CAVEDOOR_LOWER_FOLIAGE,
  id.Loc.ZQQUEST_CAVEDOOR_LOWER_R_FOLIAGE,
}
local ZQGATECLOSED = { id.Loc.ZOMBIEQUEENGATECLOSEDR, id.Loc.ZOMBIEQUEENGATECLOSEDL }
local ZQRASHROCKS = id.Loc.ZQ_RASHROCKS
local ZQTOMBROOM = {
  id.Loc.THZQ_TOMBROOML1,
  id.Loc.THZQ_TOMBROOMR1,
  id.Loc.THZQ_TOMBROOML2,
  id.Loc.THZQ_TOMBROOMR2,
  id.Loc.THZQ_TOMBROOML3,
}
local ZQRASHDOLMEN = id.Loc.ZQRASHDOLMEN

-- DialogRequirements
local mosolReiSentToTrufitus = DialogRequirement:new("you would need to talk to the Shaman", true, true)
local trufitusConversationStarted = DialogRequirement:new("this message from Mosol Rei bears bad news...", true, true)
local trufitusExplainedBurial = DialogRequirement:new("The ground in the centre of the village", true, true)
local trufitusExaminedBoneShard = DialogRequirement:new("Perhaps something like this exists in his tomb?", true, true)
local trufitusExplainedBerviriusTomb = DialogRequirement:new("Bervirius is the son of Rashiliyia. His tomb may hold some clues", true, true)
local receivedBerviriusTombNote = DialogRequirement:message(
  "You find some writing on the dolmen, you grab some nearby scraps of delicate paper together and copy the text",
  true,
  true
)

-- WidgetRequirements
local tatteredScrollWidget = WidgetTextRequirement:new(
  "static",
  { id.Component.MESSAGESCROLL_HANDWRITING_V2__MESSAGESCROLL1_HW },
  { "Bervirius, son of King Danthalas" },
  true,
  true
)

local crumpledScrollWidget = WidgetTextRequirement:new(
  "static",
  { id.Component.MESSAGESCROLL_HANDWRITING_V2__MESSAGESCROLL3_HW },
  { "Rashiliyia's rage went unchecked." },
  false,
  true
)

local yellowPapyrusRead = WidgetTextRequirement:new(
  "static",
  { id.Component.MESSAGESCROLL_HANDWRITING_V2__MESSAGESCROLL4_HW },
  { "and rest like your mother" },
  false,
  true
)

local whitePapyrusRead = WidgetTextRequirement:new(
  "static",
  { id.Component.MESSAGESCROLL_HANDWRITING_V2__MESSAGESCROLL5_HW },
  { "Rashiliyia did so love objects of beauty." },
  false,
  true
)

local orangePapyrusRead = WidgetTextRequirement:new(
  "static",
  { id.Component.MESSAGESCROLL_HANDWRITING_V2__MESSAGESCROLL5_HW },
  { "the sphere is activated when power of a spiritual" },
  false,
  true
)

-- VarRequirements
local tatteredScrollRead = Logic.OR(tatteredScrollWidget, VarRequirement:new("ZQBEVSCROLLREAD", 1))

local crumpledScrollRead = Logic.OR(crumpledScrollWidget, VarRequirement:new("ZQRASHSCROLLREAD", 1))

local bothScrollsRead = Logic.OR(Logic.AND(tatteredScrollRead, crumpledScrollRead), VarRequirement:new("ZQMULTI", 3))

local berviriusTombNotesGot = VarRequirement:new("ZQTOMBNOTESGOT", 1)

local rashTombDoorRevealed = VarRequirement:new("RASH_TOMB_DOOR_VIS", 1)

local rashTombLockSeen = Logic.OR(
  VarRequirement:new("ZQLOCKSEEN", 1),
  DialogRequirement:message("Examining the door, you see that it has a very strange lock", true, true)
)

local rashTombDoorOpen = VarRequirement:new("RASH_TOMB_DOOR_VIS", 2, ">=")

local naz1Present = NpcRequirement:new("Nazastarool's first form is present", id.NPC.ZQ_MAINZOMBIE1)

local naz1Killed = Logic.OR(
  VarRequirement:new("ZQNAZ1KILLED", 1),
  DialogRequirement:message("The bones start to move again and soon they reform into a grisly giant skeleton", true, true)
)

local naz2Present = NpcRequirement:new("Nazastarool's second form is present", id.NPC.ZQ_MAINZOMBIE2)

local naz2Killed =
  Logic.OR(VarRequirement:new("ZQNAZ2KILLED", 1), DialogRequirement:message("you soon face the vengeful ghost of Nazastarool", true, true))

local naz3Present = NpcRequirement:new("Nazastarool's final form is present", id.NPC.ZQ_MAINZOMBIE3)

local rashiliyiaCorpseOnGround = GroundItemRequirement:new(id.Obj.ZQCORPSE)

local naz3Killed = Logic.OR(VarRequirement:new("ZQNAZ3KILLED", 1), rashiliyiaCorpseOnGround)

---@class ShiloVillage: QuestHelper
local ShiloVillage = QuestHelper:new("Shilo Village", "SHILO_VILLAGE")

function ShiloVillage:setupRequirements()
  self.itemReqs = {
    ItemRequirement:new("Bronze wire", { id.Obj.BRONZECRAFTWIRE }, 1):alsoCheckBank(),
    ItemRequirement:new("Bones", { id.Obj.BONES }, 3):alsoCheckBank(),
    ItemRequirement:new("Rope", { id.Obj.ROPE }, 1):alsoCheckBank(),
    ItemRequirement:new("Chisel", { id.Obj.CHISEL }, 1):alsoCheckBank(),
    ItemRequirement:new("Torch", { id.Obj.TORCH_LIT }, 1):alsoCheckBank(),
  }

  -- Quest Items
  self.wampumBelt = ItemRequirement:new("wampumBelt", { id.Obj.MOSOL_WAMPUM_BELT }, 1)
  self.litTorch = ItemRequirement:new("Torch", { id.Obj.TORCH_LIT }, 1)
  self.rope = ItemRequirement:new("Rope", { id.Obj.ROPE }, 1)
  self.tatteredScroll = ItemRequirement:new("Tattered scroll", { id.Obj.ZQBERVIRIUSSCROLL }, 1)
  self.crumpledScroll = ItemRequirement:new("Crumpled scroll", { id.Obj.ZQRASHILIYIASCROLL }, 1)
  self.zadimusCorpse = ItemRequirement:new("Zadimus corpse", { id.Obj.ZQZADIMUSBONES }, 1)
  self.boneShard = ItemRequirement:new("Bone shard", { id.Obj.ZQBONESHARD }, 1)
  self.swordPommel = ItemRequirement:new("Sword pommel", { id.Obj.ZQBEVSWORD }, 1)
  self.locatingCrystal = ItemRequirement:new("Locating crystal", { id.Obj.ZQCRYSTAL }, 1)
  self.berviriusNotes = ItemRequirement:new("Bervirius notes", { id.Obj.ZQBERVIRIUSSCROLL2 }, 1)
  self.papyrus = ItemRequirement:new("Papyrus", { id.Obj.PAPYRUS }, 1)
  self.charcoal = ItemRequirement:new("Charcoal", { id.Obj.CHARCOAL }, 1)
  self.boneBeads = ItemRequirement:new("Bone beads", { id.Obj.ZQBONEBEADS }, 1)
  self.beadsOfTheDead = ItemRequirement:new("Beads of the dead", { id.Obj.ZQDEADBEADS }, 1)
  self.chisel = ItemRequirement:new("Chisel", { id.Obj.CHISEL }, 1)
  self.bronzeWire = ItemRequirement:new("Bronze wire", { id.Obj.BRONZECRAFTWIRE }, 1)
  self.bones3 = ItemRequirement:new("Bones", { id.Obj.BONES }, 3)
  self.bones = ItemRequirement:new("Bones", { id.Obj.BONES }, 1)
  self.boneKey = ItemRequirement:new("Bone key", { id.Obj.ZQBONEKEY }, 1)
  self.corpse = ItemRequirement:new("Rashiliyia corpse", { id.Obj.ZQCORPSE }, 1)

  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 32, false),
    SkillRequirement:new(SkillType.CRAFTING, 20, false),
  }
end

function ShiloVillage:setupZones()
  self.ahZaRhoonSecondCavZone = Zone:new(wp(2880, 9280, 0), wp(2943, 9335, 0))
  self.rashTombZone = Zone:new(wp(2884, 9472, 0), wp(2942, 9535, 0))
  self.fissureZone = Zone:new(wp(2880, 9280, 0), wp(2943, 9336, 0))
  self.climbRockZone = Zone:new(wp(2927, 9514, 0), wp(2930, 9515, 0))
  self.finishClimbRockZone = Zone:new(wp(2881, 9472, 0), wp(2943, 9512, 0))
  self.berviriusTombZone = Zone:new(wp(2755, 9358, 0), wp(2773, 9393, 0))
end

function ShiloVillage:setupSteps()
  -- Zone Requirements
  self.inAhZaRhoonSecondCave = ZoneRequirement:new(self.ahZaRhoonSecondCavZone)
  self.inRashTombZone = ZoneRequirement:new(self.rashTombZone)
  self.inFissureZone = ZoneRequirement:new(self.fissureZone)
  self.inClimbRockZone = ZoneRequirement:new(self.climbRockZone)
  self.inFinishClimbRockZone = ZoneRequirement:new(self.finishClimbRockZone)
  self.inBerviriusTombZone = ZoneRequirement:new(self.berviriusTombZone)

  self.startQuest = NpcStep
    :new(self, "Talk to Mosol Rei outside the eastern gate of Shilo Village to begin the quest.", MOSOL_REI, MOSOL_REI_LOC)
    :addDialogStep("Why do I need to run?", "Rashiliyia? Who is she?")
    :addDialogStepWithExclusion("What can we do?", mosolReiSentToTrufitus)
    :addDialogStepWithExclusions("I'll go to see the Shaman.")
    :addDialogStep("Accept Quest")

  self.useBeltOnTrufitus = NpcStep
    :new(
      self,
      "Teleport to the Karamja lodestone and run southeast to Trufitus, northeast of Tai Bwo Wannai Village, west of the hardwood grove. Use the belt on Trufitus.",
      TRUFITUS,
      TRUFITUS_LOC,
      self.wampumBelt:copy():setHighlightInInventory(true)
    )
    :addIcon(id.Obj.MOSOL_WAMPUM_BELT)

  self.speakWithTrufitus = NpcStep
    :new(
      self,
      "Tell Trufitus you're going to search for 'Ah Za Rhoon'. Once you give him the belt, if you don't yet have a chisel, a rope and torch, you should get those now from Jiminua's Jungle Store. You may also craft bronze wire at the nearby anvil.",
      TRUFITUS,
      TRUFITUS_LOC,
      self.wampumBelt:copy():setHighlightInInventory(true)
    )
    :addDialogStep(
      "Mosol Rei said something about a legend?",
      "Why was it called Ah Za Rhoon?",
      "I am going to search for Ah Za Rhoon!",
      "Yes, I will seriously look for Ah Za Rhoon and I'd appreciate your help."
    )

  self.beginQuest = ConditionalStep:new(self, self.startQuest)
    :addStep(trufitusConversationStarted, self.speakWithTrufitus)
    :addStep(self.wampumBelt, self.useBeltOnTrufitus)

  self.travelToTheMound = LocStep:new(
    self,
    "Travel east of Trufitus' hut, cross a wooden log and then head south to the mound of earth surrounded by three dead trees, Ah Za Rhoon. Search the mound of earth.",
    AHZARHOON_ENTRANCE,
    AHZARHOON_ENTRANCE_LOC
  )

  self.searchMoundOfEarth = LocStep:new(self, "Right click and search the mound of earth.", AHZARHOON_ENTRANCE, AHZARHOON_ENTRANCE_LOC)
    :addDialogStep("Try and excavate the mound.")

  self.useLitTorchOnFissure = LocStep:new(
    self,
    "Use the lit torch on the fissure.",
    AHZARHOON_ENTRANCE_FISSURE,
    AHZARHOON_ENTRANCE_LOC,
    self.litTorch:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.TORCH_LIT)

  self.useRopeOnFissure = LocStep:new(
    self,
    "Use the rope on the fissure.",
    AHZARHOON_ENTRANCE_FISSURE,
    AHZARHOON_ENTRANCE_LOC,
    self.rope:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.ROPE)

  self.searchFissureAndEnter =
    LocStep:new(self, "Right click and search the fissure, climb down.", AHZARHOON_ENTRANCE_FISSURE_WITHROPE, AHZARHOON_ENTRANCE_LOC)
      :addDialogStep("Yes, I'll give it a go!")

  self.searchCaveIn =
    LocStep:new(self, "Search the cave in and wiggle through the rocks to proceed to the second area.", SECRETRUBBLE, SECRETRUBBLE_LOC)
      :addDialogStep("Yes, I'll wriggle through.")

  self.searchLooseRocks = LocStep
    :new(
      self,
      "Follow along the west side of the wall and search the loose rocks against the northwestern wall for a tattered scroll. You might fail and take damage, retry until you succeed.",
      SECRETRUBBLEBOOK,
      SECRETRUBBLEBOOK_LOC
    )
    :addDialogStep("Yes, I'll carefully move the rocks to see what's behind them.")

  self.searchOldSacks = LocStep:new(self, "Search the old sacks in the far southeast corner for a crumpled scroll.", ZQSACKS, ZQSACKS_LOC)

  self.searchGallows =
    LocStep:new(self, "Right click and search the ancient gallows to the north for the Zadimus corpse.", ZQGALLOWS, ZQGALLOWS_LOC)
      :addDialogStep("Yes, I may find something else on the corpse.")

  self.readTatteredScroll = DetailedStep
    :new(self, "Read the tattered scroll.", nil, self.tatteredScroll:copy():setHighlightInInventory(true))
    :addDialogStep("Yes please.")

  self.readCrumpledScroll = DetailedStep
    :new(self, "Read the crumpled scroll.", nil, self.crumpledScroll:copy():setHighlightInInventory(true))
    :addDialogStep("Yes please.")

  self.leaveFissure = DetailedStep:new(self, "Leave the fissure."):addTele(Lodestones.Karamja)

  self.useCorpseOnTrufitus = NpcStep:new(
    self,
    "Using the Karamja lodestone, return to Trufitus and use Zadimus's corpse on him.",
    TRUFITUS,
    TRUFITUS_LOC,
    self.zadimusCorpse:copy():setHighlightInInventory(true)
  )
    :addIcon(id.Obj.ZQZADIMUSBONES)
    :addDialogStep("Is there any sacred ground around here?")

  self.buryZadimusCorpse = DetailedStep:new(
    self,
    "Bury Zadimus's corpse in the middle of Tai Bwo Wannai Village.",
    ZADIMUS_BURIAL_LOC,
    self.zadimusCorpse:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.ZQZADIMUSBONES)

  self.useBoneShardOnTrufitus =
    NpcStep:new(self, "Use the bone shard on Trufitus.", TRUFITUS, TRUFITUS_LOC, self.boneShard:copy():setHighlightInInventory(true))
      :addIcon(id.Obj.ZQBONESHARD)
      :addDialogStep(
        "It appeared when i buried Zadimus' corpse.",
        "He said something after he gave it to me.",
        "The spirit said something about keys and kin?"
      )

  self.trufitusHelpBervirius =
    NpcStep:new(self, "Talk to Trufitus. Ensure Trufitus mentions the need to find the Tomb of Bervirius.", TRUFITUS, TRUFITUS_LOC)
      :addDialogStep("I need help with Bervirius.")

  self.searchCairnRocks = LocStep:new(
    self,
    "Travel to Cairn Isle. If you have Surge, use it to bypass the bridge. Right-click search the rocks.",
    ZQROCKS,
    ZQROCKS_LOC,
    self.boneShard
  ):addDialogStep("Yes please, I can think of nothing nicer!")

  self.secondCaveSteps = ConditionalStep:new(self, self.searchLooseRocks)
    :addStep(self.crumpledScroll, self.searchGallows)
    :addStep(self.tatteredScroll, self.searchOldSacks)

  self.readScrollSteps = ConditionalStep:new(self, self.readTatteredScroll)
    :addStep(bothScrollsRead, self.useCorpseOnTrufitus)
    :addStep(tatteredScrollRead, self.readCrumpledScroll)

  self.caveInSteps = ConditionalStep:new(self, self.searchCaveIn)
    :addStep(bothScrollsRead, self.leaveFissure)
    :addStep(self.zadimusCorpse, self.readScrollSteps)
    :addStep(self.inAhZaRhoonSecondCave, self.secondCaveSteps)

  self.buryCorpseStep = ConditionalStep:new(self, self.useCorpseOnTrufitus)
    :addStep(trufitusExplainedBerviriusTomb, self.searchCairnRocks)
    :addStep(trufitusExaminedBoneShard, self.trufitusHelpBervirius)
    :addStep(self.boneShard, self.useBoneShardOnTrufitus)
    :addStep(trufitusExplainedBurial, self.buryZadimusCorpse)

  self.searchTombDolmen = LocStep:new(
    self,
    "Right-click search the tomb dolmen to receive three items: sword pommel, locating crystal, and Bervirius notes.",
    ZQDOLMEN,
    ZQDOLMEN_LOC
  )

  self.reclaimBerviriusTombNotes = LocStep:new(
    self,
    "Bring papyrus and charcoal, then search the tomb dolmen to replace Bervirius' notes.",
    ZQDOLMEN,
    ZQDOLMEN_LOC,
    self.papyrus:copy():setHighlightInInventory(true),
    self.charcoal:copy():setHighlightInInventory(true)
  ):addDialogStep("Yes, I'll make some notes.")

  self.readBerviriusNotes =
    DetailedStep:new(self, "Read all 3 options on the Bervirius notes.", nil, self.berviriusNotes:copy():setHighlightInInventory(true))
      :addDialogStepWithExclusion("Tattered Yellow papyrus.", yellowPapyrusRead)
      :addDialogStepWithExclusion("Decayed White papyrus.", whitePapyrusRead)
      :addDialogStepWithExclusion("Crusty Orange papyrus.", orangePapyrusRead)
      :addIcon(id.Obj.ZQBERVIRIUSSCROLL2)

  local berviriusNotesWereObtained = Logic.ONCEOR(berviriusTombNotesGot, receivedBerviriusTombNote, self.berviriusNotes)

  self.makeBoneBeads = DetailedStep:new(
    self,
    "Use the chisel on the sword pommel to create bone beads.",
    nil,
    self.chisel:copy():setHighlightInInventory(true),
    self.swordPommel:copy():setHighlightInInventory(true)
  )

  self.makeBeadsOfTheDead = DetailedStep:new(
    self,
    "Use the bone beads on the bronze wire to create beads of the dead.",
    nil,
    self.boneBeads:copy():setHighlightInInventory(true),
    self.bronzeWire:copy():setHighlightInInventory(true)
  )

  local allBerviriusSectionsRead = Logic.AND(yellowPapyrusRead, whitePapyrusRead, orangePapyrusRead)

  self.searchPalmTrees = LocStep:new(
    self,
    "Search the foliage, then attempt to open the Ancient Door. Create the bone key and use it on the Ancient Door.",
    HIDDEN_ENTRANCE,
    HIDDEN_ENTRANCE_LOC,
    self.beadsOfTheDead:copy():equipped(),
    self.boneShard,
    self.chisel
  )

  local CLOSED_ANCIENT_DOORS = {
    id.Loc.ZQQUEST_CAVEDOOR_LOWER,
    id.Loc.ZQQUEST_CAVEDOOR_LOWER_R,
  }

  self.makeBoneKey = DetailedStep:new(
    self,
    "Use a chisel on the bone shard to make a bone key.",
    nil,
    self.chisel:copy():setHighlightInInventory(true),
    self.boneShard:copy():setHighlightInInventory(true)
  )

  self.searchAncientDoor = LocStep:new(
    self,
    "Right-click and search the Ancient Door behind the cleared foliage.",
    CLOSED_ANCIENT_DOORS,
    HIDDEN_ENTRANCE_LOC,
    self.beadsOfTheDead:copy():equipped()
  )

  self.useBoneKeyOnDoor = LocStep:new(
    self,
    "Use the bone key on the door to open it.",
    CLOSED_ANCIENT_DOORS,
    HIDDEN_ENTRANCE_LOC,
    self.boneKey:copy():setHighlightInInventory(true),
    self.beadsOfTheDead:copy():equipped()
  ):addIcon(id.Obj.ZQBONEKEY)

  self.searchPalmTrees:addSubSteps(self.searchAncientDoor, self.makeBoneKey, self.useBoneKeyOnDoor)

  self.tombDolmenSteps = ConditionalStep:new(self, self.searchTombDolmen)
    :addStep(self.boneKey, self.useBoneKeyOnDoor)
    :addStep(rashTombLockSeen, self.makeBoneKey)
    :addStep(rashTombDoorRevealed, self.searchAncientDoor)
    :addStep(self.beadsOfTheDead, self.searchPalmTrees)
    :addStep(self.boneBeads, self.makeBeadsOfTheDead)
    :addStep(allBerviriusSectionsRead, self.makeBoneBeads)
    :addStep(Logic.AND(berviriusNotesWereObtained, self.berviriusNotes), self.readBerviriusNotes)
    :addStep(Logic.AND(berviriusNotesWereObtained, Logic.NOT(self.berviriusNotes)), self.reclaimBerviriusTombNotes)

  self.searchTombDolmen:addSubSteps(self.reclaimBerviriusTombNotes)

  local OPEN_ANCIENT_DOORS = {
    id.Loc.ZQQUEST_CAVEDOOR_LOWER_OPEN,
    id.Loc.ZQQUEST_CAVEDOOR_LOWER_R_OPEN,
  }

  self.enterAncientDoor =
    LocStep:new(self, "Enter the Ancient Door.", OPEN_ANCIENT_DOORS, HIDDEN_ENTRANCE_LOC, self.beadsOfTheDead:copy():equipped())

  self.openAncienteGate = LocStep:new(self, "Open the ancient metal gate.", ZQGATECLOSED, ZQGATECLOSED_LOC)

  self.enterRashiliyiasTomb = ConditionalStep
    :new(self, self.searchPalmTrees)
    :addStep(self.inRashTombZone, self.openAncienteGate)
    -- Door is currently open.
    :addStep(rashTombDoorOpen, self.enterAncientDoor)
    -- Door is visible but closed.
    :addStep(rashTombDoorRevealed, self.useBoneKeyOnDoor)

  -- fix, not appearing after opening gate.
  self.climbRocks = LocStep:new(self, "Climb down the rock.", ZQRASHROCKS, ZQRASHROCKS_LOC)

  self.useBonesOnTombDoor = LocStep:new(
    self,
    "Use 3 bones on the tomb doors. Be careful not to bury them.",
    ZQTOMBROOM,
    ZQTOMBROOM_LOC,
    self.bones:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.BONES)

  self.bonesAndRocks = ConditionalStep:new(self, self.climbRocks):addStep(self.inFinishClimbRockZone, self.useBonesOnTombDoor)

  self.searchDolmenForFight = LocStep:new(self, "Right-click search the tomb dolmen.", ZQRASHDOLMEN, ZQRASHDOLMEN_LOC)

  self.killNazastarool1 = NpcStep:new(self, "Defeat Nazastarool's first form.", id.NPC.ZQ_MAINZOMBIE1, NAZASTAROOL_LOC)

  self.killNazastarool2 = NpcStep:new(self, "Defeat Nazastarool's second form.", id.NPC.ZQ_MAINZOMBIE2, NAZASTAROOL_LOC)

  self.killNazastarool3 = NpcStep:new(self, "Defeat Nazastarool's final form.", id.NPC.ZQ_MAINZOMBIE3, NAZASTAROOL_LOC)

  self.killNazastarool =
    DetailedStep:new(self, "Defeat Nazastarool's three forms. The stalagmites to the east of the tomb dolmen can be used as a safe spot.")

  self.killNazastarool:addSubSteps(self.killNazastarool1, self.killNazastarool2, self.killNazastarool3)

  self.pickupRashiliyiaCorpse =
    LocStep:new(self, "Right-click search the tomb dolmen to retrieve the corpse.", ZQRASHDOLMEN, ZQRASHDOLMEN_LOC)

  self.searchDolmenAndFight = ConditionalStep:new(self, self.searchDolmenForFight)
    :addStep(naz3Killed, self.pickupRashiliyiaCorpse)
    :addStep(naz3Present, self.killNazastarool3)
    :addStep(naz2Killed, self.killNazastarool3)
    :addStep(naz2Present, self.killNazastarool2)
    :addStep(naz1Killed, self.killNazastarool2)
    :addStep(naz1Present, self.killNazastarool1)

  self.returnToCairnIsleTomb = LocStep:new(self, "Travel back to the Tomb of Bervirius on Cairn Isle.", ZQROCKS, ZQROCKS_LOC)
    :addDialogStep("Yes please, I can think of nothing nicer!")

  self.useCorpseOnDolmen =
    LocStep
      :new(self, "Use the Rashiliyia corpse on the tomb dolmen.", ZQDOLMEN, ZQDOLMEN_LOC, self.corpse:copy():setHighlightInInventory(true))
      :addIcon(id.Obj.ZQCORPSE)

  self.returnCorpseToDolmen = ConditionalStep:new(self, self.returnToCairnIsleTomb)
    :addStep(self.inBerviriusTombZone, self.useCorpseOnDolmen)
end

function ShiloVillage:loadSteps()
  return {
    [0] = self.beginQuest,
    [1] = self.travelToTheMound,
    [2] = self.searchMoundOfEarth,
    [3] = self.searchMoundOfEarth,
    [4] = self.useLitTorchOnFissure,
    [5] = self.useRopeOnFissure,
    [6] = self.searchFissureAndEnter,
    [7] = self.caveInSteps,
    [8] = self.buryCorpseStep,
    [9] = self.tombDolmenSteps,
    [10] = self.enterRashiliyiasTomb,
    [11] = self.bonesAndRocks,
    [12] = self.searchDolmenAndFight,
    [14] = self.returnCorpseToDolmen,
  }
end

function ShiloVillage:getCombatRequirements()
  return {
    Combat:new("Nazastarool", id.NPC.ZQZOMBIEQUEEN, 53),
  }
end

function ShiloVillage:getRequiredItems() return self.itemReqs end

function ShiloVillage:getSkillRequirements() return self.skillReqs end

function ShiloVillage:getSections()
  return {
    Section:new("Starting Out", { self.startQuest, self.useBeltOnTrufitus, self.speakWithTrufitus }),
    Section:new(
      "The mound",
      { self.travelToTheMound, self.searchMoundOfEarth, self.useLitTorchOnFissure, self.useRopeOnFissure, self.searchFissureAndEnter }
    ),
    Section:new("Ah Za Rhoon", {
      self.searchCaveIn,
      self.searchLooseRocks,
      self.searchOldSacks,
      self.searchGallows,
      self.readTatteredScroll,
      self.readCrumpledScroll,
      self.leaveFissure,
    }),
    Section:new("Burial", {
      self.useCorpseOnTrufitus,
      self.buryZadimusCorpse,
      self.useBoneShardOnTrufitus,
      self.trufitusHelpBervirius,
      self.searchCairnRocks,
    }),
    Section:new("Cairn Island", { self.searchTombDolmen, self.readBerviriusNotes, self.makeBoneBeads, self.makeBeadsOfTheDead }),
    Section:new("Rashiliyia's Tomb", {
      self.searchPalmTrees,
      self.enterAncientDoor,
      self.openAncienteGate,
      self.climbRocks,
      self.useBonesOnTombDoor,
      self.searchDolmenForFight,
      self.killNazastarool,
      self.pickupRashiliyiaCorpse,
    }),
    Section:new("Finishing Up", {
      self.returnToCairnIsleTomb,
      self.useCorpseOnDolmen,
    }),
  }
end

function ShiloVillage:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.CRAFTING, 3875),
    Reward:new("Access to Shilo Village"),
    Reward:new("Access to precious gem rocks in Shilo Village"),
    Reward:new("Access to the Shilo Village cart system"),
    Reward:new("The ability to sell the quest artefacts to Yanni Salika for 2,000 coins"),
  }
end

return ShiloVillage
