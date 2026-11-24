local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local SAMWELL_AT = wp(3379, 3486, 0)
local ODD_OLD_MAN_AT = wp(3362, 3505, 0)
local BLAZE_AT = wp(3393, 3469, 0)
local VALINA_AT = wp(3101, 3169, 0)
local ICTHLARIN_AT = wp(3377, 3484, 0)
local MONK_AT = wp(3382, 3490, 0)
local MONK_PLANT_AT = wp(3386, 3487, 0)
local ARROW_TREE_AT = wp(3377, 3476, 0)
local ELF_AT = wp(3419, 3474, 0)
local ELF_PLANT_AT = wp(3402, 3471, 0)
local FENCE_AT = wp(3415, 3465, 0)
-- Played: a wight takes damage only standing in the light the west lever opens, on this tile.
local WEST_LIGHT_AT = wp(3752, 4545, 1)
-- Played: walking up to this tile in the main room starts the gods' cutscene.
local GODS_AT = wp(3787, 4530, 1)

-- Samwell only lit once named as SCARED, so every multi names its appearances beside the parent.
local SAMWELL = { id.NPC.SLISKE1_SURVIVOR_SCARED, id.NPC.SLISKE1_SURVIVOR_NORMAL, id.NPC.SLISKE1_SURVIVOR }
local ODD_OLD_MAN = { id.NPC.RAG2_ODD_OLD_MAN_MULTI }
local BLAZE = { id.NPC.FIREDUP_TENDER1_CHILD_PRE, id.NPC.FIREDUP_TENDER1_CHILD_POST, id.NPC.FIREDUP_TENDER1 }
local VALINA = id.NPC.ARIANE1_DOOR_WIZARD
local ICTHLARIN = {
  id.NPC.SLISKE1_ICTHLARIN_ARRIVE_VIS,
  id.NPC.SLISKE1_ICTHLARIN_CITADEL_VIS,
  id.NPC.SLISKE1_ICTHLARIN_ARRIVE,
  id.NPC.SLISKE1_ICTHLARIN_CITADEL,
}
local ICTHLARIN_SANCTUM = {
  id.NPC.SLISKE1_ICTHLARIN_SANCTUM_VIS,
  id.NPC.SLISKE1_ICTHLARIN_SANCTUM_VIS_SHIELD_BGSOUND,
  id.NPC.SLISKE1_ICTHLARIN_SANCTUM,
}
local DEATH = { id.NPC.SLISKE1_DEATH_VIS, id.NPC.SLISKE1_DEATH_MULTI }
local AMBUSH = id.NPC.SLISKE1_DELIVERY_WIGHT
local FOOTSOLDIER = id.NPC.SLISKE1_MELEE_WIGHT
local RANGERS = { id.NPC.SLISKE1_RANGED_WIGHT, id.NPC.SLISKE1_WIGHT_SUMMON }
local BARROWS = {
  id.NPC.SLISKE1_BARROWS_AHRIM,
  id.NPC.SLISKE1_BARROWS_DHAROK,
  id.NPC.SLISKE1_BARROWS_GUTHAN,
  id.NPC.SLISKE1_BARROWS_KARIL,
  id.NPC.SLISKE1_BARROWS_TORAG,
  id.NPC.SLISKE1_BARROWS_VERAC,
  id.NPC.SLISKE1_BARROWS_AKRISAE,
}

-- Probed: an answer placed shows the plinth as that answer's appearance, SLISKE1_PLINTH_SHADOW for shadow.
local PLINTH = {
  id.Loc.SLISKE1_RIDDLE_PLINTH,
  id.Loc.SLISKE1_PLINTH_EMPTY,
  id.Loc.SLISKE1_PLINTH_SAND,
  id.Loc.SLISKE1_PLINTH_WATER,
  id.Loc.SLISKE1_PLINTH_SHADOW,
}

---@class MissingPresumedDeath: QuestHelper
local MissingPresumedDeath = QuestHelper:new("Missing, Presumed Death", "SLISKE1")

