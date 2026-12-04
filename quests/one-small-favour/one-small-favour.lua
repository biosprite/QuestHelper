local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

-- locations
local SHILOANTIQUESLOC = wp(2834, 2984, 0)
local JUNGLEFORESTERLOC = wp(2867, 2942, 0)
local BRIANLOC = wp(3026, 3247, 0)
local AGGIELOC = wp(3084, 3260, 0)
local HAM_HIDEOUT = wp(3165, 3252, 0)
local HAM_HIDEOUT_LADDERLOC = wp(3149, 9653, 0)
local JOHANHUS_ULSBRECHTLOC = wp(3159, 9617, 0)
local FREDLOC = wp(3205, 3290, 0)
local SETHLOC = wp(3227, 3289, 0)
local HORVIKLOC = wp(3229, 3437, 0)
local APOTHECARYLOC = wp(3195, 3404, 0)
local TASSIELOC = wp(3085, 3410, 0)
local DWARVEN_MINE = wp(3019, 3450, 0)
local DWARVEN_MINE_EXIT_LOC = wp(3019, 9850, 0)
local HAMMERSPIKELOC = wp(2965, 9811, 0)
local SANFEWLOC = wp(2917, 3438, 0)
local BURTHORPE_WWM_CAVE_LOC = wp(2855, 3505, 0)
local CATHERBY_WWM_CAVE_LOC = wp(2822, 3481, 0)
local BLEEMADGELOC = wp(2848, 3493, 1)
local ARHEINLOC = wp(2803, 3426, 0)
local PHANTUWTILOC = wp(2705, 3475, 0)
local GOBLINCAVELOC = wp(2628, 3391, 0)
local MUDPILELOC = wp(2621, 9797, 0)
local SCULPTURELOC = wp(2621, 9835, 0)
local CROMPERTYLOC = wp(2684, 3322, 0)
local PIGEONCAGELOC = wp(2618, 3324, 0)
local TINDELLOC = wp(2678, 3154, 0)
local RANTZLOC = wp(2629, 2979, 0)
local GNORMADIUMLOC = wp(2543, 2971, 0)
local PETRALOC = wp(2621, 9833, 0)
local PHANTUWTILADDERLOC = wp(2699, 3476, 0)
local PHANTUWTILADDERWESTFL1LOC = wp(2699, 3476, 1)
local PHANTUWTILADDERFL1LOC = wp(2715, 3472, 1)
local PHANTUWTILADDERFL3LOC = wp(2715, 3472, 3)
local KR_LADDER_LOC = wp(2715, 3470, 0)
local WEATHERVANELOC = wp(2702, 3476, 3)
local SEERSANVILLOC = wp(2712, 3495, 0)
local GANGSTERDWARFLOC = wp(2969, 9810, 0)
local POTTERYWHEELLOC = wp(3087, 3409, 0)
local POTTERYOVENLOC = wp(3085, 3407, 0)
local POTLOC = wp(3074, 3431, 0)

-- NPCs
local SHILOANTIQUES = id.NPC.SHILOANTIQUES
local JUNGLEFORESTER = { id.NPC.JUNGLEFORESTER_M, id.NPC.JUNGLEFORESTER_F }
local BRIAN = id.NPC.BRIAN
local AGGIE = id.NPC.AGGIE
local JOHANHUS_ULSBRECHT = id.NPC.FAVOUR_JOHANHUS_ULSBRECHT
local FRED = id.NPC.FRED_THE_FARMER
local SETH = id.NPC.FAVOUR_SETH_GROATS
local HORVIK = id.NPC.HORVIK_THE_ARMOURER
local APOTHECARY = id.NPC.APOTHECARY
local TASSIE = id.NPC.FAVOUR_TASSIE_SLIPCAST
local HAMMERSPIKE = id.NPC.FAVOUR_HAMMERSPIKE_STOUTBEARD
local SANFEW = id.NPC.SANFEW
local BLEEMADGE = id.NPC.PILOT_WHITE_WOLF
local ARHEIN = id.NPC.ARHEIN
local PHANTUWTI = id.NPC.FAVOUR_PHANTUWTI_FARSIGHT
local CROMPERTY = { id.NPC.ARDOUNGE_WIZARD, id.NPC.CROMPERTY }
local TINDEL = id.NPC.TINDEL_MARCHANT
local RANTZ = { id.NPC.RANTZ, id.NPC.THCHOMP_RANTZ_MULTI }
local GNORMADIUM = id.NPC.GNORMADIUM_AVLAFRIM
local SLAGILITH = id.NPC.SLAGILITH
local PETRA = id.NPC.FAVOUR_PETRA
local GANGSTERDWARF1 = id.NPC.FAVOUR_GANGSTER_DWARF
local GANGSTERDWARF2 = id.NPC.FAVOUR_GANGSTER_DWARF_2
local GANGSTERDWARF3 = id.NPC.FAVOUR_GANGSTER_DWARF_3

-- Objects
local NORTH_SAPPHIRE = wp(2545, 2974, 0)
local SOUTH_SAPPHIRE = wp(2545, 2969, 0)
local NORTH_OPAL = wp(2548, 2974, 0)
local SOUTH_OPAL = wp(2548, 2969, 0)
local NORTH_RED_TOPAZ = wp(2551, 2974, 0)
local SOUTH_RED_TOPAZ = wp(2551, 2969, 0)
local NORTH_JADE = wp(2554, 2974, 0)
local SOUTH_JADE = wp(2554, 2969, 0)

local LANDING_LIGHTS = {
  id.Loc.FAVOUR_LANDING_LIGHT_BASE,
  id.Loc.FAVOUR_LANDINGLIGHT_BROKEN,
  id.Loc.OSF_MULTI_LANDINGLIGHT_SAPPHIRE_1,
  id.Loc.OSF_MULTI_LANDINGLIGHT_OPAL_1,
  id.Loc.OSF_MULTI_LANDINGLIGHT_REDTOPAZ_1,
  id.Loc.OSF_MULTI_LANDINGLIGHT_JADE_1,
}

local WHEELS = {
  id.Loc.POTTERYWHEEL,
  id.Loc.VIKING_POTTERYWHEEL,
  id.Loc.POT10_VARROCK_POTTERY_WHEEL,
}

local OVENS = {
  id.Loc.POTTERYOVEN,
  id.Loc.VIKING_POTTERYOVEN,
  id.Loc.POT10_VARROCK_POTTERY_OVEN,
  id.Loc.FAI_BARBARIAN_POTTERY_OVEN,
}

---@class OneSmallFavour: QuestHelper
local OneSmallFavour = QuestHelper:new("One Small Favour", "ONE_SMALL_FAVOUR")

