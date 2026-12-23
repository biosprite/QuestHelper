local ChargeTimer = require("quests/within-the-light/charge-timer")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LightPuzzleStep = require("quests/within-the-light/light-puzzle-step")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local MazeStep = require("quests/within-the-light/maze-step")
local NpcStep = require("src/steps/npc")
local PastStoneDoor = require("quests/within-the-light/past-stone-door")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local ARIANWYN_LLETYA = wp(2352, 3172, 0)
local HQ_TRAPDOOR = wp(2542, 3327, 0)
local GNOME = wp(2036, 4630, 0)
local TUNNEL_DOOR = wp(2034, 4636, 0)
local GNOME_CELL_DOOR = wp(2037, 4633, 0)
local HEAD_MOURNER_DESK = wp(2042, 4630, 0)
local BASEMENT_LADDER = wp(2044, 4650, 0)
local CHANT_SPOT = wp(1937, 4639, 0)
local RED_BEAM_MIRROR = wp(1881, 4639, 0)
local THORGEL_TEMPLE = wp(1860, 4641, 0)
local ARIANWYN_TEMPLE = wp(1861, 4641, 0)
local ENERGISED_PILLAR = wp(1869, 4639, 0)
local DEATH_RUINS = wp(1862, 4639, 0)
local THORGEL_ALTAR = wp(2205, 4834, 0)
-- stairs and doors, measured in the beta
local ENTRANCE_STAIRS = wp(1902, 4638, 0)
local OUTER_STAIRS_UP = wp(1893, 4620, 1)
local SOUTH_STAIRS_DOWN = wp(1890, 4635, 2)
local GROUND_STAIRS_DOWN = wp(1887, 4638, 1)
local LIGHT_DOOR = wp(1885, 4639, 0)
-- open while the red beam points here
local ALTAR_DOOR = wp(1865, 4639, 0)
local ALTAR_DOOR_TILES = { wp(1865, 4638, 0), ALTAR_DOOR, wp(1865, 4640, 0) }
local GROUND_STAIRS_UP = wp(1887, 4638, 0)
local NORTH_STAIRS_UP = wp(1890, 4641, 1)
local LARGE_CRYSTAL = wp(1908, 4638, 2)
local NORTH_STAIRS_DOWN = wp(1890, 4641, 2)
local SOUTH_STAIRS_UP = wp(1890, 4635, 1)
local OUTER_STAIRS_DOWN = wp(1893, 4620, 2)
local ENTRANCE_STAIRS_DOWN = wp(1902, 4638, 1)

-- MOURNING_MIRROR: where the red beam points
local MIRROR_TO_STAIRS_DOOR = 4
local MIRROR_TO_ALTAR_DOOR = 6

---@class WithinTheLight: QuestHelper
local WithinTheLight = QuestHelper:new("Within the Light", "WITHIN_THE_LIGHT")

function WithinTheLight:setupZones()
  self.underground = Zone:new(wp(1930, 4600, 0), wp(2060, 4700, 0))
  -- the opened cell door tile (z 4633) is inside
  self.hqBasement = Zone:new(wp(2034, 4600, 0), wp(2060, 4700, 0))
  self.gnomeCell = Zone:new(wp(2033, 4624, 0), wp(2039, 4633, 0))
  self.templeEntrance = Zone:new(wp(1890, 4600, 0), wp(1950, 4680, 0))
  self.templeCentreFloor1 = Zone:new(wp(1884, 4632, 1), wp(1895, 4645, 1))
  self.byLightDoor = Zone:new(wp(1886, 4634, 0), wp(1889, 4643, 0))
  -- the door at x 1865 is in neither room
  self.pillarRoom = Zone:new(wp(1866, 4630, 0), wp(1884, 4648, 0))
  self.altarRoom = Zone:new(wp(1850, 4630, 0), wp(1864, 4648, 0))
  self.deathAltar = Zone:new(wp(2190, 4820, 0), wp(2225, 4850, 0))
  self.deathAltarTop = Zone:new(wp(2190, 4820, 1), wp(2225, 4850, 1))
  self.templeFloor1 = Zone:new(wp(1855, 4610, 1), wp(1915, 4670, 1))
  self.templeFloor2 = Zone:new(wp(1855, 4610, 2), wp(1915, 4670, 2))
  self.atLargeCrystal = Zone:new(wp(1905, 4637, 2), wp(1911, 4643, 2))
end