function MissingPresumedDeath:setupRequirements()
  self.monkTorso = VarRequirement:new("SLISKE1_MONKS_CLUE1", 1)
  self.monkRing = VarRequirement:new("SLISKE1_MONKS_CLUE2", 1)
  self.monkArrow = VarRequirement:new("SLISKE1_MONKS_CLUE3", 1)
  self.elfArms = VarRequirement:new("SLISKE1_ELF_CLUE1", 1)
  self.elfNecklace = VarRequirement:new("SLISKE1_ELF_CLUE2", 2, ">=")
  self.elfCloth = VarRequirement:new("SLISKE1_ELF_CLUE3", 1)
  self.elfSoul = VarRequirement:new("SLISKE1_ELF_ADDITIONAL1", 1)

  self.westLight = VarRequirement:new("SLISKE1_COMBAT_LIGHT1", 1)
  self.southLight = VarRequirement:new("SLISKE1_COMBAT_LIGHT", 1)
  self.eastLight = VarRequirement:new("SLISKE1_COMBAT_LIGHT2", 1)
  self.cageOpened = VarRequirement:new("SLISKE1_CAGE_OPENED", 1)
  -- Played: all four read 0 before the puzzle, and finishing on 1, 2, 3 and 1 took 65 to 70.
  self.bottomLeftTurned = VarRequirement:new("SLISKE1_BOTTOMLEFT_ROTATION", 1)
  self.topLeftTurned = VarRequirement:new("SLISKE1_TOPLEFT_ROTATION", 2)
  self.topRightTurned = VarRequirement:new("SLISKE1_TOPRIGHT_ROTATION", 3)
  self.oneRiddleSolved = VarRequirement:new("SLISKE1_RIDDLES_COMPLETE", 1, ">=")
  self.twoRiddlesSolved = VarRequirement:new("SLISKE1_RIDDLES_COMPLETE", 2, ">=")
  -- Played: Place takes the answer from the backpack, and RIDDLE_ANSWER holds it (1 shadow) until it is judged.
  self.answerOnThePlinth = VarRequirement:new("SLISKE1_RIDDLE_ANSWER", 0, "~=")

  -- The box before the third choice, the one that wants the other answer.
  self.oldManLooksAway = DialogRequirement:message({ "looks away from you" }, true, true)
  self.blazeGoesPale = DialogRequirement:message({ "goes slightly pale" }, true, true)
  -- Samwell's answer to each of the Odd Old Man's sightings.
  self.toldOfTheElf = DialogRequirement:new({ "That elf must have been involved" }, true, true)
  self.toldOfTheFigure = DialogRequirement:new({ "not sure if that fits" }, true, true)
  -- Icthlarin's three topics come back until all are asked. Each is done once he has started on it.
  self.icthlarinOnHimself = DialogRequirement:new({ "Death and I work harmoniously" }, true, true)
  self.icthlarinOnTheTrapped = DialogRequirement:new({ "Only in the realms of Gielinor" }, true, true)
  self.icthlarinOnDeath = DialogRequirement:new({ "A question I myself cannot answer" }, true, true)
  self.valinaOnElves = VarRequirement:new("SLISKE1_VALINA_ELVES", 1)
  self.valinaOnWizards = VarRequirement:new("SLISKE1_VALINA_WIZARDS", 1)
  self.valinaOnTeleports = VarRequirement:new("SLISKE1_VALINA_MAGIC", 1)

  self.ambushAbout = NpcRequirement:new("Wights are attacking", { AMBUSH })
  self.inTheCitadel = RegionRequirement:new("In the Empyrean Citadel")
  -- Played: viewing the window sets no var, so 50 holds into the course. The cutscene it plays is the
  -- gods arguing as Icthlarin walks in; either of his lines means it has been watched. After a relog
  -- the window only has the player say they should move on, which is the same answer.
  self.sawIcthlarinEnter =
    DialogRequirement:new({ "bend you all to his will", "Yet here we all are", "I should continue my search for Death" }, true, true)
  self.inTheWindowRoom = ZoneRequirement:new(Zone:new(wp(3748, 4507, 1), wp(3766, 4523, 1)), false, "In the room with the window")
  -- Played: WIGHTS_KILLED counts this room's waves, 1 footsoldier, 2 rangers, then 4 footsoldiers once it reads 3.
  self.noWightKilled = VarRequirement:new("SLISKE1_WIGHTS_KILLED", 1, "<")
  -- The east window's cutscene is the gods quarrelling, ended by Icthlarin. After a relog a window gives
  -- only the player's own line. Probed: SANCTUM_CUTSCENE went 1 to 2 on it, which a relog keeps.
  self.sawTheGodsQuarrel = Logic.OR(
    DialogRequirement:new(
      { "The dog has come to fetch his bone", "I am not alone in my search", "I should continue my search for Death" },
      true,
      true
    ),
    VarRequirement:new("SLISKE1_SANCTUM_CUTSCENE", 2, ">=")
  )
  -- The south window's is a shadow show with no lines, so only the count can tell it. Probed: 2 to 3.
  self.sawTheShadowShow = Logic.OR(
    VarRequirement:new("SLISKE1_SANCTUM_CUTSCENE", 3, ">="),
    DialogRequirement:new({ "I should continue my search for Death" }, true, true)
  )
  -- Probed: out of the lever room's north door onto the walkway, at 3757,4549.
  self.onTheWalkway = ZoneRequirement:new(Zone:new(wp(3754, 4549, 1), wp(3777, 4562, 1)), false, "On the walkway to the next chamber")
  -- Probed: through the puzzle chamber's east door onto the next walkway, at 3799,4557. MAIN stays 70.
  self.onTheWalkwayToTheStatue =
    ZoneRequirement:new(Zone:new(wp(3799, 4539, 1), wp(3812, 4560, 1)), false, "On the walkway to the statue room")
  -- Played: in through that door at 3807,4537 MAIN still reads 70, so the statue is first talked to at 70.
  self.inTheStatueRoom = ZoneRequirement:new(Zone:new(wp(3802, 4525, 1), wp(3816, 4537, 1)), false, "In the room with the statue of Death")
  self.fewerThanThreeKilled = VarRequirement:new("SLISKE1_WIGHTS_KILLED", 3, "<")
  self.fewerThanSevenKilled = VarRequirement:new("SLISKE1_WIGHTS_KILLED", 7, "<")
  -- Played: the west window has to be viewed before the door. Its cutscene is Sliske caging Death and
  -- Strisath, and SANCTUM_CUTSCENE went 3 to 4 on it (probed). Two of its lines count as well.
  self.sawSliskesSurprise = Logic.OR(
    VarRequirement:new("SLISKE1_SANCTUM_CUTSCENE", 4, ">="),
    DialogRequirement:new({ "Settle down, children", "To my right: the one and only" }, true, true)
  )
  -- Out the south door is the garden with the drop. The drop lands you at 3810,4517 on level 0 (played).
  self.pastTheSanctumDoor = ZoneRequirement:new(Zone:new(wp(3801, 4500, 1), wp(3818, 4523, 1)), false, "Out of the statue room")
  -- Played: a brother lets you through to 3787,4523, past the main room's doors, with MAIN still 80.
  self.inTheMainRoom = ZoneRequirement:new(Zone:new(wp(3772, 4521, 1), wp(3800, 4540, 1)), false, "In the main room")
  self.atTheGods = Logic.ONCEOR(ZoneRequirement:new(Zone:new(GODS_AT, GODS_AT), false, "At the gods"))
  -- Nothing tracks the course, so each obstacle counts as reached once you have been this close to it:
  -- short of the obstacle before it, and past where that one lands you (the planks leave you 4 from the drop).
  -- Each needs the one before, or walking near the north door skips the whole course (played).
  local function reached(text, locId, range, after)
    local near = LocRequirement:new(text, locId):addRange(range)
    if after == nil then return Logic.ONCEOR(near) end
    return Logic.ONCEAND(after, near)
  end
  self.atThePlanks = reached("At the planks", id.Loc.SLISKE1_AGILITY_CLICKZONE_PLANKRUN, 3)
  self.atTheDrop = reached("At the drop", id.Loc.SLISKE1_AGILITY_CLICKZONE_DROP, 5, self.atThePlanks)
  -- Played: the drop lands you at 3744,4503, 8 from the climb and as far as the top of the drop is, so
  -- the rock face is reached by being below the ledge, west of the drop, rather than by distance.
  self.belowTheLedge = ZoneRequirement:new(Zone:new(wp(3736, 4498, 1), wp(3745, 4510, 1)), false, "Below the rock ledge")
  self.atTheRockFace = Logic.ONCEAND(self.atTheDrop, self.belowTheLedge)
  -- Played: the climb puts you at 3747,4511, up and out of the zone below the ledge. The small obstacle
  -- is next, at 3750,4516 and entered from the tile south of it, then the door beyond.
  self.upTheRockFace = Logic.ONCEAND(self.atTheRockFace, Logic.NOT(self.belowTheLedge))
  self.northOfTheObstacle = ZoneRequirement:new(Zone:new(wp(3744, 4517, 1), wp(3766, 4523, 1)), false, "Past the small obstacle")
  self.throughTheObstacle = Logic.ONCEAND(self.upTheRockFace, self.northOfTheObstacle)

  self.invitationBox = ItemRequirement:new("Invitation box", id.Obj.SLISKE1_INVITATION_BOX):setHighlightInInventory(true)
  self.riddleAnswer =
    ItemRequirement:new("Sand, water or shadow", { id.Obj.SLISKE1_RIDDLE_SAND, id.Obj.SLISKE1_RIDDLE_WATER, id.Obj.SLISKE1_RIDDLE_SHADOW })
      :setHighlightInInventory(true)