---@return nil
function OneSmallFavour:setupRequirements()
  -- Items Required
  self.steelBar = ItemRequirement:new("Steel bars (unnoted)", { id.Obj.STEEL_BAR }, 4)
  self.bronzeBar = ItemRequirement:new("Bronze bar", { id.Obj.BRONZE_BAR }, 1)
  self.ironBar = ItemRequirement:new("Iron bar", { id.Obj.IRON_BAR }, 1)
  self.emptyPot = ItemRequirement:new("Empty pot", { id.Obj.POT_EMPTY }, 1)
  self.pigeonCage =
    ItemRequirement:new("Pigeon cages", { id.Obj.PIGEONS, id.Obj.PIGEONCAGE }, 5):alsoCheckBank():setObtainableDuringQuest(true)
  self.cleanMarrentill = ItemRequirement:new("Clean marrentill", { id.Obj.MARENTILL }, 1)
  self.cleanHarralander = ItemRequirement:new("Clean harralander", { id.Obj.HARRALANDER }, 1)
  self.vialWater = ItemRequirement:new("Vial of water", { id.Obj.VIAL_WATER }, 1)
  self.bluntHatchet = ItemRequirement:new("Blunt hatchet", { id.Obj.FAVOUR_JUNGLEFORESTERAXE_BLUNT }, 1):alsoCheckBank()
  self.steelBarHorvik = ItemRequirement:new("3 steel bars (unnoted)", { id.Obj.STEEL_BAR }, 3)
  self.herbalTincture = ItemRequirement:new("Herbal tincture", { id.Obj.FAVOUR_HERBAL_TINCTURE }, 1):alsoCheckBank()
  self.guthixRest = ItemRequirement:new("Guthix rest", { id.Obj.CUP_GUTHIX_REST_3 }, 1)

  -- Intermediate quest items
  self.harralanderMixture = ItemRequirement:new("Harralander in a vial of water", { id.Obj.HARRALANDERVIAL }, 1)
  self.stodgyMattress = ItemRequirement:new("Stodgy mattress", { id.Obj.FAVOUR_MATRESS_STODGY }):alsoCheckBank()
  self.coins100 = ItemRequirement:new("Coins", { id.Obj.COINS }, 100):includeMoneyPouch()
  self.coins200 = ItemRequirement:new("Coins", { id.Obj.COINS }, 200):includeMoneyPouch()
  self.coins300 = ItemRequirement:new("Coins", { id.Obj.COINS }, 300):includeMoneyPouch()
  self.coins400 = ItemRequirement:new("Coins", { id.Obj.COINS }, 400):includeMoneyPouch()
  self.coins500 = ItemRequirement:new("Coins", { id.Obj.COINS }, 500):includeMoneyPouch()
  self.uncutSapphire = ItemRequirement:new("Uncut sapphire", { id.Obj.UNCUT_SAPPHIRE }):setHighlightInInventory(true)
  self.cutSapphire = ItemRequirement:new("Sapphire", { id.Obj.SAPPHIRE }):setHighlightInInventory(true)
  self.uncutOpal = ItemRequirement:new("Uncut opal", { id.Obj.UNCUT_OPAL }):setHighlightInInventory(true)
  self.cutOpal = ItemRequirement:new("Opal", { id.Obj.OPAL }):setHighlightInInventory(true)
  self.uncutRedTopaz = ItemRequirement:new("Uncut red topaz", { id.Obj.UNCUT_RED_TOPAZ }):setHighlightInInventory(true)
  self.cutRedTopaz = ItemRequirement:new("Red topaz", { id.Obj.RED_TOPAZ }):setHighlightInInventory(true)
  self.uncutJade = ItemRequirement:new("Uncut jade", { id.Obj.UNCUT_JADE }):setHighlightInInventory(true)
  self.cutJade = ItemRequirement:new("Jade", { id.Obj.JADE }):setHighlightInInventory(true)
  self.comfyMattress = ItemRequirement:new("Comfy mattress", { id.Obj.FAVOUR_MATRESS_COMFY }):alsoCheckBank()
  self.ironOxide = ItemRequirement:new("Iron oxide", { id.Obj.FAVOUR_IRON_OXIDE }):alsoCheckBank()
  self.animateRockSpell = ItemRequirement:new("Animate rock spell", { id.Obj.FAVOUR_ANIMATE_ROCK }):alsoCheckBank()
  self.brokenVane1 =
    ItemRequirement:new("Broken vane part", { id.Obj.FAVOUR_DIRECTIONALS_BROKEN }):alsoCheckBank():setHighlightInInventory(true)
  self.directionals =
    ItemRequirement:new("Directionals", { id.Obj.FAVOUR_DIRECTIONALS_FIXED }):alsoCheckBank():setHighlightInInventory(true)
  self.brokenVane2 =
    ItemRequirement:new("Broken vane part", { id.Obj.FAVOUR_ORNAMENT_BROKEN }):alsoCheckBank():setHighlightInInventory(true)
  self.ornament = ItemRequirement:new("Ornament", { id.Obj.FAVOUR_ORNAMENT_FIXED }):alsoCheckBank():setHighlightInInventory(true)
  self.brokenVane3 = ItemRequirement:new("Broken vane part", { id.Obj.FAVOUR_PILLAR_BROKEN }):alsoCheckBank():setHighlightInInventory(true)
  self.weatherVanePillar =
    ItemRequirement:new("Weathervane pillar", { id.Obj.FAVOUR_PILLAR_FIXED }):alsoCheckBank():setHighlightInInventory(true)
  self.oneSteelBar = ItemRequirement:new("Steel bar (unnoted)", { id.Obj.STEEL_BAR }, 1)
  self.weatherReport = ItemRequirement:new("Weather report", { id.Obj.FAVOUR_WEATHER_REPORT }):alsoCheckBank():setHighlightInInventory(true)
  self.softClay = ItemRequirement:new("Soft clay", { id.Obj.SOFTCLAY }, 1):setObtainableDuringQuest(true):alsoCheckBank()
  self.unfiredPotLid = ItemRequirement:new("Unfired pot lid", { id.Obj.POTLID_UNFIRED }, 1):setHighlightInInventory(true)
  self.potLid = ItemRequirement:new("Pot lid", { id.Obj.POTLID }, 1):setHighlightInInventory(true)
  self.airtightPot = ItemRequirement:new("Airtight pot", { id.Obj.FAVOUR_AIRTIGHT_POT }, 1)
  self.breathingSalts = ItemRequirement:new("Breathing salts", { id.Obj.FAVOUR_BREATHING_SALTS }, 1):alsoCheckBank()
  self.chickenCages = ItemRequirement:new("Chicken cage", { id.Obj.FAVOUR_CHICKEN_CAGE }, 5):alsoCheckBank()
  self.chickenCages1 = self.chickenCages:quantity(1)
  self.chickenCages2 = self.chickenCages:quantity(2)
  self.chickenCages3 = self.chickenCages:quantity(3)
  self.chickenCages4 = self.chickenCages:quantity(4)
  self.pigeonCage1 = self.pigeonCage:quantity(1)
  self.pigeonCage2 = self.pigeonCage:quantity(2)
  self.pigeonCage3 = self.pigeonCage:quantity(3)
  self.pigeonCage4 = self.pigeonCage:quantity(4)
  self.sharpenedHatchet = ItemRequirement:new("Sharpened hatchet", { id.Obj.FAVOUR_JUNGLEFORESTERAXE_SHARP }, 1):alsoCheckBank()
  self.redMahoganyLogs = ItemRequirement:new("Red mahogany logs", { id.Obj.FAVOUR_MAHOGANY_LOG }, 1):alsoCheckBank()

  self.itemReqs = {
    self.steelBar,
    self.bronzeBar,
    self.ironBar,
    self.emptyPot,
    self.pigeonCage,
    self.cleanMarrentill,
    self.cleanHarralander,
    self.vialWater,
  }
  -- Recommended Items
  self.frAndGg = ItemRequirement:new("Access to fairy rings and the gnome glider system")
  self.lodestones = ItemRequirement:new("Activated Port Sarim, Taverly, and Falador lodestone (or Edgeville lodestone)")
  self.kinship = ItemRequirement:new("A ring of kinship or other bank teleport")
  self.skullSceptre = ItemRequirement:new("Skull sceptre for Barbarian Village teleport")
  self.returning = ItemRequirement:new("Disk of returning from the Gower Quest to easily reach the Dwarven mines")
  self.lockpick = ItemRequirement:new("lockpick", { id.Obj.LOCKPICK }, 1)
  self.prayerPot = ItemRequirement:new("Prayer potions for the fight with Slagilith")
  self.coinsOrGems = ItemRequirement:new("Around 2,000 coins or 2 each of opal, jade and red topaz to replace crushed gems")

  self.itemRecs = {
    self.frAndGg,
    self.lodestones,
    self.kinship,
    self.skullSceptre,
    self.returning,
    self.lockpick,
    self.prayerPot,
    self.coinsOrGems,
  }

  -- Skill Requirements
  self.agilityReq = SkillRequirement:new(SkillType.AGILITY, 36, false, "36 Agility")
  self.craftingReq = SkillRequirement:new(SkillType.CRAFTING, 25, false, "25 Crafting")
  self.herbloreReq = SkillRequirement:new(SkillType.HERBLORE, 18, false, "18 Herblore")
  self.smithingReq = SkillRequirement:new(SkillType.SMITHING, 30, false, "30 Smithing")

  self.skillReqs = {
    self.agilityReq,
    self.craftingReq,
    self.herbloreReq,
    self.smithingReq,
  }

  -- Quest Requirements
  self.druidicRitualReq = QuestRequirement:new("DRUIDIC_RITUAL", "Druidic Ritual")

  -- Chat Exceptions
  self.sanfewDwarfChatOptionVisible = WidgetTextRequirement:new("interface", {
    id.Interface.CHOICE_V2,
    id.Interface.CHOICE_V2_OVERLAY,
    id.Interface.CHOICE_V2_FREM,
  }, {
    "A Dwarf I know wants to become an initiate.",
  }, true, false)

  -- Light States

  -- Gems taken from landing lights
  self.northSapphireTaken = VarRequirement:new("LANDINGLIGHT4", 1)
  self.southSapphireTaken = VarRequirement:new("LANDINGLIGHT8", 1)

  self.northOpalTaken = VarRequirement:new("LANDINGLIGHT3", 1)
  self.southOpalTaken = VarRequirement:new("LANDINGLIGHT7", 1)

  self.northRedTopazTaken = VarRequirement:new("LANDINGLIGHT2", 1)
  self.southRedTopazTaken = VarRequirement:new("LANDINGLIGHT6", 1)

  self.northJadeTaken = VarRequirement:new("LANDINGLIGHT1", 1)
  self.southJadeTaken = VarRequirement:new("LANDINGLIGHT5", 1)

  -- Landing lights repaired
  self.northSapphireFixed = VarRequirement:new("SAPPHIRELIGHT1", 1)
  self.southSapphireFixed = VarRequirement:new("SAPPHIRELIGHT2", 1)

  self.northOpalFixed = VarRequirement:new("OPALLIGHT1", 1)
  self.southOpalFixed = VarRequirement:new("OPALLIGHT2", 1)

  self.northRedTopazFixed = VarRequirement:new("TOPAZLIGHT1", 1)
  self.southRedTopazFixed = VarRequirement:new("TOPAZLIGHT2", 1)

  self.northJadeFixed = VarRequirement:new("JADELIGHT1", 1)
  self.southJadeFixed = VarRequirement:new("JADELIGHT2", 1)

  self.allLandingLightsFixed = VarRequirement:new("ALL_LIGHTS_FIXED", 1)

  -- NPC Presence
  self.slagilithPresent = NpcRequirement:new("Slagilith is present", SLAGILITH)

  -- Weather Vane
  self.addedOrnament = VarRequirement:new("ORNAMENTFIXED", 1)
  self.addedDirectionals = VarRequirement:new("DIRECTIONALSFIXED", 1)
  self.addedWeatherVanePillar = VarRequirement:new("ROTATINGPILLARFIXED", 1)

  self.hasOrUsedDirectionals = Logic.OR(self.addedDirectionals, self.directionals:alsoCheckBank())

  self.hasOrUsedOrnaments = Logic.OR(self.addedOrnament, self.ornament:alsoCheckBank())

  self.hasOrUsedWeatherVanePillar = Logic.OR(self.addedWeatherVanePillar, self.weatherVanePillar:alsoCheckBank())

  -- Use copies for the broken parts so the anvil steps still require the
  -- physical item in the backpack, while replacement logic also checks bank.
  self.brokenVane1InInventoryOrBank = self.brokenVane1:copy():alsoCheckBank()
  self.brokenVane2InInventoryOrBank = self.brokenVane2:copy():alsoCheckBank()
  self.brokenVane3InInventoryOrBank = self.brokenVane3:copy():alsoCheckBank()

  self.missingDirectionals = Logic.NOR(self.addedDirectionals, self.brokenVane1InInventoryOrBank, self.directionals)
  self.missingOrnament = Logic.NOR(self.addedOrnament, self.brokenVane2InInventoryOrBank, self.ornament)
  self.missingWeatherVanePillar = Logic.NOR(self.addedWeatherVanePillar, self.brokenVane3InInventoryOrBank, self.weatherVanePillar)
  self.missingAnyVanePart = Logic.OR(self.missingDirectionals, self.missingOrnament, self.missingWeatherVanePillar)

  self.coinsForSpareVanePart = ItemRequirement:new("335 coins for each missing vane part", { id.Obj.COINS }, 335):includeMoneyPouch()

  self.guthixRestGivenToGnome = VarRequirement:new("TIDY_GUTHIX_REST_TEA_CHECK", 1)
end

---@return nil
function OneSmallFavour:setupZones()
  self.hamHideoutZone = Zone:new(wp(3146, 9606, 0), wp(3188, 9653, 0))
  self.dwarvenMineWestZone = Zone:new(wp(2960, 9804, 0), wp(2975, 9820, 0))
  self.dwarvenMineEastZone = Zone:new(wp(2976, 9730, 0), wp(3066, 9854, 0))
  self.whiteWolfMountain = Zone:new(wp(2824, 3468, 1), wp(2856, 3527, 1))
  self.goblinCaveZone = Zone:new(wp(2560, 9792, 0), wp(2623, 9855, 0))
  self.phantuwtiHouseFl1 = Zone:new(wp(2699, 3469, 1), wp(2716, 3476, 1))
  self.phantuwtiHouseFl2 = Zone:new(wp(2699, 3469, 3), wp(2716, 3476, 3))
end

