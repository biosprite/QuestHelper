local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Step = require("src/steps/step")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventoryRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local Chat = require("quests/one-piercing-note/opn-common-chat-questions")

local wp = Coords.worldPoint
local Zone = Coords.Zone
local C = CoordGrid.new

local CatherinaOutsideNpc = { id.NPC.OPN_CATHERINA_APPEARANCE, id.NPC.OPN_CATHERINA_AT_ENTRANCE }
local CatherinaDancingNpc = { id.NPC.OPN_CATHERINA_DANCING, id.NPC.OPN_CATHERINA_APPEARANCE_DANCING }
local CeciliaConductingNpc = { id.NPC.OPN_CECILIA_CONDUCTING_APPEARANCE, id.NPC.OPN_CECILIA_CONDUCTING }
local CeciliaShockedNpc = { id.NPC.OPN_CECILIA_SHOCKED_APPEARANCE, id.NPC.OPN_CECILIA_SHOCKED }
local BenitaNpc = { id.NPC.OPN_BENITA_IN_OFFICE_APPEARANCE, id.NPC.OPN_BENITA_IN_OFFICE }
local ValerioNpc = { id.NPC.OPN_VALERIO_OUTSIDE, id.NPC.OPN_VALERIO_OUTSIDE_DURINGQUEST_APPEARANCE }
local DeboraNpc = { id.NPC.OPN_DEBORA_IN_TOWER, id.NPC.OPN_DEBORA_IN_TOWER_APPEARANCE }
local DeboraAsFeetNpc = { id.NPC.OPN_DEBORA_IN_CLOCK, id.NPC.OPN_DEBORA_IN_CLOCK_APPEARANCE }

local GlassWindow = { id.Loc.OPN_CELL_ANNA_WINDOW, id.Loc.OPN_CLOISTER_EXT_FORTIFIED_WALL_4_WINDOW_BROKEN }
local InfirmaryBedWithBody = { id.Loc.OPN_BODY_1, id.Loc.OPN_BODY_1_NO_OP }
local RobeCabinetOpen = { id.Loc.OPN_PROP_WARDROBE_OPEN, id.Loc.OPN_PROP_WARDROBE_OPEN_NORMAL, id.Loc.OPN_PROP_WARDROBE_OPEN_HIDE_OP }

-- Zones, if needed
local AnnasCell = Zone:new(C(0, 53, 49, 49, 13), C(0, 53, 49, 47, 17))
local DormitoryRoom = Zone:new(C(0, 53, 49, 23, 42), C(0, 53, 49, 28, 37))
local FirstFloorClockTower = Zone:new(wp(3443, 3171, 0), wp(3453, 3181, 0))
local SecondFloorClockTower = Zone:new(wp(3443, 3171, 1), wp(3453, 3181, 1))
local ThirdFloorClockTower = Zone:new(wp(3443, 3171, 2), wp(3453, 3181, 2))
local QuestArea = Zone:new(wp(3392, 3146, 0), wp(3456, 3185, 0))
local Cellar = Zone:new(wp(3488, 9560, 0), wp(3497, 9576, 0))
local ElenasCell = Zone:new(wp(3445, 3149, 0), wp(3447, 3153, 0))
local WinchLevel = Zone:new(wp(3415, 3158, 1), wp(3415, 3160, 1))
local TopOfClocktower = Zone:new(wp(3443, 3171, 3), wp(3453, 3181, 3))
local InsideAbbey = Zone:new(wp(3415, 3149, 0), wp(3454, 3178, 0))

---@class OnePiercingNote: QuestHelper
local OnePiercingNote = QuestHelper:new("One Piercing Note", "ONE_PIERCING_NOTE")

---@param substring string
---@return DialogRequirement
local function dialogMessage(substring) return DialogRequirement:message(substring, true, true) end

---@param substring string
---@return DialogRequirement
local function dialogNew(substring) return DialogRequirement:new(substring, true, true) end

---@param keyName string
---@return string
local function createSavedKey(keyName) return "Clue-" .. keyName end