end

function MissingPresumedDeath:setupSteps()
  self.talkToSamwell = NpcStep:new(self, "Speak to Brother Samwell, west of Paterdomus.", SAMWELL, SAMWELL_AT)
    :addDialogStep("It's okay, I can help you", "It seems like they had a quick death.", "Accept Quest")

  self.investigateTheMonk = LocStep:new(
    self,
    "Investigate the northernmost slaughtered monk.",
    { id.Loc.SLISKE1_SLAUGHTERED_MULTI1, id.Loc.SLISKE1_SLAUGHTERED_MONK1 },
    MONK_AT
  ):addDialogStep("Investigate torso")
  self.investigateTheMonksPlant = LocStep:new(
    self,
    "Investigate the plant east of the chest.",
    { id.Loc.SLISKE1_ELVEN_RING, id.Loc.SLISKE1_ELVEN_RING_VIS },
    MONK_PLANT_AT
  )
  self.investigateTheArrowTree = LocStep:new(
    self,
    "Investigate the tree with the arrow in it, south of the monks.",
    { id.Loc.SLISKE1_ARROW_TREE, id.Loc.SLISKE1_ARROW_TREE_VIS },
    ARROW_TREE_AT
  )
  self.tellSamwellTheClues = NpcStep:new(self, "Tell Brother Samwell you have found the clues.", SAMWELL, SAMWELL_AT)
    :addDialogStep("I think I've found all the clues", "It must be horrible, but try to focus.")

  self.questionTheOddOldMan = NpcStep:new(
    self,
    "Speak to the Odd Old Man up the limestone quarry. Ask about the monks, persuade him twice, then threaten him.",
    ODD_OLD_MAN,
    ODD_OLD_MAN_AT
  )
    :addDialogStep("Ask about the slaughtered monks")
    :addDialogStepWithExclusion("Persuade him", self.oldManLooksAway)
    :addDialogStepWithExclusions("Threaten him")
  self.reportTheOldMan = NpcStep:new(self, "Tell Brother Samwell what the Odd Old Man saw.", SAMWELL, SAMWELL_AT)
    :addDialogStepWithExclusion("He saw an elf heading east along the path", self.toldOfTheElf)
    :addDialogStepWithExclusion("He saw a very tall, dark, hooded figure escaping", self.toldOfTheFigure)
    :addDialogStep("I think somebody else did this")

  self.investigateTheElf = LocStep:new(
    self,
    "Investigate the killed elf ranger south-east of the temple.",
    { id.Loc.SLISKE1_ELF_ASSASSIN, id.Loc.SLISKE1_ELF_ASSASSIN_VIS },
    ELF_AT
  )
    :addDialogStepWithExclusion("Investigate arms", self.elfArms)
    :addDialogStepWithExclusion("Listen to the trapped soul", self.elfSoul)
  self.investigateTheElfsPlant = LocStep:new(
    self,
    "Investigate the plant by the middle pile of crystals next to the stairs.",
    { id.Loc.SLISKE1_SARADOMIN_NECKLACE, id.Loc.SLISKE1_SARADOMIN_NECKLACE_VIS },
    ELF_PLANT_AT
  )
  self.investigateTheFence = LocStep:new(
    self,
    "Investigate the clothing on the fence south of the tree.",
    { id.Loc.SLISKE1_FENCE_CLOTH, id.Loc.SLISKE1_FENCE_CLOTH_VIS },
    FENCE_AT
  )
  self.questionBlaze =
    NpcStep:new(self, "Speak to Blaze Sharpeye by the beacon. Ask about the elf, threaten him twice, then persuade him.", BLAZE, BLAZE_AT)
      :addDialogStep("Ask about the murdered elf")
      :addDialogStepWithExclusion("Threaten him", self.blazeGoesPale)
      :addDialogStepWithExclusions("Persuade him")
  self.returnToSamwell = NpcStep:new(self, "Return to Brother Samwell with the clues.", SAMWELL, SAMWELL_AT)
    :addDialogStep("I think I've found all the clues", "We'll get to the bottom of this")

  self.askValina = NpcStep:new(self, "Speak to Wizard Valina at the lectern inside the Wizards' Tower.", VALINA, VALINA_AT)
    :addDialogStep("I was told by Brother Samwell")
    :addDialogStepWithExclusion("Ask about the elves", self.valinaOnElves)
    :addDialogStepWithExclusion("Ask about Saradominist wizards", self.valinaOnWizards)
    :addDialogStep("Okay, I trust your judgement")
    :addDialogStepWithExclusion("Ask about teleportation", self.valinaOnTeleports)

  self.accuseSomeoneElse = NpcStep:new(self, "Return to Brother Samwell.", SAMWELL, SAMWELL_AT)
    :addDialogStep("The clues are too convenient", "I think somebody else did this", "Who said that?")
  self.meetIcthlarin = NpcStep:new(self, "Learn from Icthlarin about Death's disappearance.", ICTHLARIN, ICTHLARIN_AT)
    :addDialogStep("A mighty warrior.", "Someone killed these people")
    :addDialogStepWithExclusion("Is everyone who dies trapped now?", self.icthlarinOnTheTrapped)
    :addDialogStepWithExclusion("Why does this concern you?", self.icthlarinOnHimself)
    :addDialogStepWithExclusion("What's happened to Death?", self.icthlarinOnDeath)
    :addDialogStep("Continue.", "I'm ready to help")
  self.fightTheWights = NpcStep:new(self, "Defeat the attacking wights.", AMBUSH, ICTHLARIN_AT):setAllowMultipleHighlights(true)
  self.finishWithIcthlarin = NpcStep:new(self, "Finish the conversation with Icthlarin.", ICTHLARIN, ICTHLARIN_AT)
    :addDialogStep("We make a good team", "We should attend his ascension")
  self.openTheBox = DetailedStep:new(self, "Open the invitation box while standing next to Icthlarin.", ICTHLARIN_AT, self.invitationBox)
    :addDialogStep("We must, Death needs our help")

  self.talkToIcthlarinInTheCitadel = NpcStep:new(self, "In the citadel, tell Icthlarin you want to continue.", ICTHLARIN)
    :addDialogStep("I want to continue to the citadel")
  -- Played: Icthlarin takes 45 to 46, a cutscene 46 to 50.
  self.watchTheCutscene = DetailedStep:new(self, "Watch the cutscene.")
  self.talkToIcthlarinInTheCitadel:addSubSteps(self.watchTheCutscene)
  self.watchIcthlarin = LocStep:new(
    self,
    "Go through the door to the west, then view the window to the north.",
    { id.Loc.SLISKE1_AGILITY_EXIT_CLICK, id.Loc.SLISKE1_AGILITY_EXIT, id.Loc.SLISKE1_AGILITY_WINDOW }
  )

  self.walkOutTheWindow = LocStep:new(self, "Walk out the south window to the gap.", id.Loc.SLISKE1_AGILITY_CLICKZONE_JUMP)
  self.jumpTheGap = LocStep:new(self, "Jump the gap.", id.Loc.SLISKE1_AGILITY_CLICKZONE_JUMP)
  self.runThePlanks = LocStep:new(self, "Run across the planks.", id.Loc.SLISKE1_AGILITY_CLICKZONE_PLANKRUN)
  self.dropDownTheRocks = LocStep:new(self, "Drop down the rock face.", id.Loc.SLISKE1_AGILITY_CLICKZONE_DROP)
  self.climbTheRockFace = LocStep:new(self, "Climb the rock face, then walk in the west window.", id.Loc.SLISKE1_AGILITY_CLICKZONE_CLIMB)
  self.climbThroughTheObstacle =
    LocStep:new(self, "Climb through the small obstacle to the north.", id.Loc.SLISKE1_AGILITY_OBSTICAL_JUMPOVER_CLICKZONE)
  self.openTheNorthDoor = LocStep:new(self, "Open the north door into the next room.", id.Loc.SLISKE1_COMBAT_ENTRANCE_CLICK)
  self.pullTheWestLever = LocStep:new(self, "Pull the lever on the west wall.", id.Loc.SLISKE1_LEVER_UP1)
  self.pullTheSouthLever = LocStep:new(self, "Pull the lever on the south wall.", id.Loc.SLISKE1_LEVER_UP)
  self.pullTheEastLever = LocStep:new(self, "Pull the lever on the east wall.", id.Loc.SLISKE1_LEVER_UP2)
  self.killTheFootsoldier = NpcStep:new(self, "Lead the wight without a bow onto the west light and kill it.", FOOTSOLDIER)
    :addTileMarkers(WEST_LIGHT_AT)
  self.killTheRangers = NpcStep:new(self, "Kill the two wight rangers standing in the lights.", RANGERS):setAllowMultipleHighlights(true)
  self.killTheFootsoldiers = NpcStep:new(self, "Stand in the middle light and kill the four wight footsoldiers.", FOOTSOLDIER)
    :setAllowMultipleHighlights(true)
  self.viewTheEastWindow = LocStep:new(self, "View the east window.", id.Loc.SLISKE1_COMBAT_WINDOW)
  self.openTheChamberDoor = LocStep:new(
    self,
    "Follow the walkway north then east, and open the door into the next chamber.",
    { id.Loc.SLISKE1_PUZZLE_EXIT_CLICK, id.Loc.SLISKE1_PUZZLE_EXIT }
  )
  self.openThePuzzleDoor = LocStep:new(
    self,
    "Open the north door and continue east into the next room.",
    { id.Loc.SLISKE1_PUZZLE_ENTRANCE_CLICK, id.Loc.SLISKE1_PUZZLE_ENTRANCE }
  )

  self.useThePanel = LocStep:new(self, "Use the viewing panel.", id.Loc.SLISKE1_PUZZLE_PANEL)
    :addDialogStep("Stop wasting my time", "What do I do?", "This'll be a piece of cake.")
  -- Probed: the panel's view reads as a cutscene (CUTSCENE_SUBTITLE_HIDE false), which hides highlights unless allowed.
  self.turnTheBottomLeft = LocStep:new(self, "Rotate the bottom-left shadow caster once.", id.Loc.SLISKE1_SHADOW_CASTER_LAMP_BOTTOM_LEFT)
    :setAllowInCutscene()
  self.turnTheTopLeft = LocStep:new(self, "Rotate the top-left shadow caster twice.", id.Loc.SLISKE1_SHADOW_CASTER_LAMP_TOP_LEFT)
    :setAllowInCutscene()
  self.turnTheTopRight = LocStep:new(self, "Rotate the top-right shadow caster three times.", id.Loc.SLISKE1_SHADOW_CASTER_LAMP_TOP_RIGHT)
    :setAllowInCutscene()
  self.turnTheBottomRight = LocStep:new(self, "Rotate the bottom-right shadow caster once.", id.Loc.SLISKE1_SHADOW_CASTER_LAMP_BOTTOM_RIGHT)
    :setAllowInCutscene()
  self.viewTheSouthWindow = LocStep:new(self, "View the south window.", id.Loc.SLISKE1_PUZZLE_WINDOW)
  -- PUZZLE_EXIT is the door into this chamber from the walkway, so it is not named here.
  self.openTheRiddleDoor =
    LocStep:new(self, "Open the door to the east.", { id.Loc.SLISKE1_RIDDLE_ENTRANCE_CLICK, id.Loc.SLISKE1_RIDDLE_ENTRANCE })
  self.openTheStatueRoomDoor = LocStep:new(
    self,
    "Follow the walkway east then south, and open the door into the next room.",
    { id.Loc.SLISKE1_RIDDLE_EXIT_CLICK, id.Loc.SLISKE1_RIDDLE_EXIT }
  )

  self.talkToTheStatue = LocStep:new(
    self,
    "Talk to the statue of Death.",
    { id.Loc.SLISKE1_DEATH_STATUE, id.Loc.SLISKE1_DEATH_STATUE_UNLIT, id.Loc.SLISKE1_DEATH_STATUE_LIT }
  ):addDialogStep("Get to the point", "How do I answer?", "I like a challenge.")
  -- Played: the statue takes 70 to 75 with its menu still open, and Goodbye. is the way out of it.
  self.takeTheSand = LocStep:new(self, "Take the sand from the first chest, on the east.", id.Loc.SLISKE1_RIDDLE_CHEST)
    :addDialogStep("Goodbye.", "Take sand")
  self.takeTheWater = LocStep:new(self, "Take the water from the second chest, in the middle.", id.Loc.SLISKE1_RIDDLE_CHEST1)
    :addDialogStep("Take water")
  self.takeTheShadow = LocStep:new(self, "Take the shadow from the second chest again.", id.Loc.SLISKE1_RIDDLE_CHEST1)
    :addDialogStep("Take Shadow")
  -- Played: the plinth asks in an option box, "Place Water." and "Back.", one Place line per answer carried.
  self.placeTheAnswer = LocStep:new(self, "Place it on the answer plinth.", PLINTH, nil, self.riddleAnswer)
    :addDialogStepWithExclusion("Place Sand.", self.oneRiddleSolved)
    :addDialogStepWithExclusion("Place Water.", self.twoRiddlesSolved)
    :addDialogStepWithExclusions("Place Shadow.")
    :addDialogStep("Yes, final answer")

  -- RIDDLE_EXIT is the statue room's north door, the one in from the walkway, so it is not named here.
  self.viewTheWestWindow = LocStep:new(self, "View the west window.", id.Loc.SLISKE1_RIDDLE_WINDOW)
  self.openTheSanctumDoor =
    LocStep:new(self, "Open the south door.", { id.Loc.SLISKE1_SANCTUM_ENTRANCE_CLICK, id.Loc.SLISKE1_SANCTUM_ENTRANCE })
  self.jumpOffTheDrop = LocStep:new(self, "Jump off the drop.", id.Loc.SLISKE1_AGILITY_CLICKZONE_DIVE)
  self.talkToABrother = NpcStep:new(self, "Speak to one of the Barrows brothers to enter the main room.", BARROWS):addDialogStep("Yes.")
  self.walkToTheGods = DetailedStep:new(self, "Walk forward to the gods.", GODS_AT):addTileMarkers(GODS_AT)
  self.hearSliskeOut = DetailedStep:new(self, "Watch the cutscene and talk with the gods.")
    :addDialogStep("Make Sliske get on with his ascension.")
  self.freeDeath = LocStep:new(
    self,
    "Run behind the other gods, stamping out the small flames, to reach Death's cage and free him. Strisath's fireballs " .. "reset you.",
    { id.Loc.SLISKE1_DRAGONKIN_FIRE_STAMP, id.Loc.SLISKE1_CAGE_DEATH, id.Loc.SLISKE1_CAGE_DEATH_CLOSED }
  )
  self.runBackToIcthlarin = NpcStep:new(self, "Run back behind Icthlarin, avoiding the fireballs.", ICTHLARIN_SANCTUM)
  -- Played: 90 is a talk with Icthlarin and Death with no options, and at 95 Samwell starts talking on his own.
  self.talkToDeath = NpcStep:new(self, "Talk with Icthlarin and Death.", { DEATH[1], DEATH[2], table.unpack(ICTHLARIN_SANCTUM) })
  self.tellSamwell = NpcStep:new(self, "Brother Samwell talks to you, finishing the quest.", SAMWELL, SAMWELL_AT)