---@return nil
function OneSmallFavour:setupSteps()
  -- conditions the branches read
  self.inHamHideout = ZoneRequirement:new(self.hamHideoutZone)
  self.inDwarvenMineWestZone = ZoneRequirement:new(self.dwarvenMineWestZone)
  self.inDwarvenMineEastZone = ZoneRequirement:new(self.dwarvenMineEastZone)
  self.inDwarvenMine = Logic.OR(self.inDwarvenMineWestZone, self.inDwarvenMineEastZone)
  self.inWhiteWolf = ZoneRequirement:new(self.whiteWolfMountain)
  self.inGoblinCave = ZoneRequirement:new(self.goblinCaveZone)
  self.inPhantuwtiHouseFl1 = ZoneRequirement:new(self.phantuwtiHouseFl1)
  self.inPhantuwtiHouseFl2 = ZoneRequirement:new(self.phantuwtiHouseFl2)

  -- Karamja
  -- Begin Quest
  self.speakToYanniSalika = NpcStep
    :new(self, "Talk to Yanni Salika in Shilo Village (north of the bridge).", SHILOANTIQUES, SHILOANTIQUESLOC)
    :addDialogStep("Is there anything else interesting to do around here?", "Ok, see you in a tick!", "Accept Quest")

  -- Speak to Jungle Forester
  self.speakToJungleForester = NpcStep:new(
    self,
    "Talk to one of the jungle foresters south of the village. You will receive their blunt hatchet.",
    JUNGLEFORESTER,
    JUNGLEFORESTERLOC
  ):addDialogStep("I need to talk to you about red mahogany.", "Ok, I'll take your hatchet to get it sharpened.")

  -- Asgarnia and Misthalin

  -- Speak to Brian
  self.speakToBrian =
    NpcStep
      :new(self, "Speak to Brian in Port Sarim. Make sure he takes the blunt hatchet before you leave.", BRIAN, BRIANLOC, self.bluntHatchet)
      :addDialogStep("Do you sharpen hatchets?")
      :addDialogStepWithExclusion(
        "Look, can you sharpen this cursed hatchet or what?",
        DialogRequirement:new("Look, can you sharpen this cursed hatchet or what?", true, true)
      )
      :addDialogStepWithExclusions("Ok, ok, I'll do it! I'll go and see Aggie.")

  self.recoverBluntHatchet = NpcStep:new(
    self,
    "Speak to one of the jungle foresters south of Shilo Village to receive another blunt hatchet.",
    JUNGLEFORESTER,
    JUNGLEFORESTERLOC
  ):addDialogStep("I've lost your unsharpened hatchet, I need a new one.")

  self.continueToBrian = ConditionalStep:new(self, self.speakToBrian):addStep(Logic.NOT(self.bluntHatchet), self.recoverBluntHatchet)

  self.speakToBrian:addSubSteps(self.recoverBluntHatchet)

  -- Speak to Aggie
  self.speakToAggie = NpcStep:new(self, "Speak to Aggie, the witch in Draynor Village.", AGGIE, AGGIELOC):addDialogStep(
    "Ask about something else.",
    "Talk about One Small Favour.",
    "Let me guess, you're going to ask me to do you a favour?",
    "Oh, Ok, I'll see if I can find Jimmy."
  )

  -- Ham Hideout
  self.enterHamHideout = LocStep:parent(
    self,
    "Go to the H.A.M. Hideout (north-west of Lumbridge Castle). Pick the lock on the trapdoor and climb down.",
    id.Loc.HAM_MULTI_TRAPDOOR,
    HAM_HIDEOUT
  )
  self.speakToJohanhus =
    NpcStep:new(self, "Head to the middle southern cavern and speak to Johanhus Ulsbrecht.", JOHANHUS_ULSBRECHT, JOHANHUS_ULSBRECHTLOC)
      :addDialogStep(
        "One Small Favour",
        "I'm looking for Jimmy the Chisel.",
        "And I suppose you need me to do you a favour?",
        "Ok, Jimmy has to be worth more than a few scrawny chickens!"
      )
  self.hamHideout = ConditionalStep:new(self, self.enterHamHideout):addStep(self.inHamHideout, self.speakToJohanhus)
  -- Speak to Fred
  self.speakToFred = NpcStep:new(self, "Talk to Fred the Farmer in the house of the sheep's pen in Lumbridge.", FRED, FREDLOC)
    :addDialogStep("I need to talk to you about Jimmy.")

  self.leaveHamHideoutForFred = LocStep:new(
    self,
    "Climb the ladder to leave the H.A.M. Hideout, then go to Fred the Farmer.",
    id.Loc.OSF_HAM_LADDER,
    HAM_HIDEOUT_LADDERLOC
  )

  self.returnToFred = ConditionalStep:new(self, self.speakToFred):addStep(self.inHamHideout, self.leaveHamHideoutForFred)

  self.speakToFred:addSubSteps(self.leaveHamHideoutForFred)

  -- Speak to Seth
  self.speakToSeth = NpcStep
    :new(
      self,
      "Talk with Seth Groats in the house of the chickens' pen in Lumbridge. (Back on the east side of the river across from the sheep's pen)",
      SETH,
      SETHLOC
    )
    :addDialogStep("Oh, ok! I guess it's not that much further to Varrock!")

  -- Speak to Horvik
  self.speakToHorvik = NpcStep
    :new(
      self,
      "Take 3 steel bars (cannot be noted) to Horik in the platebody shop in Varrock (north-east of the central fountain), who is ill and needs a herbal tincture.",
      HORVIK,
      HORVIKLOC,
      self.steelBarHorvik
    )
    :addDialogStep(
      "Talk about One Small Favour.",
      "Hi, I need to talk to you about chicken cages!",
      "Ok, I guess one good turn deserves another."
    )

  -- Speak to Apothecary
  self.speakToApothecary =
    NpcStep:new(self, "Speak to the Apothecary, located in south-west Varrock, at the potion icon.", APOTHECARY, APOTHECARYLOC)
      :addDialogStep(
        "Talk about One Small Favour.",
        "Horvik is ill, I need herbal tincture.",
        "Horvik is ill, I need breathing salts and herbal tincture."
      )

  self.speakToApothecary2 = NpcStep:new(self, "Speak to the Apothecary again.", APOTHECARY, APOTHECARYLOC)
    :addDialogStep("Talk about One Small Favour.", "Horvik is ill, I need breathing salts.")

  self.speakToApothecary3 = NpcStep:new(self, "Continue conversation with Apothecary", APOTHECARY, APOTHECARYLOC):addDialogStep(
    "Talk about One Small Favour",
    "Horvik is ill, I need breathing salts.",
    "Oh, ok, I guess it's not that far to the Barbarian Village."
  )

  -- Speak to Tassie
  self.speakToTassie = NpcStep
    :new(
      self,
      "Go to Barbarian Village (also called Gunnarsgrunn) and talk to Tassie Slipcast, located within the pottery building in the south-east.",
      TASSIE,
      TASSIELOC
    )
    :addDialogStep("Ok, I'll deal with Hammerspike!")

  -- Hammerspike
  self.enterDwarvenMine = LocStep:new(self, "Enter the Dwarven Mine using any entrance.", {
    id.Loc.ICEMT_MINE_LADDER_TOP,
    id.Loc.ICEMT_MINE_STAIRS_TOP,
    id.Loc.MININGGUILDLADDER,
  }, DWARVEN_MINE):allowMultipleHighlights(true)
  self.speakToHammerspike = NpcStep
    :new(
      self,
      'Find Hammerspike Stoutbeard in the Dwarven Mines on the far west side ("Hammerspike\'s hangout" on the map). Ask him about Tassie Slipcast.',
      HAMMERSPIKE,
      HAMMERSPIKELOC
    )
    :addDialogStep("Have you always been a gangster?", "Ok, another favour...I think I can manage that.")
    :addSubSteps(self.enterDwarvenMine)
  self.dwarvenMine = ConditionalStep:new(self, self.enterDwarvenMine):addStep(self.inDwarvenMine, self.speakToHammerspike)

  -- Speak to Sanfew
  self.speakToSanfew = NpcStep:new(
    self,
    "Go to Taverley and talk with Sanfew, located in the house slightly south-west of Pikkupstix's Summoning Shop.",
    SANFEW,
    SANFEWLOC,
    self.druidicRitualReq
  )
    :addDialogStep("Are you taking any new initiates?")
    :addDialogStepWithExclusion("Do you accept dwarves?", self.sanfewDwarfChatOptionVisible)
    :addDialogStepWithExclusions("A dwarf I know wants to become an initiate.")
    :addDialogStep("Yep, it's a deal.")

  self.leaveDwarvenMineForSanfew = LocStep:new(
    self,
    "Leave the Dwarven Mine using the ladder, then go to Sanfew in Taverley.",
    id.Loc.ESS002_LADDER,
    DWARVEN_MINE_EXIT_LOC
  )

  self.returnToSanfew = ConditionalStep:new(self, self.speakToSanfew):addStep(self.inDwarvenMine, self.leaveDwarvenMineForSanfew)

  self.speakToSanfew:addSubSteps(self.leaveDwarvenMineForSanfew)

  -- Make Guthix Rest Potion
  self.addHarralander = DetailedStep:new(
    self,
    "Use the clean harralander on the vial of water.",
    nil,
    self.cleanHarralander:copy():setHighlightInInventory(true),
    self.vialWater:copy():setHighlightInInventory(true)
  )

  self.addMarrentill = DetailedStep:new(
    self,
    "Use the clean marrentill on the harralander mixture.",
    nil,
    self.cleanMarrentill:copy():setHighlightInInventory(true),
    self.harralanderMixture:copy():setHighlightInInventory(true)
  )

  self.makeGuthixRest = ConditionalStep:new(self, self.addHarralander):addStep(self.harralanderMixture, self.addMarrentill)

  -- Continue Dialog with Captain Bleemadge
  self.speakToBleemadge = NpcStep:new(self, "Continue the conversation with Captain Bleemadge.", BLEEMADGE, BLEEMADGELOC)
    :addDialogStep("How was that potion?", "Ok, I'll go and get you some T.R.A.S.H.")

  -- Give Guthix Rest to Captain Bleemadge
  self.enterWhiteWolf = LocStep:new(
    self,
    "Travel to White Wolf Mountain by using the cave southwest of the Burthorpe lodestone.",
    id.Loc.WWM_CAVE,
    BURTHORPE_WWM_CAVE_LOC
  )
  self.onWhiteWolf = NpcStep:new(
    self,
    "Head south towards the gnome glider and speak to Captain Bleemadge. Right-click to talk to him. Give him the Guthix rest.",
    BLEEMADGE,
    BLEEMADGELOC,
    self.guthixRest
  ):addDialogStep("I have a special potion here for you from Sanfew!")
  self.giveGuthixRestToBleemadge = ConditionalStep:new(self, self.enterWhiteWolf)
    :addStep(self.guthixRestGivenToGnome, self.speakToBleemadge)
    :addStep(self.inWhiteWolf, self.onWhiteWolf)

  -- Kandarin
  -- Speak to Arhein
  self.speakToArhein = NpcStep:new(
    self,
    "Travel to Catherby and speak to Arhein on the docks. If you need an empty pot, purchase it from Arhein's Store.",
    ARHEIN,
    ARHEINLOC
  ):addDialogStep("I need to talk T.R.A.S.H to you.", "Yes, Ok, I'll do it!")

  -- Speak to Phantuwti Fanstuwi Farsight
  self.speakToPhantuwti =
    NpcStep
      :new(self, "Go to Seers' Village and speak to Phantuwti Fanstuwi Farsight, south-east of the lodestone.", PHANTUWTI, PHANTUWTILOC)
      :addDialogStep("Hi, can you give me a weather forecast?", "What can I do to help?", "Yes, Ok, I'll do it.")

  -- Enter Goblin Cave
  self.enterGoblinCave = LocStep:new(self, "Enter the Goblin Cave south-east of the fishing guild.", id.Loc.MCANNONCAVE, GOBLINCAVELOC)

  -- Search the sculpture
  self.searchSculpture = LocStep:new(self, "Go north and search the sculpture.", id.Loc.FAVOUR_LADY_IN_WALL, SCULPTURELOC)

  self.goblinCave = ConditionalStep:new(self, self.enterGoblinCave):addStep(self.inGoblinCave, self.searchSculpture)

  -- Speak to Wizard Cromperty
  self.speakToCromperty =
    NpcStep:new(self, "Go to Ardougne and speak to Wizard Cromperty, located north-east from the market.", CROMPERTY, CROMPERTYLOC)
      :addDialogStep(
        "I need to talk to you about a girl stuck in some rock!",
        "Oh! Ok, one more 'small favour' isn't going to kill me...I hope!"
      )

  self.leaveGoblinCaveForCromperty = LocStep:new(
    self,
    "Climb over the mud pile to leave the Goblin Cave, then go to Wizard Cromperty in Ardougne.",
    id.Loc.MCANMUDPILE,
    MUDPILELOC
  )

  self.returnToCromperty = ConditionalStep:new(self, self.speakToCromperty):addStep(self.inGoblinCave, self.leaveGoblinCaveForCromperty)

  self.speakToCromperty:addSubSteps(self.leaveGoblinCaveForCromperty)

  -- Get Pigeon Cages and Speak to Tindel Marchant
  self.speakToTindel = NpcStep
    :new(
      self,
      "Go to Port Khazard (teleport to Catherby and use a charter to Port Khazard or teleport to the Yanille lodestone, run east through town then north) and talk to Tindel Marchant on the southern pier.",
      TINDEL,
      TINDELLOC
    )
    :addDialogStep("Ask about iron oxide.", "Ok, I'll do it!")

  self.getPigeonCages = ObjStep
    :new(
      self,
      "Pick up five full pigeon cages from the back yard of the first house south of the north-western bank in Ardougne. There are three cages that will respawn immediately.",
      id.Obj.PIGEONS,
      PIGEONCAGELOC,
      self.pigeonCage:copy()
    )
    :setAllowMultiple(true)

  local needPigeonCages = ConditionalStep:gated(self, self.pigeonCage, self.speakToTindel)

  self.getCagesThenSpeakToTindel = needPigeonCages(self.getPigeonCages)

  -- Speak to Rantz
  self.speakToRantz = NpcStep
    :new(self, "Go to the Feldip Hills and talk to Rantz, located to the far east of fairy ring AKS.", RANTZ, RANTZLOC)
    :addDialogStep("I need to talk to you about a mattress.", "Ok, I'll see what I can do.")

  -- Speak to Gnormadium
  self.speakToGnormadium =
    NpcStep:new(self, "Go west to the gnome glider and right-click to talk to Gnormadium Avlafrim.", GNORMADIUM, GNORMADIUMLOC)
      :addDialogStep("Rantz said I should come and help you finish this project.", "Yes, I'll take a look at them.")

  -- Fix Landing Lights
  -- North Sapphire
  self.searchNorthSapphire = LocStep:new(self, "Search the northern sapphire landing light.", LANDING_LIGHTS, NORTH_SAPPHIRE)
    :addCoords(NORTH_SAPPHIRE)

  self.cutNorthSapphire = DetailedStep:new(self, "Cut the uncut sapphire from the northern landing light.", nil, self.uncutSapphire:copy())

  self.fixNorthSapphire =
    LocStep
      :new(self, "Use the cut sapphire on the northern sapphire landing light.", LANDING_LIGHTS, NORTH_SAPPHIRE, self.cutSapphire:copy())
      :addCoords(NORTH_SAPPHIRE)
      :addIcon(id.Obj.SAPPHIRE)

  self.prepareNorthSapphire = ConditionalStep:new(self, self.cutNorthSapphire):addStep(self.cutSapphire, self.fixNorthSapphire)

  self.completeNorthSapphire = ConditionalStep:new(self, self.searchNorthSapphire)
    :addStep(self.northSapphireTaken, self.prepareNorthSapphire)

  -- South Sapphire
  self.searchSouthSapphire = LocStep:new(self, "Search the southern sapphire landing light.", LANDING_LIGHTS, SOUTH_SAPPHIRE)
    :addCoords(SOUTH_SAPPHIRE)

  self.cutSouthSapphire = DetailedStep:new(self, "Cut the uncut sapphire from the southern landing light.", nil, self.uncutSapphire:copy())

  self.fixSouthSapphire =
    LocStep
      :new(self, "Use the cut sapphire on the southern sapphire landing light.", LANDING_LIGHTS, SOUTH_SAPPHIRE, self.cutSapphire:copy())
      :addCoords(SOUTH_SAPPHIRE)
      :addIcon(id.Obj.SAPPHIRE)

  self.prepareSouthSapphire = ConditionalStep:new(self, self.cutSouthSapphire):addStep(self.cutSapphire, self.fixSouthSapphire)

  self.completeSouthSapphire = ConditionalStep:new(self, self.searchSouthSapphire)
    :addStep(self.southSapphireTaken, self.prepareSouthSapphire)

  -- North Opal
  self.searchNorthOpal = LocStep:new(self, "Search the northern opal landing light.", LANDING_LIGHTS, NORTH_OPAL):addCoords(NORTH_OPAL)

  self.cutNorthOpal = DetailedStep:new(self, "Cut the uncut opal from the northern landing light.", nil, self.uncutOpal:copy())

  self.fixNorthOpal = LocStep
    :new(self, "Use the cut opal on the northern opal landing light.", LANDING_LIGHTS, NORTH_OPAL, self.cutOpal:copy())
    :addCoords(NORTH_OPAL)
    :addIcon(id.Obj.OPAL)

  self.prepareNorthOpal = ConditionalStep:new(self, self.cutNorthOpal):addStep(self.cutOpal, self.fixNorthOpal)

  self.completeNorthOpal = ConditionalStep:new(self, self.searchNorthOpal):addStep(self.northOpalTaken, self.prepareNorthOpal)

  -- South Opal
  self.searchSouthOpal = LocStep:new(self, "Search the southern opal landing light.", LANDING_LIGHTS, SOUTH_OPAL):addCoords(SOUTH_OPAL)

  self.cutSouthOpal = DetailedStep:new(self, "Cut the uncut opal from the southern landing light.", nil, self.uncutOpal:copy())

  self.fixSouthOpal = LocStep
    :new(self, "Use the cut opal on the southern opal landing light.", LANDING_LIGHTS, SOUTH_OPAL, self.cutOpal:copy())
    :addCoords(SOUTH_OPAL)
    :addIcon(id.Obj.OPAL)

  self.prepareSouthOpal = ConditionalStep:new(self, self.cutSouthOpal):addStep(self.cutOpal, self.fixSouthOpal)

  self.completeSouthOpal = ConditionalStep:new(self, self.searchSouthOpal):addStep(self.southOpalTaken, self.prepareSouthOpal)

  -- North Red Topaz
  self.searchNorthRedTopaz = LocStep:new(self, "Search the northern red topaz landing light.", LANDING_LIGHTS, NORTH_RED_TOPAZ)
    :addCoords(NORTH_RED_TOPAZ)
    :addIcon(id.Obj.RED_TOPAZ)

  self.cutNorthRedTopaz = DetailedStep:new(self, "Cut the uncut red topaz from the northern landing light.", nil, self.uncutRedTopaz:copy())

  self.fixNorthRedTopaz =
    LocStep
      :new(self, "Use the cut red topaz on the northern red topaz landing light.", LANDING_LIGHTS, NORTH_RED_TOPAZ, self.cutRedTopaz:copy())
      :addCoords(NORTH_RED_TOPAZ)

  self.prepareNorthRedTopaz = ConditionalStep:new(self, self.cutNorthRedTopaz):addStep(self.cutRedTopaz, self.fixNorthRedTopaz)

  self.completeNorthRedTopaz = ConditionalStep:new(self, self.searchNorthRedTopaz)
    :addStep(self.northRedTopazTaken, self.prepareNorthRedTopaz)

  -- South Red Topaz
  self.searchSouthRedTopaz = LocStep:new(self, "Search the southern red topaz landing light.", LANDING_LIGHTS, SOUTH_RED_TOPAZ)
    :addCoords(SOUTH_RED_TOPAZ)

  self.cutSouthRedTopaz = DetailedStep:new(self, "Cut the uncut red topaz from the southern landing light.", nil, self.uncutRedTopaz:copy())

  self.fixSouthRedTopaz =
    LocStep
      :new(self, "Use the cut red topaz on the southern red topaz landing light.", LANDING_LIGHTS, SOUTH_RED_TOPAZ, self.cutRedTopaz:copy())
      :addCoords(SOUTH_RED_TOPAZ)
      :addIcon(id.Obj.RED_TOPAZ)

  self.prepareSouthRedTopaz = ConditionalStep:new(self, self.cutSouthRedTopaz):addStep(self.cutRedTopaz, self.fixSouthRedTopaz)

  self.completeSouthRedTopaz = ConditionalStep:new(self, self.searchSouthRedTopaz)
    :addStep(self.southRedTopazTaken, self.prepareSouthRedTopaz)

  -- North Jade
  self.searchNorthJade = LocStep:new(self, "Search the northern jade landing light.", LANDING_LIGHTS, NORTH_JADE):addCoords(NORTH_JADE)

  self.cutNorthJade = DetailedStep:new(self, "Cut the uncut jade from the northern landing light.", nil, self.uncutJade:copy())

  self.fixNorthJade = LocStep
    :new(self, "Use the cut jade on the northern jade landing light.", LANDING_LIGHTS, NORTH_JADE, self.cutJade:copy())
    :addCoords(NORTH_JADE)
    :addIcon(id.Obj.JADE)

  self.prepareNorthJade = ConditionalStep:new(self, self.cutNorthJade):addStep(self.cutJade, self.fixNorthJade)

  self.completeNorthJade = ConditionalStep:new(self, self.searchNorthJade):addStep(self.northJadeTaken, self.prepareNorthJade)

  -- South Jade
  self.searchSouthJade = LocStep:new(self, "Search the southern jade landing light.", LANDING_LIGHTS, SOUTH_JADE):addCoords(SOUTH_JADE)

  self.cutSouthJade = DetailedStep:new(self, "Cut the uncut jade from the southern landing light.", nil, self.uncutJade:copy())

  self.fixSouthJade = LocStep
    :new(self, "Use the cut jade on the southern jade landing light.", LANDING_LIGHTS, SOUTH_JADE, self.cutJade:copy())
    :addCoords(SOUTH_JADE)
    :addIcon(id.Obj.JADE)

  self.prepareSouthJade = ConditionalStep:new(self, self.cutSouthJade):addStep(self.cutJade, self.fixSouthJade)

  self.completeSouthJade = ConditionalStep:new(self, self.searchSouthJade):addStep(self.southJadeTaken, self.prepareSouthJade)

  -- Speak to Gnormadium Again
  self.speakToGnormadiumAgain = NpcStep:new(self, "Talk to the gnome again.", GNORMADIUM, GNORMADIUMLOC)
    :addDialogStep("I've fixed all the lights!")

  -- Master landing-light conditional. Keep the aggregate completion varbit
  -- first so it wins even if an individual light varbit updates late.
  self.fixLandingLights = ConditionalStep:new(self, self.speakToGnormadiumAgain)
    :addStep(self.allLandingLightsFixed, self.speakToGnormadiumAgain)
    :addStep(Logic.NOT(self.northSapphireFixed), self.completeNorthSapphire)
    :addStep(Logic.NOT(self.southSapphireFixed), self.completeSouthSapphire)
    :addStep(Logic.NOT(self.northOpalFixed), self.completeNorthOpal)
    :addStep(Logic.NOT(self.southOpalFixed), self.completeSouthOpal)
    :addStep(Logic.NOT(self.northRedTopazFixed), self.completeNorthRedTopaz)
    :addStep(Logic.NOT(self.southRedTopazFixed), self.completeSouthRedTopaz)
    :addStep(Logic.NOT(self.northJadeFixed), self.completeNorthJade)
    :addStep(Logic.NOT(self.southJadeFixed), self.completeSouthJade)

  -- Replacement Stodgy Mattress if Player doesn't have it
  self.reclaimStodgyMattress =
    NpcStep:new(self, "Return to Tindel with 100 coins to obtain another stodgy mattress.", TINDEL, TINDELLOC, self.coins100)
      :addDialogStep("Ask about mattress.", "Ok, here's 100 coins for another mattress...")

  -- Speak to Rantz Again
  self.speakToRantzAgain = NpcStep:new(self, "Go back to Rantz to receive a comfy mattress.", RANTZ, RANTZLOC, self.stodgyMattress)
    :addDialogStep("Ok, I've helped that Gnome, he shouldn't bother you anymore.")

  self.speakToRantzAgain:addSubSteps(self.reclaimStodgyMattress)

  -- Speak to Tindel Again
  self.speakToTindelAgain =
    NpcStep:new(self, "Take the mattress to Tindel in Port Khazard, who gives you iron oxide.", TINDEL, TINDELLOC, self.comfyMattress)
      :addDialogStep("I have the mattress.")

  self.returnToRantz = ConditionalStep:new(self, self.speakToRantzAgain):addStep(Logic.NOT(self.stodgyMattress), self.reclaimStodgyMattress)

  self.replaceComfyMattress = NpcStep:new(
    self,
    "Take the replacement stodgy mattress to Rantz to receive another comfy mattress.",
    RANTZ,
    RANTZLOC,
    self.stodgyMattress,
    self.coins200
  ):addDialogStep("I've lost that filled mattress you gave me!", "Ok, I'll give you 200 bright pretties.")

  self.speakToTindelAgain:addSubSteps(self.reclaimStodgyMattress, self.replaceComfyMattress)

  self.recoverComfyMattress = ConditionalStep:new(self, self.replaceComfyMattress)
    :addStep(Logic.NOT(self.stodgyMattress), self.reclaimStodgyMattress)

  self.deliverComfyMattress = ConditionalStep:new(self, self.speakToTindelAgain)
    :addStep(Logic.NOT(self.comfyMattress), self.recoverComfyMattress)

  -- Replace Iron Oxide
  self.replaceIronOxide = NpcStep
    :new(self, "Return to Tindel with 200 coins to receive another Iron Oxide.", TINDEL, TINDELLOC, self.coins200)
    :addDialogStep("I've lost the iron oxide, can I have some more?", "Ok, I'll buy it.")

  -- Speak to Wizard Cromperty Again
  self.speakToCrompertyAgain = NpcStep:new(
    self,
    "Take the iron oxide to Wizard Cromperty in Ardougne, who gives you an animate rock scroll.",
    CROMPERTY,
    CROMPERTYLOC,
    self.ironOxide
  ):addDialogStep("I have that iron oxide you asked for!")

  self.speakToCrompertyAgain:addSubSteps(self.replaceIronOxide)

  -- Deliver Iron Oxide
  self.deliverIronOxide = ConditionalStep:new(self, self.speakToCrompertyAgain):addStep(Logic.NOT(self.ironOxide), self.replaceIronOxide)

  -- Replace Animate Rock Spell
  self.replaceAnimateRockSpell =
    NpcStep
      :new(self, "Return to Wizard Cromperty with 100 coins to receive another Animate Rock Spell.", CROMPERTY, CROMPERTYLOC, self.coins100)
      :addDialogStep("I need another animate rock spell.", "Ok, here you go!")

  -- Re-Enter Goblin Cave
  self.reEnterGoblinCave = LocStep:new(self, "Re-enter the Goblin Cave south-east of the fishing guild.", id.Loc.MCANNONCAVE, GOBLINCAVELOC)

  self.reEnterGoblinCave:addSubSteps(self.replaceAnimateRockSpell)

  -- Read Animate Rock Scroll
  self.readAnimateRockScroll = DetailedStep:new(
    self,
    "Read the animate rock scroll near the trapped Petra.",
    SCULPTURELOC,
    self.animateRockSpell:copy():setHighlightInInventory(true)
  )

  self.returnToPetra = ConditionalStep:new(self, self.reEnterGoblinCave):addStep(self.inGoblinCave, self.readAnimateRockScroll)

  -- Deliver Animate Rock Spell
  self.deliverAnimateRockSpell = ConditionalStep:new(self, self.returnToPetra)
    :addStep(Logic.NOT(self.animateRockSpell), self.replaceAnimateRockSpell)

  -- Kill Slagilith
  self.killSlagilith = NpcStep:new(self, "Kill Slagilith.")

  self.defeatSlagilith = ConditionalStep:new(self, self.deliverAnimateRockSpell):addStep(self.slagilithPresent, self.killSlagilith)

  -- Speak to Petra
  self.readAnimateRockScrollAgain = DetailedStep:new(
    self,
    "Read the animate rock scroll near the trapped Petra again.",
    SCULPTURELOC,
    self.animateRockSpell:copy():setHighlightInInventory(true)
  )

  self.returnToPetraAfterSlagilith = ConditionalStep:new(self, self.reEnterGoblinCave)
    :addStep(self.inGoblinCave, self.readAnimateRockScrollAgain)

  self.reuseAnimateRockSpell = ConditionalStep:new(self, self.returnToPetraAfterSlagilith)
    :addStep(Logic.NOT(self.animateRockSpell), self.replaceAnimateRockSpell)

  -- Speak to Petra
  self.speakToPetra = NpcStep:new(self, "Talk to Petra.", PETRA, PETRALOC)

  -- Speak to Phantuwti Again

  self.speakToPhantuwtiAgain = NpcStep:new(self, "Go to Seers' Village and speak to Phantuwti in his house.", PHANTUWTI, PHANTUWTILOC)
    :addDialogStep("I've released Petra, she should have returned.", "I'll run you through if you don't give me that weather report.")

  self.leaveGoblinCaveAfterPetra =
    LocStep:new(self, "Leave the Goblin Cave, then return to Phantuwti in Seers' Village.", id.Loc.MCANMUDPILE, MUDPILELOC)

  self.returnToPhantuwtiAfterPetra = ConditionalStep:new(self, self.speakToPhantuwtiAgain)
    :addStep(self.inGoblinCave, self.leaveGoblinCaveAfterPetra)

  self.speakToPhantuwtiAgain:addSubSteps(self.leaveGoblinCaveAfterPetra)

  self.speakToPhantuwtiAgain2 = NpcStep:new(self, "Go to Seers' Village and speak to Phantuwti in his house.", PHANTUWTI, PHANTUWTILOC)
    :addDialogStep("Why can't you get a clear picture?")

  self.speakToPhantuwtiAgain3 = NpcStep:new(self, "Go to Seers' Village and speak to Phantuwti in his house.", PHANTUWTI, PHANTUWTILOC)
    :addDialogStep("Which special Seers tools do you mean?", "What do you mean, 'special combination of items'?")

  self.speakToPhantuwtiAgain:addSubSteps(self.speakToPhantuwtiAgain2, self.speakToPhantuwtiAgain3)

  -- Search the Weather Vane
  self.phantuwtiGoUpstairs =
    LocStep:new(self, "Go up the ladder to the first floor of Phantuwti's house.", id.Loc.KR_LADDER_DIRECTIONAL, PHANTUWTILADDERLOC)

  self.phantuwtiGoUpstairsFl1 =
    LocStep:new(self, "Go up the next ladder to the roof of Phantuwti's house.", id.Loc.FAVOUR_SEER_LADDER, PHANTUWTILADDERFL1LOC)

  self.searchWeatherVane = LocStep:new(self, "Search the weather vane on the roof.", {
    id.Loc.FAVOUR_WEATHERVANE_BROKEN,
    id.Loc.FAVOUR_WEATHERVANE,
    id.Loc.OSF_WEATHERVANE,
  }, WEATHERVANELOC)

  self.reachWeatherVane = ConditionalStep:new(self, self.phantuwtiGoUpstairs)
    :addStep(self.inPhantuwtiHouseFl2, self.searchWeatherVane)
    :addStep(self.inPhantuwtiHouseFl1, self.phantuwtiGoUpstairsFl1)

  self.hitWeatherVaneHammer = LocStep:new(self, "Hit the weather vane with a hammer.", {
    id.Loc.FAVOUR_WEATHERVANE_BROKEN,
    id.Loc.FAVOUR_WEATHERVANE,
    id.Loc.OSF_WEATHERVANE,
  }, WEATHERVANELOC):addDialogStep("Yes, hit them with a hammer.")

  self.searchWeatherVaneAgain = LocStep:new(self, "Search the weather vane again to get three broken vane parts.", {
    id.Loc.FAVOUR_WEATHERVANE_BROKEN,
    id.Loc.FAVOUR_WEATHERVANE,
    id.Loc.OSF_WEATHERVANE,
  }, WEATHERVANELOC)

  -- Fix the Weather Vane
  self.goDownFromRoof = LocStep:new(self, "Climb down through the trapdoor.", id.Loc.FAVOUR_ROOF_TRAPDOOR, PHANTUWTILADDERFL3LOC)

  self.goDownLadderToSeers = LocStep:new(
    self,
    "Climb down the ladder, then go to the anvil in the building north of here.",
    id.Loc.KR_LADDERTOP,
    PHANTUWTILADDERFL1LOC
  )

  local ANVILS = id.Loc.SMITHING_HUMAN_ANVIL

  self.useVane123OnAnvil = LocStep:new(
    self,
    "Repair the vane parts on an anvil.",
    ANVILS,
    SEERSANVILLOC,
    self.brokenVane1,
    self.brokenVane2,
    self.brokenVane3,
    self.oneSteelBar,
    self.ironBar,
    self.bronzeBar
  ):addIcon(id.Obj.FAVOUR_DIRECTIONALS_BROKEN)

  self.useVane12OnAnvil = LocStep:new(
    self,
    "Repair the vane parts on an anvil.",
    ANVILS,
    SEERSANVILLOC,
    self.brokenVane1,
    self.brokenVane2,
    self.oneSteelBar,
    self.bronzeBar
  ):addIcon(id.Obj.FAVOUR_DIRECTIONALS_BROKEN)

  self.useVane13OnAnvil = LocStep:new(
    self,
    "Repair the vane parts on an anvil.",
    ANVILS,
    SEERSANVILLOC,
    self.brokenVane1,
    self.brokenVane3,
    self.oneSteelBar,
    self.ironBar
  ):addIcon(id.Obj.FAVOUR_DIRECTIONALS_BROKEN)

  self.useVane23OnAnvil = LocStep:new(
    self,
    "Repair the vane parts on an anvil.",
    ANVILS,
    SEERSANVILLOC,
    self.brokenVane2,
    self.brokenVane3,
    self.bronzeBar,
    self.ironBar
  ):addIcon(id.Obj.FAVOUR_ORNAMENT_BROKEN)

  self.useVane1OnAnvil = LocStep:new(self, "Repair the vane parts on an anvil.", ANVILS, SEERSANVILLOC, self.brokenVane1, self.oneSteelBar)
    :addIcon(id.Obj.FAVOUR_DIRECTIONALS_BROKEN)

  self.useVane2OnAnvil = LocStep:new(self, "Repair the vane parts on an anvil.", ANVILS, SEERSANVILLOC, self.brokenVane2, self.bronzeBar)
    :addIcon(id.Obj.FAVOUR_ORNAMENT_BROKEN)

  self.useVane3OnAnvil = LocStep:new(self, "Repair the vane parts on an anvil.", ANVILS, SEERSANVILLOC, self.brokenVane3, self.ironBar)
    :addIcon(id.Obj.FAVOUR_PILLAR_BROKEN)

  self.useVane123OnAnvil:addSubSteps(
    self.goDownFromRoof,
    self.goDownLadderToSeers,
    self.useVane1OnAnvil,
    self.useVane2OnAnvil,
    self.useVane3OnAnvil,
    self.useVane12OnAnvil,
    self.useVane13OnAnvil,
    self.useVane23OnAnvil
  )

  self.goBackUpLadder = LocStep:new(self, "Return to the roof above Phantuwti's house.", id.Loc.KR_LADDER, KR_LADDER_LOC)
    :addCoords(KR_LADDER_LOC)

  self.goBackUpToRoof = LocStep:new(self, "Return to the roof above Phantuwti's house.", id.Loc.FAVOUR_SEER_LADDER, PHANTUWTILADDERFL1LOC)

  local WEATHER_VANES = {
    id.Loc.FAVOUR_WEATHERVANE_BROKEN,
    id.Loc.FAVOUR_WEATHERVANE,
    id.Loc.OSF_WEATHERVANE,
  }

  self.useOrnamentOnVane = LocStep:new(self, "Use the ornament on the weather vane.", WEATHER_VANES, WEATHERVANELOC, self.ornament)
    :addIcon(id.Obj.FAVOUR_ORNAMENT_FIXED)

  self.useDirectionalsOnVane = LocStep
    :new(self, "Use the directionals on the weather vane.", WEATHER_VANES, WEATHERVANELOC, self.directionals)
    :addIcon(id.Obj.FAVOUR_DIRECTIONALS_FIXED)

  self.usePillarOnVane =
    LocStep:new(self, "Use the weathervane pillar on the weather vane.", WEATHER_VANES, WEATHERVANELOC, self.weatherVanePillar)
      :addIcon(id.Obj.FAVOUR_PILLAR_FIXED)

  self.useFixedPartsOnVane =
    DetailedStep:new(self, "Use the fixed parts on the weather vane.")
      :addSubSteps(self.goBackUpLadder, self.goBackUpToRoof, self.useOrnamentOnVane, self.useDirectionalsOnVane, self.usePillarOnVane)

  self.goDownWestLadderForVaneParts = LocStep:new(
    self,
    "Climb down the ladder on the west side and return to Phantuwti.",
    id.Loc.KR_LADDERTOP_DIRECTIONAL,
    PHANTUWTILADDERWESTFL1LOC
  )

  self.replaceMissingVaneParts = NpcStep:new(
    self,
    "Return to Phantuwti to buy replacements for the missing weather vane parts. Each part costs 335 coins.",
    PHANTUWTI,
    PHANTUWTILOC,
    self.coinsForSpareVanePart
  ):addDialogStep("I need to find spare parts for the weather vane.", "Ok, I'll pay for them!")

  self.useVane123OnAnvil:addSubSteps(self.goDownWestLadderForVaneParts, self.replaceMissingVaneParts)

  self.fixWeatherVaneParts = ConditionalStep:new(self, self.useVane123OnAnvil)
    :addStep(Logic.AND(self.missingAnyVanePart, self.inPhantuwtiHouseFl2), self.goDownFromRoof)
    :addStep(Logic.AND(self.missingAnyVanePart, self.inPhantuwtiHouseFl1), self.goDownWestLadderForVaneParts)
    :addStep(self.missingAnyVanePart, self.replaceMissingVaneParts)
    :addStep(Logic.AND(self.addedOrnament, self.addedDirectionals, self.weatherVanePillar, self.inPhantuwtiHouseFl2), self.usePillarOnVane)
    :addStep(Logic.AND(self.addedOrnament, self.directionals, self.inPhantuwtiHouseFl2), self.useDirectionalsOnVane)
    :addStep(Logic.AND(self.ornament, self.inPhantuwtiHouseFl2), self.useOrnamentOnVane)
    :addStep(
      Logic.AND(self.hasOrUsedDirectionals, self.hasOrUsedOrnaments, self.hasOrUsedWeatherVanePillar, self.inPhantuwtiHouseFl1),
      self.goBackUpToRoof
    )
    :addStep(self.inPhantuwtiHouseFl2, self.goDownFromRoof)
    :addStep(self.inPhantuwtiHouseFl1, self.goDownLadderToSeers)
    :addStep(Logic.AND(self.hasOrUsedDirectionals, self.hasOrUsedOrnaments, self.hasOrUsedWeatherVanePillar), self.goBackUpLadder)
    :addStep(Logic.AND(self.hasOrUsedDirectionals, self.hasOrUsedOrnaments), self.useVane3OnAnvil)
    :addStep(Logic.AND(self.hasOrUsedOrnaments, self.hasOrUsedWeatherVanePillar), self.useVane1OnAnvil)
    :addStep(Logic.AND(self.hasOrUsedDirectionals, self.hasOrUsedWeatherVanePillar), self.useVane2OnAnvil)
    :addStep(self.hasOrUsedOrnaments, self.useVane13OnAnvil)
    :addStep(self.hasOrUsedWeatherVanePillar, self.useVane12OnAnvil)
    :addStep(self.hasOrUsedDirectionals, self.useVane23OnAnvil)

  self.goDownFromRoofToPhantuwti =
    LocStep:new(self, "Climb down through the trapdoor to return to Phantuwti.", id.Loc.FAVOUR_ROOF_TRAPDOOR, PHANTUWTILADDERFL3LOC)

  self.goDownWestLadderToPhantuwti =
    LocStep:new(self, "Climb down the ladder on the west side of the building.", id.Loc.KR_LADDERTOP_DIRECTIONAL, PHANTUWTILADDERWESTFL1LOC)

  -- Get Weather Report
  self.getWeatherReport = NpcStep:new(self, "Talk to Phantuwti again and he will give you the weather report.", PHANTUWTI, PHANTUWTILOC)
    :addDialogStep("I've fixed the weather vane!")
    :addSubSteps(self.goDownFromRoofToPhantuwti, self.goDownWestLadderToPhantuwti)

  self.returnToPhantuwtiForWeatherReport = ConditionalStep:new(self, self.getWeatherReport)
    :addStep(self.inPhantuwtiHouseFl2, self.goDownFromRoofToPhantuwti)
    :addStep(self.inPhantuwtiHouseFl1, self.goDownWestLadderToPhantuwti)

  -- Speak to Arhein Again

  -- Replace Weather Report
  self.replaceWeatherReport = NpcStep:new(self, "Return to Phantuwti to receive another Weather report.", PHANTUWTI, PHANTUWTILOC)
    :addDialogStep("I've lost the weather report.")

  self.speakToArheinAgain = NpcStep:new(self, "Take the report to Arhein in Catherby.", ARHEIN, ARHEINLOC, self.weatherReport:copy())
    :addDialogStep("I have the weather report for you.")

  self.speakToArheinAgain:addSubSteps(self.replaceWeatherReport)

  -- Deliver Weather Report
  self.deliverWeatherReport = ConditionalStep:new(self, self.speakToArheinAgain)
    :addStep(Logic.NOT(self.weatherReport), self.replaceWeatherReport)

  -- Speak to Captain BleemadgeAgain
  self.speakToBleemadgeAgain = NpcStep:new(self, "Talk to Captain Bleemadge on the White Wolf Mountain.", BLEEMADGE, BLEEMADGELOC)
    :addDialogStep("Hey there, did you get your T.R.A.S.H?")

  self.enterWhiteWolfForBleemadge = LocStep:new(
    self,
    "Travel through the cave north-east of Catherby to reach Captain Bleemadge on White Wolf Mountain.",
    id.Loc.WWM_CAVE,
    CATHERBY_WWM_CAVE_LOC
  )

  self.returnToBleemadge = ConditionalStep:new(self, self.enterWhiteWolfForBleemadge):addStep(self.inWhiteWolf, self.speakToBleemadgeAgain)

  self.speakToBleemadgeAgain:addSubSteps(self.enterWhiteWolfForBleemadge)

  -- Speak to Sanfew Again
  self.speakToSanfewAgain = NpcStep:new(self, "Talk to Sanfew in Taverly.", SANFEW, SANFEWLOC)
    :addDialogStep("Hi there, the Gnome Pilot has agreed to take you to see the ogres!")

  -- Return to Hammerspike
  self.returnToDwarvenMine = LocStep:new(self, "Return to the Dwarven Mines.", {
    id.Loc.ICEMT_MINE_LADDER_TOP,
    id.Loc.ICEMT_MINE_STAIRS_TOP,
    id.Loc.MININGGUILDLADDER,
  }, DWARVEN_MINE):allowMultipleHighlights(true)

  -- Speak to Tassie again
  self.speakToTassieAgain = NpcStep:new(self, "Talk to Tassie Slipcast in Barbarian Village", TASSIE, TASSIELOC)

  self.leaveDwarvenMineForTassie =
    LocStep:new(self, "Leave the Dwarven Mine using the ladder.", id.Loc.ESS002_LADDER, DWARVEN_MINE_EXIT_LOC)

  self.speakToTassieAgain:addSubSteps(self.leaveDwarvenMineForTassie)

  self.returnToTassie = ConditionalStep:new(self, self.speakToTassieAgain):addStep(self.inDwarvenMine, self.leaveDwarvenMineForTassie)

  self.speakToHammerspikeAgain = NpcStep:new(self, "Speak with Hammerspike Stoutbeard.", HAMMERSPIKE, HAMMERSPIKELOC)
    :addSubSteps(self.returnToDwarvenMine)

  self.returnToHammerspike = ConditionalStep:new(self, self.returnToDwarvenMine):addStep(self.inDwarvenMine, self.speakToHammerspikeAgain)

  -- Kill Hammerspike's Gang Members
  self.killHammerspikeMembers1 = NpcStep:new(self, "Kill Hammerspike's gang members.", {
    GANGSTERDWARF1,
  }, GANGSTERDWARFLOC)

  -- Kill Hammerspike's Gang Members
  self.killHammerspikeMembers2 = NpcStep:new(self, "Kill Hammerspike's gang members.", {
    GANGSTERDWARF2,
  }, GANGSTERDWARFLOC)

  -- Kill Hammerspike's Gang Members
  self.killHammerspikeMembers3 = NpcStep:new(self, "Kill Hammerspike's gang members.", {
    GANGSTERDWARF3,
  }, GANGSTERDWARFLOC)

  -- Speak to Hammerspike after killing members
  self.speakToHammerspikeAfterMembers =
    NpcStep:new(self, "Kill Hammerspike's gang members then speak with him again.", HAMMERSPIKE, HAMMERSPIKELOC)
      :addSubSteps(self.killHammerspikeMembers1, self.killHammerspikeMembers2, self.killHammerspikeMembers3)

  -- Spin Pot Lid

  self.spinPotLid = LocStep
    :new(self, "Form the unfired pot lid at the nearby potter's wheel.", WHEELS, POTTERYWHEELLOC, self.softClay:copy())
    :makes(id.Obj.POTLID_UNFIRED)

  self.firePotLid = LocStep:new(self, "Fire the unfired pot lid in the nearby pottery oven.", OVENS, POTTERYOVENLOC, self.unfiredPotLid)
    :makes(id.Obj.POTLID)

  self.makePotLid = ConditionalStep:new(self, self.spinPotLid):addStep(self.unfiredPotLid, self.firePotLid)

  self.pickUpPot = ObjStep:new(self, "Pick up a pot from the helmet shop.", id.Obj.POT_EMPTY, POTLOC, self.emptyPot)

  self.usePotLidOnPot =
    DetailedStep:new(self, "Use the pot lid on the pot.", nil, self.potLid:copy(), self.emptyPot:copy():setHighlightInInventory(true))

  self.giveAirtightPotToApothecary = NpcStep
    :new(self, "Take the airtight pot to the Apothecary.", APOTHECARY, APOTHECARYLOC, self.airtightPot)
    :addDialogStep("Talk about One Small Favour.", "Hey there! I have an air-tight pot for you!")

  self.makeAirtightPotOverview =
    DetailedStep:new(self, "Make an airtight pot and bring it to the Apothecary.")
      :addSubSteps(self.spinPotLid, self.firePotLid, self.pickUpPot, self.usePotLidOnPot, self.giveAirtightPotToApothecary)

  self.makeAirtightPot = ConditionalStep:new(self, self.spinPotLid)
    :addStep(self.airtightPot, self.giveAirtightPotToApothecary)
    :addStep(Logic.AND(self.potLid, self.emptyPot), self.usePotLidOnPot)
    :addStep(self.potLid, self.pickUpPot)
    :addStep(self.unfiredPotLid, self.firePotLid)

  -- Speak to Horvik Again

  self.speakToHorvikAgain = NpcStep:new(
    self,
    "Go to Horvik (Varrock Platebody Shop) and give him the herbal tincture and breathing salts.",
    HORVIK,
    HORVIKLOC,
    self.herbalTincture:copy(),
    self.breathingSalts:copy()
  ):addDialogStep("Talk about One Small Favour.", "I have the tincture and the breathing salts.")

  -- Missing Breathing salts
  self.replaceBreathingSalts = NpcStep:new(
    self,
    "Take an airtight pot and 200 coins to the Apothecary to replace the breathing salts.",
    APOTHECARY,
    APOTHECARYLOC,
    self.airtightPot:copy(),
    self.coins200:copy()
  ):addDialogStep("Talk about One Small Favour.", "I need some more breathing salts.")

  self.replaceHerbalTincture = NpcStep:new(self, "Speak to the Apothecary to replace the herbal tincture.", APOTHECARY, APOTHECARYLOC)
    :addDialogStep("Talk about One Small Favour.", "I need some more herbal tincture.")

  self.replaceBothRemedies = NpcStep:new(
    self,
    "Take an airtight pot and 200 coins to the Apothecary to replace the breathing salts and herbal tincture.",
    APOTHECARY,
    APOTHECARYLOC,
    self.airtightPot:copy(),
    self.coins200:copy()
  ):addDialogStep("Talk about One Small Favour.", "I need more breathing salts and herbal tincture.")

  self.recoverBreathingSalts = ConditionalStep:new(self, self.makeAirtightPot):addStep(self.airtightPot, self.replaceBreathingSalts)

  self.recoverBothRemedies = ConditionalStep:new(self, self.makeAirtightPot):addStep(self.airtightPot, self.replaceBothRemedies)

  self.continueWithRemedies = ConditionalStep:new(self, self.speakToHorvikAgain)
    :addStep(Logic.AND(Logic.NOT(self.breathingSalts), Logic.NOT(self.herbalTincture)), self.recoverBothRemedies)
    :addStep(Logic.NOT(self.breathingSalts), self.recoverBreathingSalts)
    :addStep(Logic.NOT(self.herbalTincture), self.replaceHerbalTincture)

  self.speakToHorvikAgain:addSubSteps(self.recoverBothRemedies, self.recoverBreathingSalts, self.replaceHerbalTincture)

  -- Speak to Horvik about cages
  self.speakToHorvikCages =
    NpcStep:new(self, "Talk to Horvik again with five pigeon cages to get some chicken cages.", HORVIK, HORVIKLOC, self.pigeonCage:copy())
      :addDialogStep("Talk about One Small Favour.", "I have the five pigeon cages you asked for!")

  self.getReplacementPigeonCages = ObjStep
    :new(
      self,
      "Pick up five full pigeon cages from the back yard of the first house south of the north-western bank in Ardougne. There are three cages that will respawn immediately.",
      id.Obj.PIGEONS,
      PIGEONCAGELOC,
      self.pigeonCage:copy()
    )
    :setAllowMultiple(true)

  self.returnToHorvikWithCages = ConditionalStep:new(self, self.getReplacementPigeonCages):addStep(self.pigeonCage, self.speakToHorvikCages)

  self.speakToHorvikCages:addSubSteps(self.getReplacementPigeonCages)

  -- Speak to Seth Again
  self.speakToSethAgain = NpcStep:new(
    self,
    "Go to Seth Groats in the house of the chickens' pen in Lumbridge and give him the chicken cages.",
    SETH,
    SETHLOC,
    self.chickenCages:copy()
  )

  local missingChickenCageDialogs = {
    {
      lost = "I've lost a chicken cage!",
      pay = "OK, I'll pay, here's the pigeon cage and 100 gold.",
      cages = self.pigeonCage1,
      coins = self.coins100,
    },
    {
      lost = "I've lost 2 of the chicken cages!",
      pay = "OK, I'll pay, here's the pigeon cages and 200 gold.",
      cages = self.pigeonCage2,
      coins = self.coins200,
    },
    {
      lost = "I've lost 3 of the chicken cages!",
      pay = "OK, I'll pay, here's the pigeon cages and 300 gold.",
      cages = self.pigeonCage3,
      coins = self.coins300,
    },
    {
      lost = "I've lost 4 of the chicken cages!",
      pay = "OK, I'll pay, here's the pigeon cages and 400 gold.",
      cages = self.pigeonCage4,
      coins = self.coins400,
    },
    {
      lost = "I've lost the chicken cages!",
      pay = "OK, I'll pay, here's the pigeon cages and 500 gold.",
      cages = self.pigeonCage,
      coins = self.coins500,
    },
  }

  self.recoverLostChickenCages = {}
  for missing, dialog in ipairs(missingChickenCageDialogs) do
    local pigeonWord = missing == 1 and "cage" or "cages"
    local collectCages = ObjStep:new(
      self,
      string.format(
        "Pick up %d full pigeon %s from the back yard of the first house south of the north-western bank in Ardougne.",
        missing,
        pigeonWord
      ),
      id.Obj.PIGEONS,
      PIGEONCAGELOC,
      dialog.cages:copy()
    ):setAllowMultiple(true)

    local replaceCages = NpcStep:new(
      self,
      string.format(
        "Take %d pigeon %s and %d coins to Horvik to replace the lost chicken %s.",
        missing,
        pigeonWord,
        missing * 100,
        pigeonWord
      ),
      HORVIK,
      HORVIKLOC,
      dialog.cages:copy(),
      dialog.coins:copy()
    ):addDialogStep("Talk about One Small Favour.", dialog.lost, dialog.pay)

    self.recoverLostChickenCages[missing] = ConditionalStep:new(self, collectCages):addStep(dialog.cages, replaceCages)
  end

  self.returnToSethWithChickenCages = ConditionalStep:new(self, self.recoverLostChickenCages[5])
    :addStep(self.chickenCages, self.speakToSethAgain)
    :addStep(self.chickenCages4, self.recoverLostChickenCages[1])
    :addStep(self.chickenCages3, self.recoverLostChickenCages[2])
    :addStep(self.chickenCages2, self.recoverLostChickenCages[3])
    :addStep(self.chickenCages1, self.recoverLostChickenCages[4])

  self.speakToSethAgain:addSubSteps(
    self.recoverLostChickenCages[1],
    self.recoverLostChickenCages[2],
    self.recoverLostChickenCages[3],
    self.recoverLostChickenCages[4],
    self.recoverLostChickenCages[5]
  )

  -- Return to Johanhus
  self.returnToHamHideout = LocStep:parent(
    self,
    "Go to the H.A.M. Hideout north-west of Lumbridge Castle. Pick the lock on the trapdoor and climb down.",
    id.Loc.HAM_MULTI_TRAPDOOR,
    HAM_HIDEOUT
  )

  self.speakToJohanhusAgain = NpcStep:new(self, "Go to the H.A.M. Hideout and talk to Johanhus.", JOHANHUS_ULSBRECHT, JOHANHUS_ULSBRECHTLOC)
    :addDialogStep("One Small Favour", "You're in luck, I've managed to swing that chicken deal for you.")

  self.returnToJohanhus = ConditionalStep:new(self, self.returnToHamHideout):addStep(self.inHamHideout, self.speakToJohanhusAgain)

  self.speakToJohanhusAgain:addSubSteps(self.returnToHamHideout)

  -- Leave the H.A.M. Hideout and return to Aggie
  self.leaveHamHideout = LocStep:new(self, "Climb the ladder to leave the H.A.M. Hideout.", id.Loc.OSF_HAM_LADDER, HAM_HIDEOUT_LADDERLOC)

  self.speakToAggieAgain = NpcStep:new(self, "Go to Draynor Village and talk with Aggie the witch.", AGGIE, AGGIELOC)
    :addDialogStep("Ask about something else.", "Talk about One Small Favour.")

  self.returnToAggie = ConditionalStep:new(self, self.speakToAggieAgain):addStep(self.inHamHideout, self.leaveHamHideout)

  self.speakToAggieAgain:addSubSteps(self.leaveHamHideout)

  -- Speak to Brian again
  self.speakToBrianAgain = NpcStep:new(
    self,
    "Go to Port Sarim and talk with Brian in his axe shop (north-east of the lodestone), who gives you a sharpened hatchet.",
    BRIAN,
    BRIANLOC
  ):addDialogStep("I've returned with good news.")

  -- Speak with jungle forester again
  self.speakToJungleForesterAgain = NpcStep
    :new(
      self,
      "Go back to Shilo Village and speak with any jungle forester (closest fairy ring CKR), who gives you red mahogany logs in exchange for the hatchet.",
      JUNGLEFORESTER,
      JUNGLEFORESTERLOC
    )
    :addDialogStep("Good news, I have your sharpened hatchet!")

  self.recoverSharpenedHatchet = NpcStep:new(self, "Go back to Brian in Port Sarim to receive another sharpened hatchet.", BRIAN, BRIANLOC)
    :addDialogStep("I've lost that sharpened hatchet you gave me?")

  self.returnToJungleForester = ConditionalStep:new(self, self.speakToJungleForesterAgain)
    :addStep(Logic.NOT(self.sharpenedHatchet), self.recoverSharpenedHatchet)

  self.speakToJungleForesterAgain:addSubSteps(self.recoverSharpenedHatchet)

  -- Speak to Yanni Salika again
  self.speakToYanniSalikaAgain = NpcStep:new(self, "Speak with Yanni in Shilo Village.", SHILOANTIQUES, SHILOANTIQUESLOC)
    :addDialogStep("Here's the red mahogany you asked for.")

  self.recoverRedMahoganyLogs = NpcStep:new(
    self,
    "Go back to any jungle forester with 200 coins to receive another red mahogany log.",
    JUNGLEFORESTER,
    JUNGLEFORESTERLOC,
    self.coins200:copy()
  ):addDialogStep("I've lost that red mahogany you gave me!", "Ok, here's 200 gold for some red mahogany.")

  self.returnToYanniSalika = ConditionalStep:new(self, self.speakToYanniSalikaAgain)
    :addStep(Logic.NOT(self.redMahoganyLogs), self.recoverRedMahoganyLogs)

  self.speakToYanniSalikaAgain:addSubSteps(self.recoverRedMahoganyLogs)