function WithinTheLight:setupRequirements()
  self.gasMask = ItemRequirement:new("Gas mask", id.Obj.GASMASK):equipped()
  self.mournerTop = ItemRequirement:new("Mourner top", id.Obj.MOURNING_MOURNER_TOP):equipped()
  self.mournerLegs = ItemRequirement:new("Mourner trousers", id.Obj.MOURNING_MOURNER_LEGS):equipped()
  self.mournerGloves = ItemRequirement:new("Mourner gloves", id.Obj.MOURNING_MOURNER_GLOVES):equipped()
  self.mournerBoots = ItemRequirement:new("Mourner boots", id.Obj.MOURNING_MOURNER_BOOTS):equipped()
  self.mournerCloak = ItemRequirement:new("Mourner cloak", id.Obj.MOURNING_MOURNER_CLOAK):equipped()
  self.onlyMournerGear = WornRequirement:only("Nothing else equipped", {
    id.Obj.GASMASK,
    id.Obj.MOURNING_MOURNER_TOP,
    id.Obj.MOURNING_MOURNER_LEGS,
    id.Obj.MOURNING_MOURNER_GLOVES,
    id.Obj.MOURNING_MOURNER_BOOTS,
    id.Obj.MOURNING_MOURNER_CLOAK,
  })
  self.noGasMask = WornRequirement:except("Gas mask unequipped", id.Obj.GASMASK)
  self.mournerGear = { self.gasMask, self.mournerTop, self.mournerLegs, self.mournerGloves, self.mournerBoots, self.mournerCloak }

  local pieces = {
    { "Gas mask", id.Obj.GASMASK },
    { "Mourner top", id.Obj.MOURNING_MOURNER_TOP },
    { "Mourner trousers", id.Obj.MOURNING_MOURNER_LEGS },
    { "Mourner gloves", id.Obj.MOURNING_MOURNER_GLOVES },
    { "Mourner boots", id.Obj.MOURNING_MOURNER_BOOTS },
    { "Mourner cloak", id.Obj.MOURNING_MOURNER_CLOAK },
  }
  self.mournerGearTwoSets = {}
  -- worn pieces don't count for Arianwyn's set
  self.spareMournerGear = {}
  for _, piece in ipairs(pieces) do
    local name, objId = piece[1], piece[2]
    self.mournerGearTwoSets[#self.mournerGearTwoSets + 1] = ItemRequirement:new(name .. " (one for you, one for Arianwyn)", objId, 2)
      :includeWorn(true)
    self.spareMournerGear[#self.spareMournerGear + 1] =
      ItemRequirement:new("Spare " .. name:lower() .. " for Arianwyn", objId):includeWorn(false):setHighlightInInventory(true)
  end

  self.newKey = ItemRequirement:new("New key", id.Obj.MOURNING_EXCAVATION_KEY)
  self.tarnishedKey = ItemRequirement:new("Tarnished key", id.Obj.MOURNING_GNOME_KEY)
  self.crystalTrinket = ItemRequirement:new("Crystal trinket", id.Obj.MOURNING_CRYSTAL_TRINKET)
  self.trinketToUse = self.crystalTrinket:copy():setHighlightInInventory(true)
  self.deathTalisman = ItemRequirement:new("Death talisman", id.Obj.DEATH_TALISMAN)

  self.blankCrystal = ItemRequirement:new("Blank teleport crystal", id.Obj.WTL_UNCHANTED_CRYSTAL):setHighlightInInventory(true)
  self.enchantedCrystal = ItemRequirement:new("Enchanted teleport crystal", id.Obj.WTL_ENCHANTED_CRYSTAL):setHighlightInInventory(true)
  self.report = ItemRequirement:new("Prifddinas report", id.Obj.WTL_CORRIDOR_REPORT)
  self.reportToRead = self.report:copy():setHighlightInInventory(true)

  -- 1 to do, 2 done; the distraction reaches 3
  self.outfitGiven = VarRequirement:new("WTL_MAKE_ARIANWYN_A_MOURNER", 2, ">=")
  self.crystalGiven = VarRequirement:new("WTL_GET_TELEPORT_DESTINATION", 2, ">=")
  self.gnomeRecruited = VarRequirement:new("WTL_PREPARE_A_DISTRACTION", 2, ">=")
  self.gnomeHelped = VarRequirement:new("WTL_PLAYER_HELPED_GNOME", 1, ">=")
  self.allTasksDone = Logic.AND(self.outfitGiven, self.crystalGiven, self.gnomeRecruited)
  self.hasOrGaveEnchantedCrystal = Logic.OR(self.enchantedCrystal, self.crystalGiven)

  self.mirrorToAltarDoor = VarRequirement:new("MOURNING_MIRROR", MIRROR_TO_ALTAR_DOOR, "==", "VarClient")
  -- 2 only at the temple, the main var earlier
  self.arrivedAtTemple = VarRequirement:new("WTL_ARIANWYN_LOCATION", 2, ">=")
  self.mirrorToStairsDoor = VarRequirement:new("MOURNING_MIRROR", MIRROR_TO_STAIRS_DOOR, "==", "VarClient")

  -- crystal tree: 0 broken, 1 chopped, 2 fixed
  self.treeChopped = VarRequirement:new("WTL_LIGHTMAZE_DODGY_PILLAR_STATE", 1, ">=")
  self.treeFixed = VarRequirement:new("WTL_LIGHTMAZE_DODGY_PILLAR_STATE", 2, ">=")

  self.inUnderground = ZoneRequirement:new(self.underground)
  self.inHqBasement = ZoneRequirement:new(self.hqBasement)
  self.inGnomeCell = ZoneRequirement:new(self.gnomeCell)
  self.inTempleEntrance = ZoneRequirement:new(self.templeEntrance)
  self.onTempleCentreFloor1 = ZoneRequirement:new(self.templeCentreFloor1)
  self.byTheLightDoor = ZoneRequirement:new(self.byLightDoor)
  self.inPillarRoom = ZoneRequirement:new(self.pillarRoom)
  self.inAltarRoom = ZoneRequirement:new(self.altarRoom)
  self.inDeathAltar = ZoneRequirement:new({ self.deathAltar, self.deathAltarTop })
  self.onTempleFloor1 = ZoneRequirement:new(self.templeFloor1)
  self.onTempleFloor2 = ZoneRequirement:new(self.templeFloor2)
  self.crystalVisited = Logic.ONCEAND(ZoneRequirement:new(self.atLargeCrystal))
  self.charged = ChargeTimer:new(ZoneRequirement:new(self.deathAltarTop), { self.crystalVisited })
  -- the gaps only exist in the sharp-shooter maze
  self.inMaze = LocRequirement:new("In the maze", id.Loc.WTL_JUMP_GAP):addRange(6)
  self.pastStoneDoor = PastStoneDoor:new()
  self.nearPuzzlePortal = LocRequirement:new("In the light-puzzle room", id.Loc.WTL_LIGHTPUZZLE_EXIT):addRange(30)
  self.inPuzzleArea = Logic.OR(self.nearPuzzlePortal, self.inMaze, self.pastStoneDoor)

  self.troubleInTheTempleItems = { table.unpack(self.mournerGearTwoSets) }
  self.troubleInTheTempleItems[#self.troubleInTheTempleItems + 1] = self.newKey
  self.troubleInTheTempleItems[#self.troubleInTheTempleItems + 1] = self.tarnishedKey

  self.itemReqs = { table.unpack(self.troubleInTheTempleItems) }
  self.itemReqs[#self.itemReqs + 1] = self.crystalTrinket
  self.itemReqs[#self.itemReqs + 1] = self.deathTalisman
  self.itemRecs = {
    Requirement:new("Food"),
    ItemRequirement:new("Prayer potions", id.Obj._4DOSEPRAYERRESTORE),
    ItemRequirement:new("Crystal teleport seed or Tirannwn quiver 1", { id.Obj.ELF_CRYSTAL_TINY, id.Obj.ATELF_QUIVER_EASY }),
    ItemRequirement:new("Dave's spellbook", id.Obj.DAVE_MAGICAL_BOOK),
    Requirement:new("Combat gear for level 95 shadows"):setGearPreference("combat"),
    ItemRequirement:new("Toad crunchies for the gnome", id.Obj.TOAD_CRUNCHIES),
  }

  self.questReqs = { QuestRequirement:new("MOURNINGS_END_PART_2", "Mourning's End Part II") }
  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 69, false),
    SkillRequirement:new(SkillType.FLETCHING, 70, false),
    SkillRequirement:new(SkillType.RANGED, 75, false),
    SkillRequirement:new(SkillType.WOODCUTTING, 75, false),
  }
end

function WithinTheLight:setupSteps()
  self.startQuest =
    NpcStep
      :new(self, "Talk to Arianwyn in the large building in the east of Lletya to start the quest.", id.NPC.WTL_ARIANWYN_0, ARIANWYN_LLETYA)
      :addDialogStep("Accept Quest")
  self.getNewCrystal = NpcStep:new(
    self,
    "Talk to Arianwyn in Lletya. If you lost the blank teleport crystal, he will give you another one.",
    id.NPC.WTL_ARIANWYN_0,
    ARIANWYN_LLETYA
  )

  self.enterMournerTunnels = LocStep:new(
    self,
    "Wearing full mourner gear and nothing else, enter the Mourner Headquarters in West Ardougne and climb down the trapdoor.",
    { id.Loc.MOURNING_HIDEOUT_TRAP_DOOR, id.Loc.MOURNING_HIDEOUT_TRAP_DOOR_NORMAL },
    HQ_TRAPDOOR,
    self.onlyMournerGear
  ):addRequirements(self.mournerGear)
  self.getNewKey =
    LocStep
      :new(self, "Search the Head Mourner's desk in the south-east room for a new key.", id.Loc.MOURNING_OFFICE_TABLE, HEAD_MOURNER_DESK)
      :addDialogStep("Take a new key.")
  self.openTunnelDoor = LocStep:new(
    self,
    "Open the tunnel door, west of the gnome's cell, with the new key.",
    id.Loc.MOURNER_HIDEOUT_DOOR4,
    TUNNEL_DOOR,
    self.newKey
  )
    :addCoords(TUNNEL_DOOR)
    :addSubSteps(self.getNewKey)
  self.chantCrystal = DetailedStep:new(
    self,
    "Head west through the tunnels to the Temple of Light entrance. Remove your gas mask, stand a few steps east of "
      .. "the first dead slave, between the north and south crates, and chant-to the blank teleport crystal.",
    CHANT_SPOT,
    self.blankCrystal,
    self.noGasMask
  ):addTileMarkers(CHANT_SPOT)
  self.backThroughTunnelDoor = LocStep:new(
    self,
    "Head back east through the tunnels and the tunnel door, into the Mourner HQ basement.",
    id.Loc.MOURNER_HIDEOUT_DOOR4,
    TUNNEL_DOOR
  ):addCoords(TUNNEL_DOOR)
  self.getTarnishedKey = LocStep:new(
    self,
    "Search the Head Mourner's desk in the south-east room for a tarnished key.",
    id.Loc.MOURNING_OFFICE_TABLE,
    HEAD_MOURNER_DESK
  ):addDialogStep("Take a tarnished key.")
  self.openGnomeCell = LocStep:new(
    self,
    "Open the gnome's cell door with the tarnished key, then talk to the gnome.",
    id.Loc.MOURNER_HIDEOUT_DOOR3,
    GNOME_CELL_DOOR,
    self.tarnishedKey
  )
    :addCoords(GNOME_CELL_DOOR)
    :addSubSteps(self.getTarnishedKey)
  self.recruitGnome = NpcStep:new(self, "Talk to the gnome.", id.NPC.MOURNER_HIDEOUT_GNOME, GNOME)
    :addDialogStep("Talk about Within the Light.", "Stay undercover.")
  self.leaveGnomeCell = LocStep:new(self, "Leave the gnome's cell through its door.", id.Loc.MOURNER_HIDEOUT_DOOR3, GNOME_CELL_DOOR)
    :addCoords(GNOME_CELL_DOOR)
  self.leaveBasement = LocStep:new(
    self,
    "Climb up the ladder out of the basement, or teleport straight to Lletya.",
    id.Loc.MOURNER_HIDEOUT_LADDER1,
    BASEMENT_LADDER
  ):addCoords(BASEMENT_LADDER)
  self.offerToFreeGnome = LocStep:new(
    self,
    "Climb up the ladder out of the basement, or teleport straight to Lletya. To free the gnome first, talk to the Head Mourner.",
    id.Loc.MOURNER_HIDEOUT_LADDER1,
    BASEMENT_LADDER
  )
    :addCoords(BASEMENT_LADDER)
    :addDialogStep("Talk about the gnome.", "We should release him.")
  self.giveOutfit = NpcStep:new(
    self,
    "Return to Lletya and talk to Arianwyn (or use a piece of spare mourner gear on him) with a full spare set in your backpack.",
    id.NPC.WTL_ARIANWYN_0,
    ARIANWYN_LLETYA
  )
    :addRequirements(self.spareMournerGear)
    :addDialogStep("About those tasks I need to do...", "Sure, take it now.")
  self.giveCrystal = NpcStep:new(
    self,
    "Talk to Arianwyn (or use the enchanted teleport crystal on him).",
    id.NPC.WTL_ARIANWYN_0,
    ARIANWYN_LLETYA,
    self.enchantedCrystal
  ):addDialogStep("About those tasks I need to do...")
  self.teleportToTemple = NpcStep:new(
    self,
    "Dismiss any pet or familiar, wear full mourner gear and talk to Arianwyn to teleport to the Temple of Light. "
      .. "Bring the crystal trinket and death talisman.",
    id.NPC.WTL_ARIANWYN_0,
    ARIANWYN_LLETYA,
    self.crystalTrinket,
    self.deathTalisman
  )
    :addRequirements(self.mournerGear)
    :addDialogStep("About those tasks I need to do...", "I'm ready, let's go.")

  self.preparations = ConditionalStep:new(self, self.getNewCrystal)
    :addStep(Logic.AND(self.gnomeRecruited, self.inGnomeCell), self.leaveGnomeCell)
    :addStep(
      Logic.AND(self.gnomeRecruited, self.hasOrGaveEnchantedCrystal, self.inHqBasement, Logic.NOT(self.gnomeHelped)),
      self.offerToFreeGnome
    )
    :addStep(Logic.AND(self.gnomeRecruited, self.hasOrGaveEnchantedCrystal, self.inHqBasement), self.leaveBasement)
    :addStep(self.allTasksDone, self.teleportToTemple)
    :addStep(Logic.AND(self.gnomeRecruited, self.hasOrGaveEnchantedCrystal, Logic.NOT(self.outfitGiven)), self.giveOutfit)
    :addStep(Logic.AND(self.gnomeRecruited, self.enchantedCrystal), self.giveCrystal)
    :addStep(Logic.AND(self.hasOrGaveEnchantedCrystal, self.inGnomeCell), self.recruitGnome)
    :addStep(Logic.AND(self.hasOrGaveEnchantedCrystal, self.inHqBasement, Logic.NOT(self.tarnishedKey)), self.getTarnishedKey)
    :addStep(Logic.AND(self.hasOrGaveEnchantedCrystal, self.inHqBasement), self.openGnomeCell)
    :addStep(Logic.AND(self.hasOrGaveEnchantedCrystal, self.inUnderground), self.backThroughTunnelDoor)
    :addStep(self.hasOrGaveEnchantedCrystal, self.enterMournerTunnels)
    :addStep(Logic.AND(self.blankCrystal, self.inHqBasement, Logic.NOT(self.newKey)), self.getNewKey)
    :addStep(Logic.AND(self.blankCrystal, self.inHqBasement), self.openTunnelDoor)
    :addStep(Logic.AND(self.blankCrystal, self.inUnderground), self.chantCrystal)
    :addStep(self.blankCrystal, self.enterMournerTunnels)

  local stairsUp, stairsDown = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_BASE, id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_TOP
  self.climbEntranceStairs = LocStep:new(self, "Go west and up the stairs.", stairsUp, ENTRANCE_STAIRS):addCoords(ENTRANCE_STAIRS)
  self.climbOuterStairs = LocStep:new(self, "Go south-west and climb up the stairs.", id.Loc.MOURNING_TEMPLE_STAIRS_BASE, OUTER_STAIRS_UP)
    :addCoords(OUTER_STAIRS_UP)
  self.descendSouthStairs = LocStep:new(self, "Go north and down the stairs in the centre.", stairsDown, SOUTH_STAIRS_DOWN)
    :addCoords(SOUTH_STAIRS_DOWN)
  self.descendGroundStairs = LocStep:new(self, "Go down the stairs again.", stairsDown, GROUND_STAIRS_DOWN):addCoords(GROUND_STAIRS_DOWN)
  self.passLightDoor = LocStep:new(self, "Pass through the door of light to the west.", id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, LIGHT_DOOR)
    :addCoords(LIGHT_DOOR)
  self.rotateMirrorToAltar = LocStep:parent(
    self,
    "Rotate the mirror in the red beam west, so it points at the pillar next to the death altar door.",
    id.Loc.MOURNING_TEMPLE_PILLAR_1_B,
    RED_BEAM_MIRROR
  ):addDialogStep("Rotate the mirror.")
  local function viaLightDoor(target, toTheWest, doorAt, doorTiles, onTheOtherSide)
    local door = LocStep:new(
      self,
      toTheWest and "Pass through the door of light to the west." or "Pass through the door of light to the east.",
      id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE,
      doorAt
    ):addCoords(doorTiles)
    return ConditionalStep:new(self, target, target:getText()[1]):addStep(onTheOtherSide, door)
  end
  local function viaAltarDoor(target, toTheWest)
    return viaLightDoor(target, toTheWest, ALTAR_DOOR, ALTAR_DOOR_TILES, toTheWest and self.inPillarRoom or self.inAltarRoom)
  end
  local function viaStairsDoor(target, toTheWest)
    return viaLightDoor(target, toTheWest, LIGHT_DOOR, { LIGHT_DOOR }, toTheWest and self.byTheLightDoor or self.inPillarRoom)
  end

  self.talkToThorgel = viaAltarDoor(
    NpcStep:new(
      self,
      "Go through the door of light and talk to Thorgel near the death altar ruins.",
      id.NPC.MOURNING_DEATHALTER_DWARF,
      THORGEL_TEMPLE
    ):addDialogStep("Within the Light."),
    true
  )
  self.atTheMirror = ConditionalStep:new(self, self.rotateMirrorToAltar):addStep(self.mirrorToAltarDoor, self.talkToThorgel)
  self.findThorgel = ConditionalStep:new(self, self.atTheMirror)
    :addStep(self.byTheLightDoor, self.passLightDoor)
    :addStep(self.onTempleCentreFloor1, self.descendGroundStairs)
    :addStep(self.onTempleFloor2, self.descendSouthStairs)
    :addStep(self.onTempleFloor1, self.climbOuterStairs)
    :addStep(self.inTempleEntrance, self.climbEntranceStairs)
  self.toTheTemple = ConditionalStep:new(self, self.teleportToTemple):addStep(self.arrivedAtTemple, self.findThorgel)

  self.investigatePillar = viaAltarDoor(
    LocStep:parent(
      self,
      "Investigate the energised pillar to the east (the multi-coloured pillar with four beams).",
      id.Loc.WTL_FINAL_PILLAR_MULTI,
      ENERGISED_PILLAR
    ),
    false
  )
  self.useTrinketOnPillar = viaAltarDoor(
    LocStep:parent(
      self,
      "Talk to Arianwyn, then use the crystal trinket on the energised pillar. Epilepsy warning: this flashes for about two seconds.",
      id.Loc.WTL_FINAL_PILLAR_MULTI,
      ENERGISED_PILLAR,
      self.trinketToUse
    ):addIcon(id.Obj.MOURNING_CRYSTAL_TRINKET),
    false
  )
  -- measured: moved on with you at 1862,4641
  self.agreeWithArianwyn = viaAltarDoor(
    NpcStep:new(self, "Talk to Arianwyn.", { id.NPC.WTL_ARIANWYN_2, id.NPC.WTL_ARIANWYN_NOGASMASK }, ARIANWYN_TEMPLE)
      :addDialogStep("I'm not even going to argue."),
    true
  )

  self.enterDeathRuins = viaAltarDoor(
    LocStep:new(
      self,
      "Enter the death altar ruins. Talk to Arianwyn again if you need a death talisman.",
      id.Loc.DEATHTEMPLE_RUINED,
      DEATH_RUINS,
      self.deathTalisman
    ),
    true
  )
  -- the energise run has no var
  self.chargeAtThorgel = LocStep:new(
    self,
    "Talk to Thorgel, south of the altar, to get charged. The charge lasts about a minute after he helps you down, so be ready to run.",
    { id.Loc.WTL_THORGEL_VISIBLE, id.Loc.WTL_THORGEL_MULTILOC },
    THORGEL_ALTAR
  ):addDialogStep("Within the Light.", "Okay, let's do this.")
  self.leaveAltar = LocStep:new(self, "Quick, leave the altar through the portal.", id.Loc.DEATHTEMPLE_EXIT_PORTAL)
  -- the portal exits west of the altar door
  self.rotateMirrorInRun = viaAltarDoor(
    LocStep:parent(
      self,
      "Pass the door of light and rotate the mirror by the stairs, so the red beam points back at the stairs door.",
      id.Loc.MOURNING_TEMPLE_PILLAR_1_B,
      RED_BEAM_MIRROR
    ):addDialogStep("Rotate the mirror."),
    false
  )
  local tooSlow = " Too slow (the crystal speaks or the pillar shocks you)? Rotate the mirror back west and talk to Thorgel again."
  self.rotateMirrorToRuins = viaStairsDoor(
    LocStep:parent(
      self,
      "Your charge has run out. Rotate the mirror back west, then go back to Thorgel in the death altar.",
      id.Loc.MOURNING_TEMPLE_PILLAR_1_B,
      RED_BEAM_MIRROR
    ):addDialogStep("Rotate the mirror."),
    true
  )
  self.climbFirstStairs =
    viaStairsDoor(LocStep:new(self, "Run east and go up the first stairs.", stairsUp, GROUND_STAIRS_UP):addCoords(GROUND_STAIRS_UP), false)
  self.climbNorthStairs = LocStep:new(self, "Immediately take the stairs on your left (north).", stairsUp, NORTH_STAIRS_UP)
    :addCoords(NORTH_STAIRS_UP)
  self.investigateCrystal = LocStep:parent(
    self,
    'Run east, then south to the large crystal and investigate it. It worked when you see "The crystal empowers the energy within you."'
      .. tooSlow,
    id.Loc.MOURNING_TEMPLE_OBSIDIAN_CRYSTAL,
    LARGE_CRYSTAL
  )
  self.descendTopStairs = LocStep:new(self, "Run back west and go down the stairs." .. tooSlow, stairsDown, NORTH_STAIRS_DOWN)
    :addCoords(NORTH_STAIRS_DOWN)
  self.descendMiddleStairs = LocStep:new(self, "Go down the stairs again." .. tooSlow, stairsDown, GROUND_STAIRS_DOWN)
    :addCoords(GROUND_STAIRS_DOWN)
  self.rotateMirrorBackInRun = viaStairsDoor(
    LocStep:parent(
      self,
      "Rotate the mirror back west, so you can get through to the energised pillar." .. tooSlow,
      id.Loc.MOURNING_TEMPLE_PILLAR_1_B,
      RED_BEAM_MIRROR
    ):addDialogStep("Rotate the mirror."),
    true
  )
  self.touchPillar =
    LocStep:parent(self, "Run west and touch the energised pillar." .. tooSlow, id.Loc.WTL_FINAL_PILLAR_MULTI, ENERGISED_PILLAR)

  local running = Logic.AND(self.charged, self.mirrorToStairsDoor)
  local backFromCrystal = Logic.AND(self.charged, self.crystalVisited)
  local inLowerTemple = Logic.OR(self.inAltarRoom, self.inPillarRoom)
  self.getEnergised = ConditionalStep:new(self, self.enterMournerTunnels)
    :addStep(Logic.AND(self.inDeathAltar, Logic.NOT(self.charged)), self.chargeAtThorgel)
    :addStep(self.inDeathAltar, self.leaveAltar)
    :addStep(Logic.AND(backFromCrystal, self.onTempleFloor2), self.descendTopStairs)
    :addStep(Logic.AND(backFromCrystal, self.onTempleFloor1), self.descendMiddleStairs)
    :addStep(Logic.AND(backFromCrystal, self.mirrorToStairsDoor), self.rotateMirrorBackInRun)
    :addStep(backFromCrystal, self.touchPillar)
    :addStep(Logic.AND(self.charged, self.onTempleFloor2), self.investigateCrystal)
    :addStep(Logic.AND(self.charged, self.onTempleFloor1), self.climbNorthStairs)
    :addStep(running, self.climbFirstStairs)
    :addStep(self.charged, self.rotateMirrorInRun)
    :addStep(Logic.AND(inLowerTemple, self.mirrorToStairsDoor), self.rotateMirrorToRuins)
    :addStep(inLowerTemple, self.enterDeathRuins)
    :addStep(self.byTheLightDoor, self.passLightDoor)
    :addStep(self.onTempleCentreFloor1, self.descendGroundStairs)
    :addStep(self.onTempleFloor2, self.descendSouthStairs)
    :addStep(self.onTempleFloor1, self.climbOuterStairs)
    :addStep(Logic.AND(self.inHqBasement, Logic.NOT(self.newKey)), self.getNewKey)
    :addStep(self.inHqBasement, self.openTunnelDoor)
    :addStep(Logic.OR(self.inTempleEntrance, self.inUnderground), self.climbEntranceStairs)

  self.searchDeadSlave = LocStep:new(
    self,
    "Watch the cutscene closely, it shows clues for the puzzle. Then search the dead slave for notes and a colour wheel. "
      .. "Don't log out, die or leave: this area is instanced.",
    id.Loc.WTL_DEAD_ELF_LIGHT_PUZZLE
  )
  self.chopTree = NpcStep:new(self, "Chop the eastern crystal tree in the blue light beam.", id.NPC.WTL_BROKEN_PILLAR_MULTI)
  self.fixTree = NpcStep:new(self, "Fix the crystal tree.", id.NPC.WTL_BROKEN_PILLAR_MULTI)
  local function lightPuzzle(colour, text, hint) return PuzzleWrapperStep:new(self, LightPuzzleStep:new(self, colour, text), hint) end
  self.solveYellow = LightPuzzleStep:new(self, "yellow", "Send the blue beam into the yellow receiver.")
  self.lightPuzzleStart = PuzzleWrapperStep:new(
    self,
    ConditionalStep:new(self, self.chopTree):addStep(self.treeFixed, self.solveYellow):addStep(self.treeChopped, self.fixTree),
    "Solve the light puzzle to power the yellow receiver."
  )
  self.solveGreen = lightPuzzle(
    "green",
    "Combine the red and blue beams (magenta) into the green receiver.",
    "Solve the light puzzle to power the green receiver."
  )
  self.solveRed = lightPuzzle(
    "red",
    "Combine the blue and green beams (cyan) into the red receiver.",
    "Solve the light puzzle to power the red receiver."
  )
  self.solveColourless = lightPuzzle(
    "colourless",
    "Combine all three beams (white) into the colourless receiver.",
    "Solve the light puzzle to power the colourless receiver."
  )

  self.climbPuzzleLadder = LocStep:new(
    self,
    "Leave the puzzle room using the ladder in the south-east (not the portal).",
    { id.Loc.WTL_LADDER_MULTI_PARENT, id.Loc.WTL_LIGHTPUZZLE_LADDER }
  )
  self.shootTarget = PuzzleWrapperStep:new(
    self,
    MazeStep:new(self, "ballista", "Get to the platform with the ballista and shoot the target."),
    "Jump across the gaps to the platform with the ballista and shoot the target. Watch out for the floor spikes."
  )
  self.sharpshooter = ConditionalStep:new(self, self.climbPuzzleLadder):addStep(self.inMaze, self.shootTarget)
  self.backToLadder = PuzzleWrapperStep:new(
    self,
    MazeStep:new(self, "ladder", "Head back to the ladder."),
    "Jump back across the gaps to the ladder. Watch out for the floor spikes."
  )

  self.goThroughStoneDoor = LocStep:new(
    self,
    "Climb down into the puzzle room and go through the large stone door in its west wall.",
    { id.Loc.WTL_DOOR_OPEN, id.Loc.WTL_DOOR_CLOSED }
  )
  self.searchMessenger = LocStep:new(self, "Search the elf messenger in the corridor.", id.Loc.WTL_DEAD_ELF_CORRIDOR)
  -- reading the report moves it on (42 -> 44)
  self.readReport = DetailedStep:new(self, "Read the Prifddinas report in your backpack.", nil, self.reportToRead)
  self.leaveMaze = ConditionalStep:new(self, self.goThroughStoneDoor)
    :addStep(self.report, self.readReport)
    :addStep(self.inMaze, self.backToLadder)
    :addStep(self.pastStoneDoor, self.searchMessenger)
  self.rotateMirrorBack = LocStep
    :parent(
      self,
      "Before leaving the temple, rotate the mirror in the red beam back to the east, so you can reach the death altar room on a later visit.",
      id.Loc.MOURNING_TEMPLE_PILLAR_1_B,
      RED_BEAM_MIRROR
    )
    :addDialogStep("Rotate the mirror.")
  local orTeleport =
    " Go free the gnome before the end of the quest, or if you want to leave him to suffer teleport to Lletya to complete the quest."
  self.outStairsDoor =
    LocStep:new(self, "Pass through the door of light to the east." .. orTeleport, id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, LIGHT_DOOR)
      :addCoords(LIGHT_DOOR)
  self.outGroundStairs = LocStep:new(self, "Go up the stairs." .. orTeleport, stairsUp, GROUND_STAIRS_UP):addCoords(GROUND_STAIRS_UP)
  self.outSouthStairs = LocStep:new(self, "Go up the south stairs." .. orTeleport, stairsUp, SOUTH_STAIRS_UP):addCoords(SOUTH_STAIRS_UP)
  self.outOuterStairs =
    LocStep:new(self, "Go south and climb down the stairs." .. orTeleport, id.Loc.MOURNING_TEMPLE_STAIRS_TOP, OUTER_STAIRS_DOWN)
      :addCoords(OUTER_STAIRS_DOWN)
  self.outEntranceStairs = LocStep:new(self, "Go north and down the stairs." .. orTeleport, stairsDown, ENTRANCE_STAIRS_DOWN)
    :addCoords(ENTRANCE_STAIRS_DOWN)
  self.outTunnelDoor =
    LocStep:new(self, "Head east through the tunnels and the tunnel door." .. orTeleport, id.Loc.MOURNER_HIDEOUT_DOOR4, TUNNEL_DOOR)
      :addCoords(TUNNEL_DOOR)
  self.freeGnome = LocStep
    :new(
      self,
      "Climb up the ladder out of the basement, or teleport to Lletya to complete the quest. To free the gnome first, talk to the Head Mourner.",
      id.Loc.MOURNER_HIDEOUT_LADDER1,
      BASEMENT_LADDER
    )
    :addCoords(BASEMENT_LADDER)
    :addDialogStep("Talk about the gnome.", "We should release him.")
  self.outBasementLadder = LocStep:new(
    self,
    "Climb up the ladder out of the basement, or teleport to Lletya to complete the quest.",
    id.Loc.MOURNER_HIDEOUT_LADDER1,
    BASEMENT_LADDER
  ):addCoords(BASEMENT_LADDER)
  self.handInReport = NpcStep
    :new(self, "Talk to Arianwyn in Lletya to finish the quest.", id.NPC.WTL_ARIANWYN_0, ARIANWYN_LLETYA, self.report)
    :addSubSteps(self.outBasementLadder)
  self.backThroughStoneDoor =
    LocStep:new(self, "Go back through the large stone door into the puzzle room.", { id.Loc.WTL_DOOR_OPEN, id.Loc.WTL_DOOR_CLOSED })
  self.portalToTemple = LocStep:new(self, "Take the portal in the puzzle room back to the temple.", id.Loc.WTL_LIGHTPUZZLE_EXIT)
  self.freeGnome:addSubSteps(
    self.backThroughStoneDoor,
    self.portalToTemple,
    self.outStairsDoor,
    self.outGroundStairs,
    self.outSouthStairs,
    self.outOuterStairs,
    self.outEntranceStairs,
    self.outTunnelDoor
  )
  self.mirrorBackRoute = ConditionalStep:new(self, self.rotateMirrorBack)
    :addStep(self.pastStoneDoor, self.backThroughStoneDoor)
    :addStep(self.nearPuzzlePortal, self.portalToTemple)
  self.wayOut = ConditionalStep:new(self, self.handInReport)
    :addStep(self.pastStoneDoor, self.backThroughStoneDoor)
    :addStep(self.nearPuzzlePortal, self.portalToTemple)
    :addStep(self.inPillarRoom, self.outStairsDoor)
    :addStep(self.byTheLightDoor, self.outGroundStairs)
    :addStep(self.onTempleCentreFloor1, self.outSouthStairs)
    :addStep(self.onTempleFloor2, self.outOuterStairs)
    :addStep(self.onTempleFloor1, self.outEntranceStairs)
    :addStep(self.inGnomeCell, self.leaveGnomeCell)
    :addStep(Logic.AND(self.inHqBasement, Logic.NOT(self.gnomeHelped)), self.freeGnome)
    :addStep(self.inHqBasement, self.outBasementLadder)
    :addStep(Logic.OR(self.inTempleEntrance, self.inUnderground), self.outTunnelDoor)
  self.finishUp = ConditionalStep:new(self, self.wayOut)
    :addStep(Logic.AND(self.mirrorToAltarDoor, Logic.OR(self.inPuzzleArea, inLowerTemple)), self.mirrorBackRoute)
end

-- keys are WTL_MAIN_QUEST_VAR values
function WithinTheLight:loadSteps()
  local function viaPuzzleRoom(task) return ConditionalStep:new(self, self.getEnergised):addStep(self.inPuzzleArea, task) end
  return {
    [0] = self.startQuest,
    -- 1 and 2 flash by in the opening talk
    [1] = self.startQuest,
    [2] = self.startQuest,
    [5] = self.preparations,
    [10] = self.toTheTemple,
    [12] = self.investigatePillar,
    [14] = self.useTrinketOnPillar,
    [16] = self.agreeWithArianwyn,
    [18] = self.getEnergised,
    [19] = viaPuzzleRoom(self.searchDeadSlave),
    [20] = viaPuzzleRoom(self.lightPuzzleStart),
    [25] = viaPuzzleRoom(self.solveGreen),
    [30] = viaPuzzleRoom(self.solveRed),
    [35] = viaPuzzleRoom(self.solveColourless),
    [40] = viaPuzzleRoom(self.sharpshooter),
    [42] = ConditionalStep:new(self, viaPuzzleRoom(self.leaveMaze)):addStep(self.report, self.readReport),
    [44] = self.finishUp,
    [45] = self.finishUp,
  }
end

function WithinTheLight:getRequiredItems() return self.itemReqs end

function WithinTheLight:getRecommendedItems() return self.itemRecs end

function WithinTheLight:getQuestRequirements() return self.questReqs end

function WithinTheLight:getSkillRequirements() return self.skillReqs end

function WithinTheLight:getSections()
  return {
    Section:new("Trouble in the temple", {
      self.startQuest,
      self.getNewCrystal,
      self.enterMournerTunnels,
      self.openTunnelDoor,
      self.chantCrystal,
      self.backThroughTunnelDoor,
      self.openGnomeCell,
      self.recruitGnome,
      self.leaveGnomeCell,
      self.offerToFreeGnome,
      self.leaveBasement,
      self.giveOutfit,
      self.giveCrystal,
      self.teleportToTemple,
    }, self.troubleInTheTempleItems),
    Section:new("The death altar", {
      self.climbEntranceStairs,
      self.climbOuterStairs,
      self.descendSouthStairs,
      self.descendGroundStairs,
      self.passLightDoor,
      self.rotateMirrorToAltar,
      self.talkToThorgel,
      self.investigatePillar,
      self.useTrinketOnPillar,
      self.agreeWithArianwyn,
      self.enterDeathRuins,
      self.chargeAtThorgel,
      self.leaveAltar,
      self.rotateMirrorInRun,
      self.climbFirstStairs,
      self.climbNorthStairs,
      self.investigateCrystal,
      self.descendTopStairs,
      self.descendMiddleStairs,
      self.rotateMirrorBackInRun,
      self.touchPillar,
      self.rotateMirrorToRuins,
    }, { self.crystalTrinket, self.deathTalisman }),
    Section:new("Within the light itself", {
      self.searchDeadSlave,
      self.lightPuzzleStart,
      self.solveGreen,
      self.solveRed,
      self.solveColourless,
    }),
    Section:new("Sharpshooter", { self.climbPuzzleLadder, self.shootTarget }),
    Section:new("The passage to Prifddinas", {
      self.backToLadder,
      self.goThroughStoneDoor,
      self.searchMessenger,
      self.readReport,
      self.rotateMirrorBack,
      self.freeGnome,
      self.handInReport,
    }),
  }
end

function WithinTheLight:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.AGILITY, 35000),
    Reward:experience(SkillType.FLETCHING, 20000),
    Reward:experience(SkillType.RANGED, 20000),
    Reward:experience(SkillType.WOODCUTTING, 20000),
    Reward:new("The ability to choose a destination for crystal teleport seeds"),
  }
end

return WithinTheLight