end

---A copy of a listed step for another value, lit under the row it copies.
---@param step Step
---@return Step
local function again(step)
  local copy = step:copy()
  step:addSubSteps(copy)
  return copy
end

---@param fresh fun(step: Step): Step
---@return ConditionalStep
function MissingPresumedDeath:theMonks(fresh)
  return ConditionalStep:new(self, fresh(self.tellSamwellTheClues))
    :addStep(Logic.NOT(self.monkTorso), fresh(self.investigateTheMonk))
    :addStep(Logic.NOT(self.monkRing), fresh(self.investigateTheMonksPlant))
    :addStep(Logic.NOT(self.monkArrow), fresh(self.investigateTheArrowTree))
end

---The elf's clues, then Blaze at 10 or Samwell at 11. Blaze can come before the clues are done.
---@param last Step
---@param fresh fun(step: Step): Step
---@return ConditionalStep
function MissingPresumedDeath:theElf(last, fresh)
  return ConditionalStep:new(self, last)
    :addStep(Logic.NAND(self.elfArms, self.elfSoul), fresh(self.investigateTheElf))
    :addStep(Logic.NOT(self.elfNecklace), fresh(self.investigateTheElfsPlant))
    :addStep(Logic.NOT(self.elfCloth), fresh(self.investigateTheFence))