end

-- !setvar ONESMALLFAVOUR 0
---@return table<integer, Step>
function OneSmallFavour:loadSteps()
  local steps = {}
  steps[0] = self.speakToYanniSalika
  steps[5] = self.speakToJungleForester
  steps[10] = self.continueToBrian
  steps[20] = self.speakToAggie
  steps[25] = self.hamHideout
  steps[45] = self.returnToFred
  steps[50] = self.speakToSeth
  steps[55] = self.speakToHorvik
  steps[60] = self.speakToApothecary
  steps[62] = self.speakToApothecary2
  steps[63] = self.speakToApothecary3
  steps[65] = self.speakToTassie
  steps[70] = self.dwarvenMine
  steps[75] = self.returnToSanfew
  steps[80] = self.makeGuthixRest
  steps[84] = self.giveGuthixRestToBleemadge
  steps[86] = self.speakToBleemadge
  steps[88] = self.speakToArhein
  steps[90] = self.speakToPhantuwti
  steps[95] = self.goblinCave
  steps[100] = self.returnToCromperty
  steps[105] = self.getCagesThenSpeakToTindel
  steps[110] = self.speakToRantz
  steps[115] = self.speakToGnormadium
  steps[120] = self.fixLandingLights
  steps[125] = self.speakToGnormadiumAgain
  steps[130] = self.returnToRantz
  steps[135] = self.deliverComfyMattress
  steps[140] = self.deliverIronOxide
  steps[145] = self.deliverAnimateRockSpell
  steps[150] = self.defeatSlagilith
  steps[152] = self.reuseAnimateRockSpell
  steps[155] = self.speakToPetra
  steps[160] = self.returnToPhantuwtiAfterPetra
  steps[165] = self.speakToPhantuwtiAgain2
  steps[170] = self.speakToPhantuwtiAgain3
  steps[175] = self.reachWeatherVane
  steps[176] = self.hitWeatherVaneHammer
  steps[177] = self.searchWeatherVaneAgain
  steps[180] = self.fixWeatherVaneParts
  steps[185] = self.returnToPhantuwtiForWeatherReport
  steps[190] = self.deliverWeatherReport
  steps[195] = self.returnToBleemadge
  steps[200] = self.speakToSanfewAgain
  steps[205] = self.returnToHammerspike
  steps[210] = self.killHammerspikeMembers1
  steps[215] = self.killHammerspikeMembers2
  steps[220] = self.killHammerspikeMembers3
  steps[225] = self.speakToHammerspikeAfterMembers
  steps[230] = self.returnToTassie
  steps[235] = self.makeAirtightPot
  steps[240] = self.continueWithRemedies
  steps[245] = self.returnToHorvikWithCages
  steps[250] = self.returnToSethWithChickenCages
  steps[255] = self.returnToJohanhus
  steps[260] = self.returnToAggie
  steps[265] = self.speakToBrianAgain
  steps[270] = self.returnToJungleForester
  steps[275] = self.returnToYanniSalika

  return steps