function OnePiercingNote:setupRequirements()
  -- Quest Requirements
  self.cabbage = ItemRequirement:new("Cabbage", id.Obj.CABBAGE, 1):setObtainableDuringQuest(true)
  --2 keys, 2 cloth fragments, notebook, letters, and 4 robe pieces, one space for cabbage)
  self.freeInvSlots = FreeInventoryRequirement:new(11)
  self.itemReqs = { self.cabbage, self.freeInvSlots }

  -- Item Requirements that are obtained through the quest
  self.annasCellKey = ItemRequirement:new("Sister Anna's cell key", id.Obj.OPN_KEY_ANNA)
  self.clothFragmentDormitory = ItemRequirement:new("Cloth fragment", id.Obj.OPN_CLOTH_FRAGMENT_2)
  self.elenasCellKey = ItemRequirement:new("Sister Elena's cell key", id.Obj.OPN_KEY_ELENA)
  self.letters = ItemRequirement:new("Letters", id.Obj.OPN_LETTERS)
  self.citharedeRobeHead = ItemRequirement:new("Citharede hood", id.Obj.OPN_CITHAREDE_ROBE_HEAD)
  self.citharedeRobeLegs = ItemRequirement:new("Citharede robe bottom", id.Obj.OPN_CITHAREDE_ROBE_LEGS)
  self.citharedeRobeTop = ItemRequirement:new("Citharede robe top", id.Obj.OPN_CITHAREDE_ROBE_BODY)
  self.citharedeSymbol = ItemRequirement:new("Citharede symbol", id.Obj.OPN_CITHAREDE_SYMBOL)

  -- The few VARs we can use
  self.isClockOpen = WidgetRequirement:new("interface", id.Interface.OPN_CLOCK, true, false)
  self.isFirstClockPuzzleStarted = VarRequirement:new("OPN_DEBORA_CLOCK_PROGRESS", 1, "==", "VarPlayer")
  self.isFirstClockPuzzleComplete = VarRequirement:new("OPN_DEBORA_CLOCK_PROGRESS", 3, "==", "VarPlayer")
  self.isClockTimeSet = VarRequirement:new("OPN_CLOCK_TIME", 0, ">", "VarPlayer")
  self.isSecondClockPuzzleStarted = VarRequirement:new("OPN_CLOCK_MULTILOC_STATE", 2, "==", "VarPlayer")
  self.dancedWithCatherina = VarRequirement:new("OPN_CHOICE_DANCED_WITH_CATHERINA", 1, "==", "VarPlayer")
  self.completedChasingKiller = VarRequirement:new("OPN_CHASE_STAGE", 3, "==", "VarPlayer")

  self.abbeyGateIsClosed = LocRequirement:new(nil, id.Loc.OPN_CLOISTER_ABBEY_GATE_ARCH_CLOSED)
  self.firstFloorClocktowerStairsVisible = LocRequirement:new(nil, id.Loc.OPN_CLOCK_TOWER_STAIRS_LVL1)
  self.secondFloorClocktowerStairsVisible = LocRequirement:new(nil, id.Loc.OPN_CLOCK_TOWER_STAIRS_LVL2)
  self.robeCabinetClosed = LocRequirement:new(nil, id.Loc.OPN_PROP_WARDROBE)

  self.isDialogOpen =
    Logic.OR(DialogRequirement:active(true, false), WidgetRequirement:new("static", DialogRequirement.MESSAGE_IDS, true, false))
  -- Chat requirements from finding clues (since the vars are hidden and don't update on the varp)
  -- This is an unreliable way of doing things, because the chat can be shown, the user click away, and the requirement gets met but the game will not have actually processed the clue
  self.brokenGlassClue = self:remember(createSavedKey("BrokenGlass"), dialogMessage("window is broken"))
  self.clothFragmentCellClue = self:remember(createSavedKey("ClothFragmentCell"), dialogMessage("fragment of cloth under the bed"))

  self.firstBodyFaceClue = self:remember(createSavedKey("FirstBodyFace"), dialogMessage("face has been horribly mutilated"))
  self.firstBodyFeetClue = self:remember(createSavedKey("FirstBodyFeet"), dialogMessage("feet have been heavily mutilated"))
  self.firstBodyHeadWoundClue =
    self:remember(createSavedKey("FirstBodyHeadWound"), dialogMessage("back of the head you find a blunt force wound"))
  self.firstBodyStabWoundClue = self:remember(createSavedKey("FirstBodyStabWound"), dialogMessage("row of three deep stab wounds"))

  self.secondBodyLocationClue =
    self:remember(createSavedKey("SecondBodyLocation"), dialogMessage("victim was murdered close to the reliquary, and the body moved"))
  self.secondBodyFaceClue = self:remember(createSavedKey("SecondBodyFace"), dialogMessage("the face is intact"))
  self.secondBodyFeetClue =
    self:remember(createSavedKey("SecondBodyFeet"), dialogMessage("feet have several deep scratch marks, but are not as heavily"))
  self.secondBodyHeadWoundClue = self:remember(
    createSavedKey("SecondBodyHeadWound"),
    dialogMessage("a glancing blow, as if the killer had attempted to knock the victim out")
  )
  self.secondBodyStabWoundClue =
    self:remember(createSavedKey("SecondBodyStabWound"), dialogMessage("several bloody stab wounds in her torso"))
  self.secondBodyClawsClue = self:remember(createSavedKey("SecondBodyClaws"), dialogMessage("cuts on the body's arms and hands"))

  self.secondBodyRobeCabinetClue =
    self:remember(createSavedKey("SecondBodyRobeCabinet"), dialogMessage("someone was hiding in the cabinet recently"))

  self.valerioFirstSuspectSongClue = self:remember(createSavedKey("ValerioSong"), dialogNew("a song about someone I knew, a long time ago"))
  self.valerioFirstSuspectHistoryClue = self:remember(createSavedKey("ValerioHistory"), dialogNew("knew her before she joined the abbey"))
  self.valerioFirstSuspectAlibiClue = self:remember(createSavedKey("ValerioAlibi"), dialogNew("yesterday evening I was in Al Kharid"))

  self.elenaAlibiClue = self:remember(createSavedKey("ElenaAlibi"), dialogNew("I was here, in the kitchen"))
  self.elenaFoodStolenClue =
    self:remember(createSavedKey("ElenaFoodStolen"), dialogNew("think someone's been stealing food from the cellar"))
  self.elenaDislikeAnnaClue = self:remember(createSavedKey("ElenaDislikeAnna"), dialogNew("Sister Anna never got to become abbess"))
  self.elenaLoveLettersClue = self:remember(
    createSavedKey("ElenaLetters"),
    dialogMessage("secret passage in the kitchen that Sister Elena used to smuggle her lover")
  )

  self.ceciliaFirstSuspectHymnClue = self:remember(createSavedKey("CeciliaHymn"), dialogNew("a hymn to Saint Elspeth"))
  self.ceciliaFirstSuspectAlibiClue =
    self:remember(createSavedKey("CeciliaAlibi"), dialogNew("I stayed in here after Vespers, to rehearse"))
  self.ceciliaFirstSuspectRipperClue =
    self:remember(createSavedKey("CeciliaRipper"), dialogNew("group of holy women found them and built this abbey"))
  self.ceciliaDetailsClue = self:remember(createSavedKey("CeciliaDetails"), dialogNew("Okay, from the top. Look at me"))

  self.catherinaFirstSuspectAlibiClue =
    self:remember(createSavedKey("CatherinaAlibi"), dialogNew("still learning how to illuminate the text"))
  self.catherinaFirstSuspectApplicantClue =
    self:remember(createSavedKey("CatherinaApplicant"), dialogNew("applicants realise the life isn't for them and leave"))

  self.deboraClockSolved = self:remember(createSavedKey("DeboraClockSolved"), dialogNew("I'm terribly sorry"))
  self.deboraRetirementClue =
    self:remember(createSavedKey("DeboraRetirement"), dialogNew("it seems that wasn't Saradomin's plan, so he's taken her away"))
  self.deboraAlibiClue = self:remember(createSavedKey("DeboraAlibi"), dialogNew("a clock-maker before I joined the abbey"))

  self.secretPassageClue =
    self:remember(createSavedKey("SecretPassage"), dialogMessage("looks like the sacks have been disturbed recently"))
  self.valerioAffairClue =
    self:remember(createSavedKey("ValerioAffair"), dialogNew("anything I can do to help bring this killer to justice, let me know"))

  self.skillReqs = {} -- No skill requirements
end

function OnePiercingNote:setupZones()
  self.inFirstFloorQuestArea = ZoneRequirement:new(QuestArea)
  self.inAnnasCell = ZoneRequirement:new(AnnasCell)
  self.inDormitoryRoom = ZoneRequirement:new(DormitoryRoom)
  self.inFirstFloorClockTower = ZoneRequirement:new(FirstFloorClockTower)
  self.inSecondFloorClockTower = ZoneRequirement:new(SecondFloorClockTower)
  self.inThirdFloorClockTower = ZoneRequirement:new(ThirdFloorClockTower)
  self.inCellar = ZoneRequirement:new(Cellar)
  self.inElenasCell = ZoneRequirement:new(ElenasCell)
  self.atWinchLevel = ZoneRequirement:new(WinchLevel)
  self.inTopOfClocktower = ZoneRequirement:new(TopOfClocktower)
  self.inAbbey = ZoneRequirement:new(InsideAbbey)
end

function OnePiercingNote:setupSteps()
  -- Murder Mystery section
  self.talkToSisterCatherina =
    NpcStep:new(self, "Talk to Sister Catherina east of Al Kharid and the Desert strykewyrms.", CatherinaOutsideNpc, wp(3405, 3165, 0))
      :addDialogStep("Yes! I've come to answer your prayers!", "Yes, I'll help you.", "Accept Quest")
  self.talkToAbbessBenita = NpcStep:new(self, "Talk to Abbess Benita in her room at the center of the abbey.", BenitaNpc, wp(3424, 3178, 0))
    :addDialogStep("What can I do to help?", "Of course.")
  self.getKeyBackFromBenita = NpcStep:new(self, "Return to Abbess Benita to get Anna's cell key.", BenitaNpc, wp(3424, 3178, 0))
    :setVisibleWhen(Logic.AND(Logic.NOT(self.annasCellKey), VarRequirement:new("OPN_QUEST", 20, ">=", "VarPlayer")))
    :addDialogStep("I need the key to Sister Anna's cell.")

  self.openAnnasCellDoor =
    LocStep:new(self, "Open the door to Sister Anna's cell.", id.Loc.OPN_DOOR_ANNA, wp(3440, 3154, 0), self.annasCellKey)
  self.inspectAnnaCellBed = LocStep:new(self, "Inspect Anna's bed.", id.Loc.OPN_CELL_ANNA_BED, wp(3439, 3149, 0))
  self.inspectAnnaCellWindow = LocStep:new(self, "Inspect Anna's window.", GlassWindow, wp(3440, 3148, 0))
  self.gatherAnnasCellClues = ConditionalStep:new(self, self.openAnnasCellDoor)
    :addStep(Logic.AND(self.inAnnasCell, Logic.NOT(self.brokenGlassClue)), self.inspectAnnaCellWindow)
    :addStep(Logic.AND(self.inAnnasCell, Logic.NOT(self.clothFragmentCellClue)), self.inspectAnnaCellBed)

  self.gatherDormitoryClues = LocStep:new(
    self,
    "Inspect the bed in the northwest corner of the Abbey, west of Abbess Benita, for another cloth fragment.",
    id.Loc.OPN_DORMITORY_BED_WITH_CLUE,
    wp(3415, 3174, 0)
  )
  self.openInfirmaryCellDoor =
    LocStep:new(self, "Open the door to the infirmary", id.Loc.OPN_CLOISTER_INTERIOR_WALL_ARCH_TOP_VAR1_DOOR_CLOSED, wp(3417, 3155, 0))
  self.infirmaryDoorIsOpen = LocRequirement:new(nil, id.Loc.OPN_CLOISTER_INTERIOR_WALL_ARCH_TOP_VAR1_DOOR_OPEN)
  self.inspectInfirmaryBedWithBody = LocStep:new(self, "Inspect the body in the infirmary.", InfirmaryBedWithBody, wp(3417, 3149, 0))

  self.gatherValerioClues =
    NpcStep:new(self, "Talk to Valerio outside the abbey and go through the highlighted options.", ValerioNpc, wp(3400, 3149, 0))
      :addDialogStepWithExclusion("What were you singing about?", self.valerioFirstSuspectSongClue)
      :addDialogStepWithExclusion("You were singing about Sister Anna, weren't you?", self.valerioFirstSuspectHistoryClue)
      :addDialogStepWithExclusion(Chat.Line.VespersAndCompline, self.valerioFirstSuspectAlibiClue)
      :addDialogStep(Chat.Line.CantTellYouSorry)

  self.gatherElenaClues = NpcStep:new(
    self,
    "Talk to Sister Elena in the kitchen, and go through all the highlighted chat options.",
    { id.NPC.OPN_ELENA_APPEARANCE, id.NPC.OPN_ELENA_IN_KITCHEN },
    wp(3429, 3176, 0)
  )
    :addDialogStepWithExclusion(Chat.Line.VespersAndCompline, self.elenaAlibiClue)
    :addDialogStepWithExclusion(Chat.Line.OpinionOnSisterAnna, self.elenaDislikeAnnaClue)

  self.gatherCeciliaClues = NpcStep:new(
    self,
    "Talk to Sister Cecilia in the chapel, and go through all the highlighted chat options.",
    CeciliaConductingNpc,
    wp(3444, 3167, 0)
  )
    :addDialogStepWithExclusion(
      Chat.Line.VespersAndCompline,
      Logic.OR(
        self.ceciliaFirstSuspectAlibiClue,
        WidgetTextRequirement:new("interface", id.Interface.CHOICE_V2, { "are you cooking" }, true, false)
      )
    )
    :addDialogStepWithExclusion("What are you rehearsing?", self.ceciliaFirstSuspectHymnClue)
    :addDialogStepWithExclusion("Back to my other questions...", Logic.NOT(self.ceciliaFirstSuspectRipperClue))
    :addDialogStep("No - could you tell me?", "Go on.")

  self.gatherCatherinaClues = NpcStep:new(
    self,
    "Talk to Sister Catherina in the chapel, and go through all the highlighted chat options.",
    id.NPC.OPN_CATHERINA_IN_ORATORY,
    wp(3448, 3159, 0)
  )
    :addDialogStepWithExclusion(Chat.Line.VespersAndCompline, self.catherinaFirstSuspectAlibiClue)
    :addDialogStepWithExclusion(Chat.Line.OpinionOnSisterAnna, self.catherinaFirstSuspectApplicantClue)
    :addDialogStep("I'd like that.", "What other applicant?", Chat.Line.CantTellYouSorry)

  self.climbUpFirstFloorClocktowerStairs =
    LocStep:new(self, "Go up the stairs in the northeast corner of the abbey.", id.Loc.OPN_CLOCK_TOWER_STAIRS_LVL1, wp(3446, 3174, 0))
  self.climbUpSecondFloorClocktowerStairs =
    LocStep:new(self, "Go up the stairs again.", id.Loc.OPN_CLOCK_TOWER_STAIRS_LVL2, wp(3449, 3177, 1))
  self.questionFeet = NpcStep:new(self, "Talk to Feet on the 3rd floor of the clocktower.", DeboraAsFeetNpc, wp(3446, 3176, 2))
    :addDialogStep(Chat.Line.VespersAndCompline)
  self.operateClockMechanism = LocStep:new(self, "Operate the clock mechanism.", id.Loc.OPN_CLOCK_MECHANISM_CLICKZONE, wp(3446, 3174, 2))
  self.setClockTowerHandsTo12 = PuzzleWrapperStep:new(
    self,
    WidgetStep:new(self, "Click the highlighted button to set the hands to 12.", id.Component.OPN_CLOCK__BUTTON_CLOCKWISE, "static")
      :setBoxLayer("OPN_CLOCK__GOLD_WINDOW_NO_TITLE_LAYER"),
    "Operate the clock mechanism and move the clock hands to solve the puzzle."
  )
  self.questionSisterDeboraAfterPuzzle = NpcStep:new(
    self,
    "Talk to Sister Debora on the 3rd floor of the clocktower, and go through all the highlighted chat options.",
    DeboraNpc,
    wp(3446, 3177, 2)
  )
    :addDialogStepWithExclusion(Chat.Line.OpinionOnSisterAnna, self.deboraRetirementClue)
    :addDialogStepWithExclusion(Chat.Line.VespersAndCompline, self.deboraAlibiClue)

  self.continueDialogWithFeet = DetailedStep:new(self, "Continue the dialog with Feet.")
  self.gatherDeboraClues = ConditionalStep:new(self, self.continueDialogWithFeet)
    :addStep(
      Logic.AND(
        self.inThirdFloorClockTower,
        self.isFirstClockPuzzleStarted,
        Logic.NOT(self.isClockOpen),
        Logic.AND(Logic.NOT(self.deboraClockSolved), Logic.NOR(self.isDialogOpen, self.isFirstClockPuzzleComplete))
      ),
      self.operateClockMechanism
    )
    :addStep(Logic.AND(self.isClockTimeSet, Logic.NOT(self.isFirstClockPuzzleComplete)), self.setClockTowerHandsTo12)
    :addStep(self.deboraClockSolved, self.questionSisterDeboraAfterPuzzle)
    :addStep(Logic.AND(self.firstFloorClocktowerStairsVisible, self.inFirstFloorQuestArea), self.climbUpFirstFloorClocktowerStairs)
    :addStep(Logic.AND(self.secondFloorClocktowerStairsVisible, self.inSecondFloorClockTower), self.climbUpSecondFloorClocktowerStairs)
    :addStep(Logic.NOT(self.isFirstClockPuzzleStarted), self.questionFeet)

  self.accuseFirstSuspect = NpcStep:new(self, "Return to Abbess Benita and choose to accuse any suspect.", BenitaNpc, wp(3424, 3178, 0))
    :addDialogStep(
      "I've finished investigating for now.",
      "The Ripper",
      "Valerio.",
      "Elena",
      "(More...)",
      "Isabella",
      "You!",
      "Anna",
      " Catherina.",
      "Cecilia",
      "Debora",
      "don't know"
    )
  self.climbDownThirdFloorClocktowerStairs =
    LocStep:new(self, "Go down the stairs.", id.Loc.OPN_CLOCK_TOWER_STAIRS_LVL3_CLICKZONE, wp(3448, 3179, 2))
  self.climbDownSecondFloorClocktowerStairs =
    LocStep:new(self, "Go down the stairs.", id.Loc.OPN_CLOCK_TOWER_STAIRS_LVL2_DOWN, wp(3448, 3174, 1))

  self.returnToAccuseFirstSuspect = ConditionalStep:new(self, self.accuseFirstSuspect, "Return to accuse the first suspect.")
    :addStep(self.inThirdFloorClockTower, self.climbDownThirdFloorClocktowerStairs)
    :addStep(self.inSecondFloorClockTower, self.climbDownSecondFloorClocktowerStairs)

  -- Technically, these steps can occur in any order. These are ordered based on the order from rs.wiki
  self.gatherCluesForFirstSuspect = ConditionalStep:new(self, self.returnToAccuseFirstSuspect)
    :addStep(
      Logic.AND(Logic.NOR(self.brokenGlassClue, self.clothFragmentCellClue), Logic.NOT(self.annasCellKey)),
      self.getKeyBackFromBenita
    )
    :addStep(Logic.AND(self.annasCellKey, Logic.NAND(self.brokenGlassClue, self.clothFragmentCellClue)), self.gatherAnnasCellClues)
    :addStep(Logic.NOT(self.clothFragmentDormitory), self.gatherDormitoryClues)
    :addStep(
      Logic.NAND(self.firstBodyFaceClue, self.firstBodyFeetClue, self.firstBodyHeadWoundClue, self.firstBodyStabWoundClue),
      self.inspectInfirmaryBedWithBody
    )
    :addStep(
      Logic.NAND(self.valerioFirstSuspectAlibiClue, self.valerioFirstSuspectHistoryClue, self.valerioFirstSuspectSongClue),
      self.gatherValerioClues
    )
    :addStep(Logic.NAND(self.elenaAlibiClue, self.elenaDislikeAnnaClue, self.elenaFoodStolenClue), self.gatherElenaClues)
    :addStep(
      Logic.NAND(self.ceciliaFirstSuspectAlibiClue, self.ceciliaFirstSuspectHymnClue, self.ceciliaFirstSuspectRipperClue),
      self.gatherCeciliaClues
    )
    :addStep(Logic.NAND(self.catherinaFirstSuspectAlibiClue, self.catherinaFirstSuspectApplicantClue), self.gatherCatherinaClues)
    :addStep(Logic.NAND(self.deboraAlibiClue, self.deboraRetirementClue), self.gatherDeboraClues)

  -- A Development section
  self.enterTheCellar = LocStep:new(self, "Climb down the stairs to enter the cellar.", id.Loc.OPN_BASEMENT_STAIRS, wp(3452, 3171, 0))
  self.cellarDialog = Step:new(self, "Complete the dialog in the cellar to continue.")
  self.completeCellarDialog = ConditionalStep:new(self, self.enterTheCellar):addStep(self.inCellar, self.cellarDialog)
  self.investigateSecondBody = LocStep:new(self, "Investigate the body.", id.Loc.OPN_BODY_2, wp(3489, 9570, 0))
  self.investigateBloodstains = LocStep:new(self, "Investigate the bloodstains.", id.Loc.OPN_BASEMENT_WINE_SPILL_LARGE, wp(3488, 9566, 0))
  self.openRobeCabinet = LocStep:new(self, "Open the robe cabinet.", id.Loc.OPN_PROP_WARDROBE, wp(3488, 9565, 0))
  self.searchRobeCabinet = LocStep:new(self, "Search the robe cabinet.", RobeCabinetOpen, wp(3488, 9565, 0))
  self.getRobeCabinetClue = ConditionalStep:new(self, self.searchRobeCabinet):addStep(self.robeCabinetClosed, self.openRobeCabinet)
  self.goUpCellarStairs =
    LocStep:new(self, "Go back up the cellar stairs.", { id.Loc.OPN_BASEMENT_STAIRS, id.Loc.OPN_BASEMENT_STAIRS_5X1 }, wp(3490, 9573, 0))
  self.getCellKeyFromAbbessBenita = NpcStep:new(self, "Return to Abbess Benita for Elena's cell key.", BenitaNpc, wp(3424, 3178, 0))
    :addDialogStep("I need the key to Sister Elena's cell.")
  self.searchSack = LocStep:new(self, "Search the sack in the kitchen.", id.Loc.OPN_PROP_SACK_SMALL, wp(3428, 3178, 0))
  self.openElenasCellDoor =
    LocStep:new(self, "Open the door to Elena's cell.", id.Loc.OPN_DOOR_ELENA, wp(3446, 3154, 0), self.elenasCellKey)
  self.inspectElenasBed = LocStep:new(self, "Inspect Elena's bed.", id.Loc.OPN_CELL_ELENA_BED, wp(3447, 3149, 0))
  self.readLetters = DetailedStep:new(self, "Read the letters", nil, self.letters:copy():setHighlightInInventory(true))
  self.searchElenasCell = ConditionalStep:new(self, self.openElenasCellDoor, "Open the door to Elena's cell.")
    :addStep(self.inElenasCell, self.inspectElenasBed)
  self.questionValerioAboutAffair = NpcStep:new(self, "Talk to Valerio about Sister Elena's death.", ValerioNpc, wp(3400, 3149, 0))
    :addDialogStep("Were you having an affair with Sister Elena?", "Sister Elena is dead.", "I'll let you know.")
  self.talkToSisterCecilia = NpcStep:new(self, "Talk to Sister Cecilia in the chapel for a clue.", CeciliaShockedNpc, wp(3444, 3159, 0))
    :addDialogStep("Can you tell me exactly what happened?")

  self.talkToAbbessBenita2 = NpcStep:new(self, "Return to Abbess Benita and blame anyone or nobody.", BenitaNpc, wp(3424, 3178, 0))
    :addDialogStep(
      "I've finished investigating for now.",
      "The Ripper demon",
      "Valerio",
      "Sister Elena",
      "(More...)",
      "Isabella",
      "You killed them both!",
      "Sister Anna",
      "Sister Catherina",
      "Sister Cecilia",
      "Sister Debora",
      "I don't know who"
    )

  self.talkToSisterCatherinaDancing =
    NpcStep:new(self, "Talk to Sister Catherina, who is dancing outside near Valerio.", CatherinaDancingNpc, wp(3399, 3152, 0))
      :addDialogStep("Alright, let's dance!")
  self.talkToSisterCatherinaDancingAgain = NpcStep:new(self, "Talk to Sister Catherina again.", CatherinaDancingNpc, wp(3399, 3152, 0))
    :addDialogStep("Abbess Benita asked me to bring you back to the abbey.")
  self.talkToCatherinaOutside = ConditionalStep:new(self, self.talkToSisterCatherinaDancing)
    :addStep(self.dancedWithCatherina, self.talkToSisterCatherinaDancingAgain)
  self.watchCutscene = Step:new(self, "Watch the cutscene or hit 'ESC' key to skip the scenes."):setAllowInCutscene()
  self.climbNearbyLadder = LocStep:new(self, "Climb the nearby ladder.", id.Loc.OPN_PORTCULLIS_LADDER, wp(3415, 3160, 0))
  self.operateWinch = LocStep:new(self, "Operate the winch", id.Loc.OPN_PORTCULLIS_WINCH, wp(3415, 3158, 1))
  self.climbBackDown = LocStep:new(self, "Climb back down the ladder.", id.Loc.OPN_PORTCULLIS_LADDER_DOWN, wp(3415, 3160, 1))
  self.talkToValerioByBody = NpcStep:new(self, "Talk to Valerio near the body.", id.NPC.OPN_VALERIO_BY_BODY, wp(3410, 3165, 0))

  self.openPortcullis = ConditionalStep:new(self, self.climbBackDown)
    :addStep(Logic.AND(LocRequirement:new(nil, id.Loc.OPN_PORTCULLIS_LADDER), Logic.NOT(self.atWinchLevel)), self.climbNearbyLadder)
    :addStep(Logic.AND(self.atWinchLevel, self.abbeyGateIsClosed), self.operateWinch)

  self.openPortcullisIfCutsceneNotSkipped = ConditionalStep:new(self, self.climbBackDown)
    :addStep(Logic.OR(self.atWinchLevel, Logic.AND(self.abbeyGateIsClosed, self.inAbbey)), self.openPortcullis)
    :addStep(Logic.NOT(self.atWinchLevel), self.talkToValerioByBody)

  self.gatherCluesForSecondSuspect = ConditionalStep:new(self, self.talkToAbbessBenita2)
    :addStep(Logic.NOT(self.secondBodyLocationClue), self.investigateBloodstains)
    :addStep(
      Logic.NAND(
        self.secondBodyStabWoundClue,
        self.secondBodyClawsClue,
        self.secondBodyFaceClue,
        self.secondBodyFeetClue,
        self.secondBodyHeadWoundClue
      ),
      self.investigateSecondBody
    )
    :addStep(Logic.NOT(self.secondBodyRobeCabinetClue), self.getRobeCabinetClue)
    :addStep(Logic.AND(Logic.NOT(self.elenasCellKey), self.inCellar), self.goUpCellarStairs)
    :addStep(Logic.NOT(self.elenasCellKey), self.getCellKeyFromAbbessBenita)
    :addStep(Logic.NOT(self.secretPassageClue), self.searchSack)
    :addStep(Logic.AND(self.elenasCellKey, Logic.NOT(self.letters)), self.searchElenasCell)
    :addStep(Logic.AND(self.letters, Logic.NOT(self.elenaLoveLettersClue)), self.readLetters)
    :addStep(Logic.NOT(self.valerioAffairClue), self.questionValerioAboutAffair)
    :addStep(Logic.NOT(self.ceciliaDetailsClue), self.talkToSisterCecilia)

  self.talkToAbbessBenita3 = NpcStep:new(self, "Return to Abbess Benita and discuss setting a trap.", BenitaNpc, wp(3424, 3178, 0))
    :addDialogStep("I don't know who did it.", "We should lay a trap.", "A new victim.", "They were all associated with Valerio.")
    :addDialogStepWithExclusion(
      "(More...)",
      WidgetTextRequirement:new("interface", { id.Interface.CHOICE_V2 }, { "I don't know" }, true, false)
    )

  -- Catching the Killer section
  self.pickCabbage = LocStep:new(self, "Pick a cabbage", id.Loc.OPN_PROP_CABBAGE, wp(3431, 3164, 0)):allowMultipleHighlights(false)
  self.enterTheCellar2 = self.enterTheCellar:copy()
  self.moveCandelabrum = LocStep:new(self, "Move the candelabrum", id.Loc.OPN_SISTERCABBAGE_CANDLESTAND_MOVEABLE, wp(3496, 9568, 0))

  self.prepareTheCellar = ConditionalStep:new(self, self.pickCabbage)
    :addStep(Logic.AND(self.cabbage, Logic.NOT(self.inCellar)), self.enterTheCellar2)
    :addStep(self.inCellar, self.moveCandelabrum)

  self.placeCabbageOnCandelabrum = LocStep:new(
    self,
    "Use the cabbage on the candelabrum",
    id.Loc.OPN_SISTERCABBAGE_CANDLESTAND_MOVED,
    wp(3493, 9565, 0),
    self.cabbage:copy():setHighlightInInventory(true)
  )
  self.goUpCellarStairs2 = self.goUpCellarStairs:copy()
  self.getCabbageFromAbbey = ConditionalStep:new(self, self.enterTheCellar2)
    :addStep(self.inCellar, self.goUpCellarStairs2)
    :addStep(Logic.NOT(self.cabbage), self.pickCabbage)

  self.cabbageTheCandelabrum = ConditionalStep:new(self, self.placeCabbageOnCandelabrum)
    :addStep(Logic.NAND(self.cabbage, self.inCellar), self.getCabbageFromAbbey)
  self.openRobeCabinet2 = self.openRobeCabinet:copy()
  self.searchRobeCabinet2 = self.searchRobeCabinet:copy()
  self.useRobesOnCabbagedCandelabrum = LocStep:new(
    self,
    "Use the robes on the cabbage-on-candelabrum",
    id.Loc.OPN_SISTERCABBAGE_CANDLESTAND_CABBAGE,
    wp(3493, 9565, 0),
    self.citharedeRobeHead:copy():setHighlightInInventory(true),
    self.citharedeRobeLegs:copy():setHighlightInInventory(true),
    self.citharedeRobeTop:copy():setHighlightInInventory(true),
    self.citharedeSymbol:copy():setHighlightInInventory(true)
  )

  self.createCabbageDoppelganger = ConditionalStep:new(self, self.useRobesOnCabbagedCandelabrum)
    :addStep(Logic.NOT(self.inCellar), self.enterTheCellar2)
    :addStep(
      Logic.AND(
        self.robeCabinetClosed,
        Logic.NAND(self.citharedeRobeHead, self.citharedeRobeLegs, self.citharedeRobeTop, self.citharedeSymbol)
      ),
      self.openRobeCabinet2
    )
    :addStep(
      Logic.NAND(self.citharedeRobeHead, self.citharedeRobeLegs, self.citharedeRobeTop, self.citharedeSymbol),
      self.searchRobeCabinet2
    )
  self.openRobeCabinet3 = self.openRobeCabinet:copy()
  self.chooseToHideInCabinet =
    self.searchRobeCabinet:copy():setText("Hide in the robe cabinet."):addDialogStep("Hide in the robe cabinet and wait.")
  self.hideInRobeCabinet = ConditionalStep:new(self, self.chooseToHideInCabinet, "Hide in the robe cabinet.")
    :addStep(self.robeCabinetClosed, self.openRobeCabinet3)
  self.watchCutscene2 = self.watchCutscene:copy()
  self.knockoutKiller = NpcStep:new(self, "Knock-out The Killer", id.NPC.OPN_KILLER_BASEMENT, wp(3492, 9565, 0))
  self.climbUpCellarStairs2 = self.goUpCellarStairs:copy()
  self.chaseKillerStage1 = NpcStep:new(self, "Chase The Killer to the courtyard.", id.NPC.OPN_KILLER_CHASE, wp(3416, 3164, 0))
  self.chaseKillerStage2 = NpcStep:new(self, "Chase The Killer back to the chapel.", id.NPC.OPN_KILLER_CHASE, wp(3441, 3163, 0))
  self.climbUpFirstFloorClocktowerStairs2 = self.climbUpFirstFloorClocktowerStairs:copy()
  self.climbUpSecondFloorClocktowerStairs2 = self.climbUpSecondFloorClocktowerStairs:copy()
  self.climbUpThirdFloorClocktowerStairs =
    LocStep:new(self, "Climb the stairs to the top of the clocktower.", id.Loc.OPN_CLOCK_TOWER_STAIRS_LVL3_UP_CLICKZONE, wp(3451, 3175, 2))
  self.chaseTheKiller = ConditionalStep:new(self, self.climbUpCellarStairs2)
    :addStep(VarRequirement:new("OPN_CHASE_STAGE", 1, "==", "VarPlayer"), self.chaseKillerStage1)
    :addStep(VarRequirement:new("OPN_CHASE_STAGE", 2, "==", "VarPlayer"), self.chaseKillerStage2)
    :addStep(self.completedChasingKiller, self.climbUpFirstFloorClocktowerStairs2)
  self.climbDownTopOfClocktowerStairs =
    LocStep:new(self, "Climb down the clocktower stairs.", id.Loc.OPN_CLOCK_TOWER_STAIRS_LVL4_DOWN, wp(3448, 3179, 3))
  self.talkToTheKiller = NpcStep:new(self, "Talk to the Killer.", id.NPC.OPN_KILLER_WITH_HOSTAGE, wp(3450, 3178, 3))
    :addDialogStep("Who are you?", "Sister Anna? But you're dead!")
  self.confrontTheKiller = ConditionalStep:new(self, self.talkToTheKiller)
    :addStep(Logic.AND(self.completedChasingKiller, self.inFirstFloorQuestArea), self.climbUpFirstFloorClocktowerStairs2)
    :addStep(Logic.AND(self.completedChasingKiller, self.inSecondFloorClockTower), self.climbUpSecondFloorClocktowerStairs2)
    :addStep(Logic.AND(self.completedChasingKiller, self.inThirdFloorClockTower), self.climbUpThirdFloorClocktowerStairs)
  self.climbUpFirstFloorClocktowerStairs3 = self.climbUpFirstFloorClocktowerStairs:copy():setText("Climb back up the clocktower stairs.")
  self.climbUpSecondFloorClocktowerStairs3 = self.climbUpSecondFloorClocktowerStairs:copy()
  self.operateClockMechanismAgain = self.operateClockMechanism:copy()
  self.setClockTowerHandsTo12Again = self.setClockTowerHandsTo12:copy()
  self.solveClockPuzzleAgain = ConditionalStep:new(self, self.setClockTowerHandsTo12Again)
    :addStep(self.inTopOfClocktower, self.climbDownTopOfClocktowerStairs)
    :addStep(self.inFirstFloorQuestArea, self.climbUpFirstFloorClocktowerStairs3)
    :addStep(self.inSecondFloorClockTower, self.climbUpSecondFloorClocktowerStairs3)
    :addStep(
      Logic.AND(self.inThirdFloorClockTower, self.isSecondClockPuzzleStarted, Logic.NOT(self.isClockOpen)),
      self.operateClockMechanismAgain
    )

  self.climbUpThirdFloorClocktowerStairs2 = self.climbUpThirdFloorClocktowerStairs:copy():setText("Go up the clocktower stairs.")
  self.talkToTheKillerAgain = NpcStep:new(self, "Talk to the Killer.", id.NPC.OPN_KILLER_WITH_HOSTAGE, wp(3450, 3178, 3))
    :addDialogStep("Listen - is that the bell ringing?")
  self.goUpClocktowerAndTalkToTheKiller = ConditionalStep
    :new(self, self.climbUpThirdFloorClocktowerStairs2, "Climb up the clocktower stairs.")
    :addStep(NPCRequirement:new("Talk to The Killer", id.NPC.OPN_KILLER_WITH_HOSTAGE), self.talkToTheKillerAgain)
  self.talkToSisterDebora = NpcStep:new(self, "Talk to Sister Debora.", id.NPC.OPN_DEBORA_FREED, wp(3450, 3177, 3))
    :addDialogStep("What should we do with Sister Anna?")
  self.watchCutscene3 = self.watchCutscene:copy()
  self.talkToSisterAnna = NpcStep:new(self, "Talk to Sister Anna, and choose any option.", id.NPC.OPN_KILLER_DEFEATED, wp(3450, 3178, 3))
    :addDialogStep("Alright. Take a moment.", "No. You die now.", "I don't want to kill you.")
  self.talkToSisterAnnaWithCutscene =
    ConditionalStep:new(self, self.watchCutscene3)
      :addStep(NPCRequirement:new("Sister Anna defeated", id.NPC.OPN_KILLER_DEFEATED), self.talkToSisterAnna)
  self.talkToAbbessBenita4 = self.talkToAbbessBenita:copy():setText("Talk to Abbess Benita and choose either option."):addDialogStep(
    "It was Sister Anna.",
    "It was the Ripper demon.",
    "She was taking her religion",
    "She was insane",
    "she was possessed"
  )

  self.questComplete = Step:new(self, "Quest complete!")
end

function OnePiercingNote:loadSteps()
  local steps = {}
  steps[0] = self.talkToSisterCatherina
  steps[10] = self.talkToAbbessBenita
  steps[20] = self.gatherCluesForFirstSuspect
  steps[30] = self.completeCellarDialog
  steps[31] = self.completeCellarDialog
  steps[40] = self.gatherCluesForSecondSuspect
  steps[50] = self.talkToCatherinaOutside
  steps[60] = self.watchCutscene
  steps[61] = self.openPortcullisIfCutsceneNotSkipped
  steps[70] = self.talkToAbbessBenita3
  steps[71] = self.prepareTheCellar
  steps[72] = self.cabbageTheCandelabrum
  steps[73] = self.createCabbageDoppelganger
  steps[74] = self.hideInRobeCabinet
  steps[80] = self.watchCutscene2
  steps[81] = self.knockoutKiller
  steps[82] = self.chaseTheKiller
  steps[83] = self.confrontTheKiller
  steps[84] = self.solveClockPuzzleAgain
  steps[85] = self.goUpClocktowerAndTalkToTheKiller
  steps[90] = self.talkToSisterDebora
  steps[91] = self.talkToSisterAnna
  steps[92] = self.talkToAbbessBenita4
  steps[95] = self.questComplete
  return steps
end

function OnePiercingNote:getCombatRequirements() return {} end

function OnePiercingNote:getRequiredItems() return self.itemReqs end

function OnePiercingNote:getSkillRequirements() return self.skillReqs end

function OnePiercingNote:getSections()
  return {
    Section:new("Murder Mystery", {
      self.talkToSisterCatherina,
      self.talkToAbbessBenita,
      self.getKeyBackFromBenita,
      self.openAnnasCellDoor,
      self.inspectAnnaCellWindow,
      self.inspectAnnaCellBed,
      self.gatherDormitoryClues,
      self.inspectInfirmaryBedWithBody,
      self.gatherValerioClues,
      self.gatherElenaClues,
      self.gatherCeciliaClues,
      self.gatherCatherinaClues,
      self.climbUpFirstFloorClocktowerStairs,
      self.climbUpSecondFloorClocktowerStairs,
      self.questionFeet,
      self.operateClockMechanism,
      self.setClockTowerHandsTo12,
      self.continueDialogWithFeet,
      self.questionSisterDeboraAfterPuzzle,
      self.climbDownThirdFloorClocktowerStairs,
      self.climbDownSecondFloorClocktowerStairs,
      self.accuseFirstSuspect,
    }, { self.freeInvSlots }),
    Section:new("A Development", {
      self.enterTheCellar,
      self.cellarDialog,
      self.investigateBloodstains,
      self.investigateSecondBody,
      self.openRobeCabinet:setVisibleWhen(self.robeCabinetClosed),
      self.searchRobeCabinet,
      self.goUpCellarStairs,
      self.getCellKeyFromAbbessBenita,
      self.searchSack,
      self.openElenasCellDoor,
      self.inspectElenasBed,
      self.readLetters,
      self.questionValerioAboutAffair,
      self.talkToSisterCecilia,
      self.talkToAbbessBenita2,
      self.talkToSisterCatherinaDancing,
      self.talkToSisterCatherinaDancingAgain,
      self.watchCutscene,
      self.climbNearbyLadder:setVisibleWhen(self.abbeyGateIsClosed),
      self.operateWinch:setVisibleWhen(self.abbeyGateIsClosed),
      self.climbBackDown:setVisibleWhen(self.abbeyGateIsClosed),
      self.talkToValerioByBody,
      self.talkToAbbessBenita3,
    }, { self.freeInvSlots }),
    Section:new("Catching the Killer", {
      self.pickCabbage:setVisibleWhen(Logic.NOT(self.cabbage)),
      self.enterTheCellar2,
      self.moveCandelabrum,
      self.goUpCellarStairs2:setVisibleWhen(Logic.NOT(self.cabbage)),
      self.placeCabbageOnCandelabrum,
      self.openRobeCabinet2:setVisibleWhen(self.robeCabinetClosed),
      self.searchRobeCabinet2,
      self.useRobesOnCabbagedCandelabrum,
      self.openRobeCabinet3:setVisibleWhen(self.robeCabinetClosed),
      self.hideInRobeCabinet,
      self.watchCutscene2,
      self.knockoutKiller,
      self.climbUpCellarStairs2,
      self.chaseKillerStage1,
      self.chaseKillerStage2,
      self.climbUpFirstFloorClocktowerStairs2,
      self.climbUpSecondFloorClocktowerStairs2,
      self.climbUpThirdFloorClocktowerStairs,
      self.talkToTheKiller,
      self.climbDownTopOfClocktowerStairs,
      self.climbUpFirstFloorClocktowerStairs3,
      self.climbUpSecondFloorClocktowerStairs3,
      self.operateClockMechanismAgain,
      self.setClockTowerHandsTo12Again,
      self.climbUpThirdFloorClocktowerStairs2,
      self.talkToTheKillerAgain,
      self.talkToSisterDebora,
      self.talkToSisterAnna,
      self.watchCutscene3,
      self.talkToAbbessBenita4,
    }, self.itemReqs),
  }
end

function OnePiercingNote:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.PRAYER, 250, true),
    Reward:new("Citharede robes"),
    Reward:new("Troubadour Dance emote"),
    Reward:new("Devotion, Transfigure, and Sacrifice abilities"),
  }
end

return OnePiercingNote