end

---The course, from out of the south window to the north door. Played: going in through that door is 55.
---@return ConditionalStep
function MissingPresumedDeath:theCourse()
  return ConditionalStep:new(self, self.jumpTheGap)
    :addStep(self.throughTheObstacle, self.openTheNorthDoor)
    :addStep(self.upTheRockFace, self.climbThroughTheObstacle)
    :addStep(self.atTheRockFace, self.climbTheRockFace)
    :addStep(self.atTheDrop, self.dropDownTheRocks)
    :addStep(self.atThePlanks, self.runThePlanks)
    :addStep(self.inTheWindowRoom, self.walkOutTheWindow)
end

---@return ConditionalStep
function MissingPresumedDeath:theLeverRoom()
  local outOfTheRoom = ConditionalStep:new(self, self.viewTheEastWindow)
    :addStep(self.onTheWalkway, self.openTheChamberDoor)
    :addStep(self.sawTheGodsQuarrel, self.openThePuzzleDoor)
  return ConditionalStep:new(self, outOfTheRoom)
    :addStep(Logic.NOT(self.westLight), self.pullTheWestLever)
    :addStep(Logic.NOT(self.southLight), self.pullTheSouthLever)
    :addStep(Logic.NOT(self.eastLight), self.pullTheEastLever)
    :addStep(self.noWightKilled, self.killTheFootsoldier)
    :addStep(self.fewerThanThreeKilled, self.killTheRangers)
    :addStep(self.fewerThanSevenKilled, self.killTheFootsoldiers)