end

---@return Requirement[]
function OneSmallFavour:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function OneSmallFavour:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function OneSmallFavour:getSkillRequirements() return self.skillReqs end

---@return QuestRequirement[]
function OneSmallFavour:getQuestRequirements()
  local requirements = QuestHelper.getQuestRequirements(self)
  requirements[#requirements + 1] = self.druidicRitualReq
  return requirements
end

---@return Section[]
function OneSmallFavour:getSections()
  return {
    -- Karamja
    Section:new("Karamja", {
      self.speakToYanniSalika,
      self.speakToJungleForester,
    }),

    -- Asgarnia and Misthalin
    Section:new("Asgarnia and Misthalin", {
      self.speakToBrian,
      self.speakToAggie,
      self.enterHamHideout,
      self.speakToJohanhus,
      self.speakToFred,
      self.speakToSeth,
      self.speakToHorvik,
      self.speakToApothecary,
      self.speakToApothecary2,
      self.speakToApothecary3,
      self.speakToTassie,
      self.speakToHammerspike,
      self.speakToSanfew,
      self.addHarralander,
      self.addMarrentill,
      self.enterWhiteWolf,
      self.onWhiteWolf,
      self.speakToBleemadge,
    }),

    -- Kandarin
    Section:new("Kandarin", {
      self.speakToArhein,
      self.speakToPhantuwti,
      self.enterGoblinCave,
      self.searchSculpture,
      self.speakToCromperty,
      self.getPigeonCages,
      self.speakToTindel,
      self.speakToRantz,
      self.speakToGnormadium,

      -- Sapphire lights
      self.searchNorthSapphire,
      self.cutNorthSapphire,
      self.fixNorthSapphire,
      self.searchSouthSapphire,
      self.cutSouthSapphire,
      self.fixSouthSapphire,

      -- Opal lights
      self.searchNorthOpal,
      self.cutNorthOpal,
      self.fixNorthOpal,
      self.searchSouthOpal,
      self.cutSouthOpal,
      self.fixSouthOpal,

      -- Red topaz lights
      self.searchNorthRedTopaz,
      self.cutNorthRedTopaz,
      self.fixNorthRedTopaz,
      self.searchSouthRedTopaz,
      self.cutSouthRedTopaz,
      self.fixSouthRedTopaz,

      -- Jade lights
      self.searchNorthJade,
      self.cutNorthJade,
      self.fixNorthJade,
      self.searchSouthJade,
      self.cutSouthJade,
      self.fixSouthJade,

      self.speakToGnormadiumAgain,
    }),

    Section:new("Completing the favours", {
      self.speakToRantzAgain,
      self.speakToTindelAgain,
      self.speakToCrompertyAgain,
      self.reEnterGoblinCave,
      self.readAnimateRockScroll,
      self.killSlagilith,
      self.readAnimateRockScrollAgain,
      self.speakToPetra,
      self.speakToPhantuwtiAgain,
      self.phantuwtiGoUpstairs,
      self.phantuwtiGoUpstairsFl1,
      self.searchWeatherVane,
      self.hitWeatherVaneHammer,
      self.searchWeatherVaneAgain,
      self.useVane123OnAnvil,
      self.useFixedPartsOnVane,
      self.getWeatherReport,
      self.speakToArheinAgain,
      self.speakToBleemadgeAgain,
      self.speakToSanfewAgain,
      self.speakToHammerspikeAgain,
      self.speakToHammerspikeAfterMembers,
      self.speakToTassieAgain,
      self.makeAirtightPotOverview,
      self.speakToHorvikAgain,
      self.speakToHorvikCages,
      self.speakToSethAgain,
      self.speakToJohanhusAgain,
      self.speakToAggieAgain,
      self.speakToBrianAgain,
      self.speakToJungleForesterAgain,
      self.speakToYanniSalikaAgain,
    }),
  }
end

---@return Reward[]
function OneSmallFavour:getRewards()
  return {
    Reward:questPoints(2),
    Reward:new("2 antique lamps giving 10,000 experience to any skill of your choice. Skill must be at least level 30"),
    Reward:new("Steel key ring (automatically added to the tool belt)"),
    Reward:new("Ability to make Guthix rest potions"),
    Reward:new("Access to the gnome glider route to the Feldip Hills"),
    Reward:new("Adamantite stone spirit, an uncut ruby and an uncut diamond dropped by Slagilith"),
    Reward:new("1,000 Smithing experience from repairing the weather vane components"),
  }
end

return OneSmallFavour