end

function MissingPresumedDeath:loadSteps()
  local keep = function(step) return step end

  local investigateTheMonks = self:theMonks(keep)
  local searchForTheTrail = self:theElf(self.questionBlaze, keep)
  local keepSearching = self:theElf(self.returnToSamwell, again)
  local theAmbush = ConditionalStep:new(self, again(self.finishWithIcthlarin)):addStep(self.ambushAbout, self.fightTheWights)
  -- Played: the talk runs on through 35 and a cutscene, and the box is opened at 40.
  local theInvitation = ConditionalStep:new(self, self.openTheBox):addStep(self.inTheCitadel, self.talkToIcthlarinInTheCitadel)
  local theCasters = ConditionalStep:new(self, self.turnTheBottomRight)
    :addStep(Logic.NOT(self.bottomLeftTurned), self.turnTheBottomLeft)
    :addStep(Logic.NOT(self.topLeftTurned), self.turnTheTopLeft)
    :addStep(Logic.NOT(self.topRightTurned), self.turnTheTopRight)
  local theNextChamber = ConditionalStep:new(self, self.viewTheSouthWindow)
    :addStep(self.inTheStatueRoom, again(self.talkToTheStatue))
    :addStep(self.onTheWalkwayToTheStatue, self.openTheStatueRoomDoor)
    :addStep(self.sawTheShadowShow, self.openTheRiddleDoor)
  local theRiddle = ConditionalStep:new(self, self.takeTheSand)
    :addStep(Logic.OR(self.riddleAnswer, self.answerOnThePlinth), self.placeTheAnswer)
    :addStep(self.twoRiddlesSolved, self.takeTheShadow)
    :addStep(self.oneRiddleSolved, self.takeTheWater)
  -- Played: out of the main room, a relog included, a brother is the way back in.
  local theSanctum = ConditionalStep:new(self, self.viewTheWestWindow)
    :addStep(self.inTheMainRoom, ConditionalStep:new(self, self.walkToTheGods):addStep(self.atTheGods, self.hearSliskeOut))
    :addStep(Logic.AND(self.sawSliskesSurprise, self.inTheStatueRoom), self.openTheSanctumDoor)
    :addStep(self.sawSliskesSurprise, self.talkToABrother)
    :addStep(self.pastTheSanctumDoor, self.jumpOffTheDrop)
  local theRescue = ConditionalStep:new(self, self.freeDeath)
    :addStep(Logic.NOT(self.inTheMainRoom), self.talkToABrother:copy())
    :addStep(self.cageOpened, self.runBackToIcthlarin)

  return {
    [0] = self.talkToSamwell,
    [5] = investigateTheMonks,
    [6] = self.questionTheOddOldMan,
    [7] = self.reportTheOldMan,
    [10] = searchForTheTrail,
    [11] = keepSearching,
    [12] = self.askValina,
    [13] = again(self.askValina),
    [14] = self.accuseSomeoneElse,
    [15] = again(self.accuseSomeoneElse),
    [20] = self.meetIcthlarin,
    [25] = again(self.meetIcthlarin),
    [30] = theAmbush,
    [31] = self.finishWithIcthlarin,
    [35] = again(self.finishWithIcthlarin),
    [40] = theInvitation,
    [45] = again(self.talkToIcthlarinInTheCitadel),
    [46] = self.watchTheCutscene,
    [50] = ConditionalStep:new(self, self.watchIcthlarin):addStep(self.sawIcthlarinEnter, self:theCourse()),
    [55] = self:theLeverRoom(),
    [60] = self.useThePanel,
    [65] = theCasters,
    [70] = theNextChamber,
    [71] = self.talkToTheStatue,
    [75] = theRiddle,
    [80] = theSanctum,
    [85] = theRescue,
    [90] = self.talkToDeath,
    [95] = self.tellSamwell,
  }
end

function MissingPresumedDeath:getRecommendedItems()
  return {
    Requirement:new("Combat equipment"),
    ItemRequirement:new("Wicked hood", id.Obj.HOOKS3_HOOD),
    ItemRequirement:new("Traveller's necklace", id.Obj.ENCHANTED_JADE_NECKLACE_USED),
  }
end

function MissingPresumedDeath:getCombatRequirements()
  return {
    Combat:new("4 Wights", AMBUSH, 7),
    Combat:new("5 Wight footsoldiers", FOOTSOLDIER, 7),
    Combat:new("2 Wight rangers", RANGERS, 7),
  }
end

function MissingPresumedDeath:getRewards()
  return {
    Rewards:questPoints(2),
    Rewards:item("Combat lamp", 1, id.Obj.SLISKE1_LAMP_COMBAT),
    Rewards:item("Agility lamp", 1, id.Obj.SLISKE1_LAMP_AGILITY),
    Rewards:item("Prayer lamp", 1, id.Obj.SLISKE1_LAMP_PRAYER),
    Rewards:item("Book of the underworld", 1, id.Obj.SLISKE1_UNDERWORLD_BOOK),
    Rewards:item("Invitation box", 1, id.Obj.SLISKE1_INVITATION_BOX),
    Rewards:new("The Mask of Sliske, Light or Shadow"),
    Rewards:new("Two new death animations"),
  }
end

function MissingPresumedDeath:getSections()
  return {
    Section:new("Murders in Silvarea", {
      self.talkToSamwell,
      self.investigateTheMonk,
      self.investigateTheMonksPlant,
      self.investigateTheArrowTree,
      self.tellSamwellTheClues,
      self.questionTheOddOldMan,
      self.reportTheOldMan,
      self.investigateTheElf,
      self.investigateTheElfsPlant,
      self.investigateTheFence,
      self.questionBlaze,
      self.returnToSamwell,
    }),
    Section:new("Valina's information", { self.askValina }),
    Section:new("Fighting with Icthlarin", {
      self.accuseSomeoneElse,
      self.meetIcthlarin,
      self.fightTheWights,
      self.finishWithIcthlarin,
      self.openTheBox,
    }),
    Section:new("The Citadel", {
      self.talkToIcthlarinInTheCitadel,
      self.watchIcthlarin,
      self.walkOutTheWindow,
      self.jumpTheGap,
      self.runThePlanks,
      self.dropDownTheRocks,
      self.climbTheRockFace,
      self.climbThroughTheObstacle,
      self.openTheNorthDoor,
      self.pullTheWestLever,
      self.pullTheSouthLever,
      self.pullTheEastLever,
      self.killTheFootsoldier,
      self.killTheRangers,
      self.killTheFootsoldiers,
      self.viewTheEastWindow,
      self.openThePuzzleDoor,
      self.openTheChamberDoor,
      self.useThePanel,
      self.turnTheBottomLeft,
      self.turnTheTopLeft,
      self.turnTheTopRight,
      self.turnTheBottomRight,
      self.viewTheSouthWindow,
      self.openTheRiddleDoor,
      self.openTheStatueRoomDoor,
      self.talkToTheStatue,
      self.takeTheSand,
      self.takeTheWater,
      self.takeTheShadow,
      self.placeTheAnswer,
      self.viewTheWestWindow,
      self.openTheSanctumDoor,
      self.jumpOffTheDrop,
      self.talkToABrother,
      self.walkToTheGods,
      self.hearSliskeOut,
      self.freeDeath,
      self.runBackToIcthlarin,
      self.talkToDeath,
      self.tellSamwell,
    }),
  }
end

return MissingPresumedDeath
