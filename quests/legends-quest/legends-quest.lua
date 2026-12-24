local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Step = require("src/steps/step")

local Combat = require("src/requirements/combat")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local Requirement = require("src/requirements/requirement")
local RuneRequirement = require("src/requirements/rune")
local SkillRequirement = require("src/requirements/skill")
local SpellRequirement = require("src/requirements/spell")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local Coords = require("src/coords")
local Lodestones = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Spells = require("src/data/spells")

local GemPlacements = require("quests/legends-quest/legends-gem-placements")
local LegendsZones = require("quests/legends-quest/legends-zones")
local ViyeldiRocks = require("quests/legends-quest/legends-viyeldi-rocks")

local C = CoordGrid.new
local wp = Coords.worldPoint
local Zone = Coords.Zone

-- NPCs
local LegendsGuardsNpc = { id.NPC.LEGENDS_GUILD_GUARD1, id.NPC.LEGENDS_GUILD_GUARD2 }
local RadimusOutsideNpc = { id.NPC.RADIMUS_ERKLE, id.NPC.RADIMUS_ERKLE_MULTI_1 }
local RadimusInsideNpc = { id.NPC.RADIMUS_ERKLE_MULTI_2 }
local JungleForesterNpc = { id.NPC.JUNGLEFORESTER_M, id.NPC.JUNGLEFORESTER_F }
local UngaduluNpc = { id.NPC.UNGADULU_GOOD, id.NPC.UNGADULU_BAD }
local SkeletonNpc = { id.NPC.RANALPH_DEVERE, id.NPC.IRVIG_SENAY, id.NPC.SAN_TOJALON }

-- Locs
local Firewall = { id.Loc.LQFIREWALL_STRAIGHT, id.Loc.LQFIREWALL_DIAGONAL }
local RuneDoor = id.Loc.LGANCIENTWALLDOOR
local MagicTrialGate = { id.Loc.DI2_CAVE_DOOR_LGMAGICTRIALGATER, id.Loc.DI2_CAVE_DOOR_LGMAGICTRIALGATEL }
local TotemPlacement = { id.Loc.LG_ORD_TOTEM_POLE, id.Loc.LG_TOTEM_POLE_GOOD, id.Loc.LG_TOTEM_POLE_EVIL }

-- Objects
local HunkCrystal = id.Obj.HEARTCRYSTAL_SECTIONB
local ChunkCrystal = id.Obj.HEARTCRYSTAL_SECTIONA
local LumpCrystal = id.Obj.HEARTCRYSTAL_SECTIONC
local GoldBowl = {
  id.Obj.GOLDBOWL_EMPTY,
  id.Obj.GOLDBOWL_WATER,
  id.Obj.GOLDBOWL_PURE,
  id.Obj.GOLDBOWLBLESS_EMPTY,
  id.Obj.GOLDBOWLBLESS_WATER,
  id.Obj.GOLDBOWLBLESS_PURE,
}
-- Hatchet must be rune or above and unaugmented
local UnaugmentedHatchet = {
  id.Obj.RUNE_AXE,
  id.Obj.DRAGON_AXE,
  id.Obj.ORIKALKUM_AXE,
  id.Obj.NECRONIUM_AXE,
  id.Obj.CRYSTAL_AXE,
  id.Obj.BANE_AXE,
  id.Obj.IMCANDO_AXE,
  id.Obj.ELDER_RUNE_AXE,
  id.Obj.EARTH_SONG_AXE,
  id.Obj.PRIMAL_AXE,
  id.Obj.LIFE_DEATH_AXE,
  id.Obj.HERO_HATCHET,
}
local Pickaxes = {
  id.Obj.BRONZE_PICKAXE,
  id.Obj.IRON_PICKAXE,
  id.Obj.STEEL_PICKAXE,
  id.Obj.MITHRIL_PICKAXE,
  id.Obj.ADAMANT_PICKAXE,
  id.Obj.RUNE_PICKAXE,
  id.Obj.DRAGON_PICKAXE,
  id.Obj.CRYSTAL_PICKAXE,
  id.Obj.ORIKALKUM_PICKAXE,
  id.Obj.NECRONIUM_PICKAXE,
  id.Obj.BANE_PICKAXE,
  id.Obj.ELDER_RUNE_PICKAXE,
  id.Obj.PRIMAL_PICKAXE,
  id.Obj.RA5_IMCANDO_PICKAXE,
  id.Obj.EARTH_SONG_PICKAXE,
  id.Obj.LIFE_DEATH_PICKAXE,
}
-- Any Machete
local Machetes = {
  id.Obj.MACHETTE,
  id.Obj.MACHETTE_OPAL,
  id.Obj.MACHETTE_JADE,
  id.Obj.MACHETTE_REDTOPAZ,
}

local JungleBushEntryText = "Chop through the Jungle Bush to enter the Kharazi Jungle."
local JungleBushExitText = "Chop through the Jungle Bush to exit the Kharazi Jungle."
local JungleTreeEntryText = "Chop through the Jungle Tree to enter the Kharazi Jungle."
local JungleTreeExitText = "Chop through the Jungle Tree to exit the Kharazi Jungle."

---@class LegendsQuest: QuestHelper
---@field placeSapphire LocStep
---@field placeEmerald LocStep
---@field placeRuby LocStep
---@field placeDiamond LocStep
---@field placeOpal LocStep
---@field placeJade LocStep
---@field placeRedTopaz LocStep
local LegendsQuest = QuestHelper:new("Legends' Quest", "LEGENDS")

function LegendsQuest:setupRequirements()
  self.westKharaziComplete =
    self:remember("WestKharaziComplete", DialogRequirement:message("Western Kharazi Jungle- *** Completed", true, true))
  self.middleKharaziComplete =
    self:remember("MiddleKharaziComplete", DialogRequirement:message("Middle Kharazi Jungle- *** Completed", true, true))
  self.eastKharaziComplete =
    self:remember("EastKharaziComplete", DialogRequirement:message("Eastern Kharazi Jungle- *** Completed", true, true))

  self.talkedToUngadulu = self:remember(
    "InvestigatedFirewall",
    DialogRequirement:message("The Shaman throws himself down on the floor and starts convulsing", true, true)
  )

  self.addedSoulRune = self:remember("SoulRuneAdded", DialogRequirement:message("The letter 'S' appears", true, true))
  self.addedMindRune = self:remember("MindRuneAdded", DialogRequirement:message("The letter 'M' appears", true, true))
  self.addedEarthRune = self:remember("EarthRuneAdded", DialogRequirement:message("The letter 'E' appears", true, true))
  self.addedLawRune = self:remember("LawRuneAdded", DialogRequirement:message("The letter 'L' appears", true, true))
  self.addedLawRune2 =
    self:remember("LawRune2Added", DialogRequirement:message("You slide the Law Rune into the fifth depression", true, true))
  self.searchedMarkedWall =
    self:remember("SearchedMarkedWall", DialogRequirement:message("All put together make the word of a basic sense.", true, true))

  self.addedLumpCrystal = self:remember("LumpCrystalFurnace", DialogRequirement:message("needs two more pieces"))
  self.addedChunkCrystal = self:remember("ChunkCrystalFurnace", DialogRequirement:message("needs one more piece"))

  self.minimumQuestPoints = VarRequirement:new("QP", 107, ">=", "VarPlayer", "At least 107 quest points.")
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE)
  self.vialEmpty = ItemRequirement:new("Empty vial", id.Obj.VIAL_EMPTY)
  self.vialWater = ItemRequirement:new("Vial of water", id.Obj.VIAL_WATER)
  self.vialWaterHighlight = self.vialWater:copy():setHighlightInInventory()
  self.papyrus = ItemRequirement:new("Papyrus", id.Obj.PAPYRUS, 3):setObtainableDuringQuest()
  self.charcoal = ItemRequirement:new("Charcoal", id.Obj.CHARCOAL)
  self.unpoweredOrb = ItemRequirement:new("Unpowered orb", id.Obj.STAFFORB):setTooltip("Bring 2 if taking the easy route.")
  self.goldBars = ItemRequirement:new("Gold bars", id.Obj.GOLD_BAR, 2):setNote("Bring extra in case smithing the gold bowl fails.")
  self.grimyArdrigal = ItemRequirement:new("Grimy ardrigal", id.Obj.UNIDENTIFIED_ARDRIGAL)
  self.grimySnakeWeed = ItemRequirement:new("Grimy snake weed", id.Obj.UNIDENTIFIED_SNAKE_WEED)
  self.cleanArdrigal = ItemRequirement:new("Clean ardrigal", id.Obj.ARDRIGAL):setObtainableDuringQuest()
  self.cleanArdrigalHighlight = self.cleanArdrigal:copy():setHighlightInInventory()
  self.cleanSnakeWeed = ItemRequirement:new("Clean snake weed", id.Obj.SNAKE_WEED):setObtainableDuringQuest()
  self.cleanSnakeWeedHighlight = self.cleanSnakeWeed:copy():setHighlightInInventory()
  self.opal = ItemRequirement:new("Opal", id.Obj.OPAL)
  self.jade = ItemRequirement:new("Jade", id.Obj.JADE)
  self.redTopaz = ItemRequirement:new("Red topaz", id.Obj.RED_TOPAZ)
  self.sapphire = ItemRequirement:new("Sapphire", id.Obj.SAPPHIRE)
  self.emerald = ItemRequirement:new("Emerald", id.Obj.EMERALD)
  self.ruby = ItemRequirement:new("Ruby", id.Obj.RUBY)
  self.diamond = ItemRequirement:new("Diamond", id.Obj.DIAMOND)
  self.lockpick = ItemRequirement:new("Lockpick", id.Obj.LOCKPICK)
  self.hairClip = ItemRequirement:new("Hair clip", id.Obj.KR_HAIRCLIP)
  self.masterThiefLockpick = ItemRequirement:new("Master thief's lockpick", id.Obj.SAFES_REWARD_LOCKPICK)
    :includeToolBelt("TOOLBELT_LOCKPICK")

  self.unaugmentedHatchet = ItemRequirement:new("Unaugmented rune hatchet or better", UnaugmentedHatchet)
    :setNote("For building the totem. It must be in your inventory and unaugmented. The toolbelt will not work.")
  self.anyHatchet =
    ItemRequirement:new("Any hatchet", UnaugmentedHatchet):includeToolBelt("TOOLBELT_HATCHET"):setNote("For chopping trees and bushes.")
  self.anyPickaxe = ItemRequirement:new("Any pickaxe", Pickaxes):includeToolBelt("TOOLBELT_PICKAXE")
  self.anyMachete = ItemRequirement:new("Any machete", Machetes):includeToolBelt("TOOLBELT_MACHETE")
  self.chargeWaterOrb = SpellRequirement:new(Spells.CHARGE_WATER_ORB, 1)
  self.chargeEarthOrb = SpellRequirement:new(Spells.CHARGE_EARTH_ORB, 1)
  self.chargeFireOrb = SpellRequirement:new(Spells.CHARGE_FIRE_ORB, 1)
  self.chargeAirOrb = SpellRequirement:new(Spells.CHARGE_AIR_ORB, 1)
  self.chargeWaterOrb2 = SpellRequirement:new(Spells.CHARGE_WATER_ORB, 2)
  self.chargeEarthOrb2 = SpellRequirement:new(Spells.CHARGE_EARTH_ORB, 2)
  self.chargeFireOrb2 = SpellRequirement:new(Spells.CHARGE_FIRE_ORB, 2)
  self.chargeAirOrb2 = SpellRequirement:new(Spells.CHARGE_AIR_ORB, 2)
  self.earthRune = RuneRequirement:new("EARTH", 1)
  self.soulRune = RuneRequirement:new("SOUL", 1)
  self.mindRune = RuneRequirement:new("MIND", 1)
  self.lawRune2 = RuneRequirement:new("LAW", 2)

  self.wallRunes = { self.soulRune, self.mindRune, self.earthRune, self.lawRune2 }
  self.singleCastChargeOrb = Logic.OR(self.chargeAirOrb, self.chargeWaterOrb, self.chargeEarthOrb, self.chargeFireOrb)
  self.doubleCastChargeOrb = Logic.OR(self.chargeWaterOrb2, self.chargeEarthOrb2, self.chargeFireOrb2, self.chargeAirOrb2)
  self.thingsThatPickLocks = Logic.OR(self.lockpick, self.hairClip, self.masterThiefLockpick)
  self.jungleClearingItems = { self.anyHatchet, self.anyMachete }

  self.itemReqs = {
    self.anyHatchet,
    self.unaugmentedHatchet,
    self.anyMachete,
    self.anyPickaxe,
    self.rope,
    self.vialEmpty,
    self.vialWater,
    self.papyrus,
    self.charcoal,
    self.unpoweredOrb,
    self.goldBars,
    self.cleanArdrigal,
    self.cleanSnakeWeed,
    self.opal,
    self.jade,
    self.redTopaz,
    self.sapphire,
    self.emerald,
    self.ruby,
    self.diamond,
    self.thingsThatPickLocks,
    self.doubleCastChargeOrb,
    self.soulRune,
    self.mindRune,
    self.earthRune,
    self.lawRune2,
  }

  -- Npc Requirements
  self.isGujuoNearby = NPCRequirement:new("Gujuo", id.NPC.GUJUO)
  self.isNezikchenedNearby = NPCRequirement:new("Nezikchened", id.NPC.NEZIKCHENED)
  self.isEchnedNearby = NPCRequirement:new("", id.NPC.ECHNED_ZEKIN)
  self.isViyeldiNearby = NPCRequirement:new("", id.NPC.VIYELDI)
  self.isRanalphNearby = NPCRequirement:new("", id.NPC.RANALPH_DEVERE)
  self.isIrvigNearby = NPCRequirement:new("", id.NPC.IRVIG_SENAY)
  self.isSanNearby = NPCRequirement:new("", id.NPC.SAN_TOJALON)

  -- Loc Requirements
  self.addedRope = LocRequirement:new(nil, id.Loc.LG_WINCHDOWN_ROPE)
  self.isSacredWaterNearby = LocRequirement:new(nil, id.Loc.LGWATERPOOL)
  self.isSaplingNearby = LocRequirement:new(nil, id.Loc.YOMMITREE_SAPLING)
  self.isAdultNearby = LocRequirement:new(nil, id.Loc.YOMMITREE_ADULT)
  self.isFelledNearby = LocRequirement:new(nil, id.Loc.YOMMITREE_FELLED)
  self.isTrimmedNearby = LocRequirement:new(nil, id.Loc.YOMMITREE_TRIMMED)
  self.isTotemNearby = LocRequirement:new(nil, id.Loc.YOMMITREE_TOTEM)

  -- Ground Item Requirements
  self.sapphirePlaced = GroundItemRequirement:new(id.Obj.SAPPHIRE, Zone:new(GemPlacements.Sapphire.Point), true)
  self.emeraldPlaced = GroundItemRequirement:new(id.Obj.EMERALD, Zone:new(GemPlacements.Emerald.Point), true)
  self.rubyPlaced = GroundItemRequirement:new(id.Obj.RUBY, Zone:new(GemPlacements.Ruby.Point), true)
  self.diamondPlaced = GroundItemRequirement:new(id.Obj.DIAMOND, Zone:new(GemPlacements.Diamond.Point), true)
  self.opalPlaced = GroundItemRequirement:new(id.Obj.OPAL, Zone:new(GemPlacements.Opal.Point), true)
  self.jadePlaced = GroundItemRequirement:new(id.Obj.JADE, Zone:new(GemPlacements.Jade.Point), true)
  self.redTopazPlaced = GroundItemRequirement:new(id.Obj.RED_TOPAZ, Zone:new(GemPlacements.RedTopaz.Point), true)
  self.allGemsPlaced = Logic.AND(
    self.sapphirePlaced,
    self.emeraldPlaced,
    self.rubyPlaced,
    self.diamondPlaced,
    self.redTopazPlaced,
    self.jadePlaced,
    self.opalPlaced
  )

  -- Quest items obtained
  self.radimusNotes = ItemRequirement:new("Radimus notes", { id.Obj.THKARAMJAMAP, id.Obj.THKARAMJAMAPCOMP })
  self.radimusNotesSketching = self.radimusNotes:copy():setHighlightInInventory():setRightClick()
  self.radimusNotesComplete = ItemRequirement:new("Radimus notes", id.Obj.THKARAMJAMAPCOMP)
  self.radimusNotesCompleteHighlight = self.radimusNotesComplete:copy():setHighlightInInventory():setRightClick()
  self.bullRoarer = ItemRequirement:new("Bull roarer", id.Obj.BULLROARER)
  self.bindingBook = ItemRequirement:new("Binding book", id.Obj.BOOK_OF_BINDING)
  self.hollowReed = ItemRequirement:new("Hollow Reed", id.Obj.REED_HOLLOW)
  self.goldBowlSketch = ItemRequirement:new("Sketch", id.Obj.GOLDBOWLPIC)
  self.goldBowl = ItemRequirement:new("Gold bowl", GoldBowl)
  self.goldBowlFull = ItemRequirement:new("Filled blessed gold bowl", id.Obj.GOLDBOWLBLESS_PURE)
  self.goldBowlFullHighlight = self.goldBowlFull:copy():setHighlightInInventory()
  self.goldBowlBlessed = ItemRequirement:new("Blessed gold bowl", { id.Obj.GOLDBOWLBLESS_EMPTY, id.Obj.GOLDBOWLBLESS_PURE })
  self.yommiSeeds = ItemRequirement:new("Yommi tree seeds", id.Obj.YOMMISEEDS)
  self.yommiSeedsHighlight = self.yommiSeeds:copy():setHighlightInInventory()
  self.germinatedYommiSeeds = ItemRequirement:new("Yommi tree seeds", id.Obj.YOMMISEEDS_GERM)
  self.ardrigalMixture = ItemRequirement:new("Ardrigal mixture", id.Obj.ARDRIGAL_SOL):setHighlightInInventory()
  self.snakeweedMixture = ItemRequirement:new("Snakeweed mixture", id.Obj.SNAKEWEED_SOL):setHighlightInInventory()
  self.braveryPotion = ItemRequirement:new("Bravery potion", id.Obj.BRAVERY_POT)
  self.hunkCrystal = ItemRequirement:new("Hunk of crystal", id.Obj.HEARTCRYSTAL_SECTIONB)
  self.chunkCrystal = ItemRequirement:new("Hunk of crystal", id.Obj.HEARTCRYSTAL_SECTIONA)
  self.lumpCrystal = ItemRequirement:new("Hunk of crystal", id.Obj.HEARTCRYSTAL_SECTIONC)
  self.heartCrystal = ItemRequirement:new("Heart crystal", id.Obj.HEARTCRYSTAL):setRightClick()
  self.heartCrystalActivated = ItemRequirement:new("Heart crystal (activated)", id.Obj.HEARTCRYSTAL_GLOW):setRightClick()
  self.darkDagger = ItemRequirement:new("Dark dagger", id.Obj.DEATHDAGGER)
  self.glowingDagger = ItemRequirement:new("Glowing dagger", id.Obj.DEATHDAGGERDONE)
  self.yommiTotem = ItemRequirement:new("Yommi totem", id.Obj.THTOTEMPOLE)
  self.gildedTotem = ItemRequirement:new("Gilded totem", id.Obj.THTOTEMPOLEGIFT)
  self.jungleSketchItems = { self.radimusNotesSketching, self.papyrus, self.charcoal }

  -- Section requirements
  -- Player prayer points are scaled x10 (e.g. 1000 = 100 prayer points)
  self.prayerPointsNeeded = VarRequirement:new("PRAYER_POINTS", 1000, ">=", "VarPlayer", "At least 100 prayer points")
  self.mapKharaziJungleReqs = { self.radimusNotes, self.papyrus, self.charcoal }
  self.viyeldiCavesReqs = {
    self.radimusNotes,
    self.bullRoarer,
    self.thingsThatPickLocks,
    self.anyPickaxe,
    self.soulRune,
    self.mindRune,
    self.earthRune,
    self.lawRune2,
    self.opal,
    self.jade,
    self.redTopaz,
    self.sapphire,
    self.emerald,
    self.ruby,
    self.diamond,
    FreeInventorySlotRequirement:new(4),
  }
  self.sacredPoolReqs = {
    self.radimusNotes,
    self.vialEmpty,
    self.goldBars,
    self.bindingBook,
    self.goldBowlSketch,
    self.bullRoarer,
    self.prayerPointsNeeded,
  }

  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food"):setGearPreference("food")
  self.combatLevel = Requirement:new("100 Combat Level")
  self.prayerPotions = ItemRequirement:category("Prayer potions", id.Category.SETS_POTION_PRAYER)
  self.bittercapMushrooms = ItemRequirement:new("Bittercap mushrooms", id.Obj.BITTERCAP_MUSHROOM, 5)
    :setNote("To repair fairy ring CJS after A Fairy Tale II - Cure a Queen.")
  self.silverlight = ItemRequirement:new("Silverlight", id.Obj.SILVERLIGHT)
  self.darklight = ItemRequirement:new("Darklight", id.Obj.DARKLIGHT)

  self.itemRecs = {
    self.combatLevel,
    self.combatGear,
    self.food,
    self.prayerPotions,
    self.bittercapMushrooms,
    self.vialEmpty:copy():setNote("If you want to create holy water."),
    Requirement:new("Beast of burden"):setNote("Helps carry more items and reduce banking."),
    Requirement:new("Portable fairy ring"):setNote("Useful for quick access to the jungle after repairing fairy ring CJS."),
  }

  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 50, false),
    SkillRequirement:new(SkillType.CRAFTING, 50, false),
    SkillRequirement:new(SkillType.HERBLORE, 45, false),
    SkillRequirement:new(SkillType.MAGIC, 56, false),
    SkillRequirement:new(SkillType.MINING, 52, false),
    SkillRequirement:new(SkillType.PRAYER, 42, false),
    SkillRequirement:new(SkillType.SMITHING, 50, false),
    SkillRequirement:new(SkillType.STRENGTH, 50, false),
    SkillRequirement:new(SkillType.THIEVING, 50, false),
    SkillRequirement:new(SkillType.WOODCUTTING, 50, false),
  }
end

function LegendsQuest:setupZones()
  self.inLegendsZone1 = ZoneRequirement:new(LegendsZones.Guild1)
  self.inLegendsZone2 = ZoneRequirement:new(LegendsZones.Guild2)
  self.atWestJungleEntrance = ZoneRequirement:new(LegendsZones.WestJungleEntrance)
  self.atWestJunglePlant2 = ZoneRequirement:new(LegendsZones.WestJunglePlant2Entry)
  self.inKharaziJungle = ZoneRequirement:new({
    LegendsZones.Kharazi1,
    LegendsZones.Kharazi2,
    LegendsZones.Kharazi3,
    LegendsZones.Kharazi4,
    LegendsZones.Kharazi5,
    LegendsZones.Kharazi6,
  })
  self.inWestKharazi = ZoneRequirement:new(LegendsZones.WestKharazi)
  self.inMiddleKharazi = ZoneRequirement:new(LegendsZones.MiddleKharazi)
  self.inEastKharazi = ZoneRequirement:new(LegendsZones.EastKharazi)
  self.atEastExitTree = ZoneRequirement:new(LegendsZones.EastJungleTreeExit)
  self.atEastExitBush2 = ZoneRequirement:new(LegendsZones.EastJunglePlant2Exit)
  self.atEastEntryTree = ZoneRequirement:new(LegendsZones.EastJungleTreeEntry)
  self.atEastEntryBush2 = ZoneRequirement:new(LegendsZones.EastJunglePlant2Entry)
  self.inCaves = ZoneRequirement:new({ LegendsZones.ViyeldiCaves, LegendsZones.ChallengeCave })
  self.inBoulderCave = ZoneRequirement:new({ LegendsZones.BoulderCave1, LegendsZones.BoulderCave2 })
  self.inFire = ZoneRequirement:new({ LegendsZones.Fire1, LegendsZones.Fire2, LegendsZones.Fire3 })
  self.inCaveRoom6 = ZoneRequirement:new({ LegendsZones.CaveRoom6_1, LegendsZones.CaveRoom6_2 })
  self.inCaveRoom5 =
    ZoneRequirement:new({ LegendsZones.CaveRoom5_1, LegendsZones.CaveRoom5_2, LegendsZones.CaveRoom5_3, LegendsZones.CaveRoom5_4 })
  self.inCaveRoom4Start = ZoneRequirement:new({ LegendsZones.CaveRoom4_1, LegendsZones.CaveRoom4_2 })
  self.inCaveRoom4End = ZoneRequirement:new({ LegendsZones.CaveRoom4_3, LegendsZones.CaveRoom4_4, LegendsZones.CaveRoom4_5 })
  self.inCaveRoom3 = ZoneRequirement:new(LegendsZones.CaveRoom3)
  self.inCaveRoom2 = ZoneRequirement:new({ LegendsZones.CaveRoom2_1, LegendsZones.CaveRoom2_2 })
  self.inCaveRoom1 = ZoneRequirement:new({ LegendsZones.CaveRoom1_1, LegendsZones.CaveRoom1_2 })
  self.atBoulder1 = ZoneRequirement:new(LegendsZones.Boulder1)
  self.atBoulder2 = ZoneRequirement:new(LegendsZones.Boulder2)
  self.atBoulder3 = ZoneRequirement:new(LegendsZones.Boulder3)
  self.atViyeldiCaveEntrance = ZoneRequirement:new({ LegendsZones.ViyeldiCaveEntrance_1, LegendsZones.ViyeldiCaveEntrance_2 })
  self.betweenLedgeAndLedge1 = ZoneRequirement:new({ LegendsZones.ViyeldiCaveLedgeLedge1 })
  self.betweenLedge1AndLedge2 = ZoneRequirement:new({ LegendsZones.ViyeldiCaveLedge1Ledge2_1, LegendsZones.ViyeldiCaveLedge1Ledge2_2 })
  self.betweenLedge2AndRock1 = ZoneRequirement:new({ LegendsZones.ViyeldiCaveLedge2ClimbRock1 })
  self.betweenRock1AndRock2 = ZoneRequirement:new({ LegendsZones.ViyeldiCaveClimbRock1ClimbRock2 })
  self.betweenRock2AndRock3 = ZoneRequirement:new({ LegendsZones.ViyeldiCaveClimbRock2ClimbRock3 })
  self.inViyeldiCaves = ZoneRequirement:new({ LegendsZones.ViyeldiCaves1, LegendsZones.ViyeldiCaves2 })
  self.onViyeldiRockPath = Logic.OR(
    self.atViyeldiCaveEntrance,
    self.betweenLedgeAndLedge1,
    self.betweenLedge1AndLedge2,
    self.betweenLedge2AndRock1,
    self.betweenRock1AndRock2,
    self.betweenRock2AndRock3
  )
end

function LegendsQuest:setupSteps()
  self.talkToGuards = NpcStep:new(self, "Talk to a Legends' guard at the Legend's Guild.", LegendsGuardsNpc, wp(2730, 3348, 0))
    :addTele()
    :addDialogStep("Can I speak to someone in charge?", "Can I go on the quest?", "Yes, I'd like to talk to Grand Vizier Erkle.")

  self.talkToRadimusErkle = NpcStep:new(self, "Talk to Radimus Erkle.", RadimusOutsideNpc, wp(2725, 3369, 0))
    :addDialogStep("Yes actually, what's involved?", "Accept Quest")
    :setAllowMultipleHighlights(false)
  self.takePapyrusFromTable =
    ObjStep:new(self, "Take 3 pieces of papyrus from the table. Hop worlds to quickly obtain them.", id.Obj.PAPYRUS, wp(2724, 3367, 0))
  self.startQuest = ConditionalStep:new(self, self.talkToGuards)
    :addStep(Logic.AND(Logic.NOT(self.papyrus), Logic.OR(self.inLegendsZone1, self.inLegendsZone2)), self.takePapyrusFromTable)
    :addStep(Logic.AND(Logic.NOT(self.radimusNotes), Logic.OR(self.inLegendsZone1, self.inLegendsZone2)), self.talkToRadimusErkle)
  self.getNotesBackFromRadimus = NpcStep:new(self, "Return to Radimus Erkle to get his notes.", RadimusOutsideNpc, wp(2725, 3369, 0))
    :addDialogStep("Terrible, I've lost my map of the Kharazi Jungle.")

  self.makeWayToKharaziJungle = DetailedStep
    :new(
      self,
      "Travel to the Kharazi Jungle in south Karamja. The Karamja lodestone or fairy ring CKS will get you close, then continue to run south.",
      wp(2795, 2943, 0)
    )
    :addTele(Lodestones.Karamja)

  self.chopWestEntryPlant = LocStep:new(self, JungleBushEntryText, id.Loc.KHARAZI_JUNGLE_PLANT2)
    :addCoords(wp(2795, 2942, 0))
    :addRequirements(self.jungleClearingItems)
    :addRoute(C(0, 43, 45, 43, 63), C(0, 43, 45, 43, 58))
  self.chopWestEntryPlant2 = LocStep:new(self, JungleBushEntryText, id.Loc.KHARAZI_JUNGLE_PLANT1)
    :addCoords(wp(2795, 2940, 0))
    :addRequirements(self.jungleClearingItems)
    :addRoute(C(0, 43, 45, 43, 63), C(0, 43, 45, 43, 58))
  self.enterKharaziJungle = ConditionalStep:new(self, self.makeWayToKharaziJungle)
    :addStep(self.atWestJungleEntrance, self.chopWestEntryPlant)
    :addStep(self.atWestJunglePlant2, self.chopWestEntryPlant2)

  self.moveToWest = DetailedStep:new(self, "Go to the west of the Kharazi Jungle.", wp(2791, 2917, 0))
    :addHighlightZones(LegendsZones.WestKharazi, { item = id.Obj.THKARAMJAMAP })
  self.sketchWestNotes = DetailedStep:new(self, "Right-click Complete on Radimus notes to sketch west Kharazi.", nil)
    :addRequirements(self.jungleSketchItems)
  self.sketchWest = ConditionalStep:new(self, self.moveToWest):addStep(self.inWestKharazi, self.sketchWestNotes)

  self.moveToMiddle = DetailedStep:new(self, "Go to the middle of the Kharazi Jungle.", wp(2852, 2915, 0))
    :addHighlightZones(LegendsZones.MiddleKharazi, { item = id.Obj.THKARAMJAMAP })
  self.sketchMiddleNotes = DetailedStep:new(self, "Right-click Complete on Radimus notes to sketch middle Kharazi.", nil)
    :addRequirements(self.jungleSketchItems)
  self.sketchMiddle = ConditionalStep:new(self, self.moveToMiddle):addStep(self.inMiddleKharazi, self.sketchMiddleNotes)

  self.moveToEast = DetailedStep:new(self, "Go to the east of the Kharazi Jungle.", wp(2910, 2916, 0))
    :addHighlightZones(LegendsZones.EastKharazi, { item = id.Obj.THKARAMJAMAP })
  self.sketchEastNotes = DetailedStep:new(self, "Right-click Complete on Radimus notes to sketch east Kharazi.", nil)
    :addRequirements(self.jungleSketchItems)
  self.sketchEast = ConditionalStep:new(self, self.moveToEast):addStep(self.inEastKharazi, self.sketchEastNotes)

  self.mapKharaziJungle = ConditionalStep:new(self, self.enterKharaziJungle)
    :addStep(Logic.NOT(self.radimusNotes), self.getNotesBackFromRadimus)
    :addStep(Logic.AND(self.inKharaziJungle, self.westKharaziComplete, self.middleKharaziComplete), self.sketchEast)
    :addStep(Logic.AND(self.inKharaziJungle, self.westKharaziComplete), self.sketchMiddle)
    :addStep(self.inKharaziJungle, self.sketchWest)

  self.useNotesOnForester = NpcStep:new(
    self,
    "Use the Radimus notes on a Jungle Forester outside the Kharazi Jungle.",
    JungleForesterNpc,
    wp(2862, 2943, 0),
    self.radimusNotesCompleteHighlight
  )
    :addDialogStep("Yes, go ahead make a copy!")
    :addIcon(id.Obj.THKARAMJAMAPCOMP)

  self.chopEastExitBush = LocStep:new(self, JungleBushExitText, id.Loc.KHARAZI_JUNGLE_PLANT1)
    :addCoords(wp(2864, 2935, 0))
    :addRequirements(self.jungleClearingItems)
    :addRoute(C(0, 44, 45, 48, 61), C(0, 44, 45, 48, 54))
  self.chopEastExitTree = LocStep:new(self, JungleTreeExitText, id.Loc.KHARAZI_JUNGLE_TREE1)
    :addCoords(wp(2864, 2937, 0))
    :addRequirements(self.jungleClearingItems)
    :addRoute(C(0, 44, 45, 48, 61), C(0, 44, 45, 48, 54))
  self.chopEastExitBush2 = LocStep:new(self, JungleBushExitText, id.Loc.KHARAZI_JUNGLE_PLANT1)
    :addCoords(wp(2864, 2939, 0))
    :addRequirements(self.jungleClearingItems)
    :addRoute(C(0, 44, 45, 48, 61), C(0, 44, 45, 48, 54))

  self.leaveJungleAndGiveForesterNotes =
    ConditionalStep:new(self, self.useNotesOnForester, "Allow the Jungle Forester to make a copy the the complete Radimus notes.")
      :addStep(self.atEastExitTree, self.chopEastExitTree)
      :addStep(self.atEastExitBush2, self.chopEastExitBush2)
      :addStep(self.inKharaziJungle, self.chopEastExitBush)

  self.chopEastEntryBush = LocStep:new(self, JungleBushEntryText, id.Loc.KHARAZI_JUNGLE_PLANT2)
    :addCoords(wp(2864, 2940, 0))
    :addRequirements(self.jungleClearingItems)
    :addRoute(C(0, 44, 45, 48, 61), C(0, 44, 45, 48, 54))
  self.chopEastEntryTree = LocStep:new(self, JungleTreeEntryText, id.Loc.KHARAZI_JUNGLE_TREE1)
    :addCoords(wp(2864, 2938, 0))
    :addRequirements(self.jungleClearingItems)
    :addRoute(C(0, 44, 45, 48, 61), C(0, 44, 45, 48, 54))
  self.chopEastEntryBush2 = self.chopEastExitBush:copy():setText(JungleBushEntryText)
  self.enterJungleWithRoarer = ConditionalStep
    :new(
      self,
      self.chopEastEntryBush,
      "Enter the Kharazi Jungle with the Bull roarer. Bring all items required for this section (see overview window) as it's a long walk back."
    )
    :addRequirements(self.bullRoarer)
    :addStep(self.atEastEntryTree, self.chopEastEntryTree)
    :addStep(self.atEastEntryBush2, self.chopEastEntryBush2)

  self.talkToGujuo = NpcStep:new(self, "Talk to Gujuo.", id.NPC.GUJUO):addDialogStep(
    "I was hoping to attract the attention of a native.",
    "I want to develop friendly relations with your people.",
    "Can you get your people together?",
    "What can we do instead then?",
    "How do we make the totem pole?",
    "I will release Ungadulu."
  )
  self.swingBullRoarer = ObjStep:new(
    self,
    "Swing the Bull roarer until Gujuo appears. Nearby NPCs may attack you. If so, defeat them and retry swinging the Bull roarer.",
    id.Obj.BULLROARER,
    nil,
    self.bullRoarer:copy():setHighlightInInventory()
  )
  self.talkWithGujuo = ConditionalStep:new(self, self.enterJungleWithRoarer, "Enter the Kharazi Jungle and talk to Gujuo.")
    :addStep(self.isGujuoNearby, self.talkToGujuo)
    :addStep(self.inKharaziJungle, self.swingBullRoarer)

  self.talkToGujuo2 =
    NpcStep:new(self, "Talk to Gujuo to get the sketch.", id.NPC.GUJUO)
      :addDialogStep("I need some pure water to douse some magic flames.", "Where is the pool of sacred water?", "What kind of a vessel?")
  self.swingBullRoarer2 = self.swingBullRoarer:copy()
  self.leaveCaves = LocStep:new(self, "Leave the cave back to the surface.", id.Loc.DI2_CAVE_WALL_EXIT_LIGHT_BROWN, wp(2771, 9342, 0))
  self.investigateFirewall = LocStep:new(self, "Right-click investigate the fire wall.", Firewall, wp(2788, 9333, 0))
    :setRightClick()
    :addDialogStep("How can I extinguish the flames?", "Where do I get pure water from?")
  self.enterMossyRock = LocStep:new(
    self,
    "Search and then enter the Mossy Rocks in the north west Kharazi jungle. This may take a few attempts.",
    id.Loc.LGSHAMANCAVEROCK1,
    wp(2781, 2936, 0)
  ):addDialogStep("Yes, I'll crawl through, I'm very athletic.")
  self.enterJungleWithRoarerCaves1 = self.enterJungleWithRoarer:copy()

  self.investigateTheCaves = ConditionalStep:new(self, self.enterJungleWithRoarerCaves1)
    :addStep(Logic.AND(self.inKharaziJungle, self.talkedToUngadulu, self.isGujuoNearby), self.talkToGujuo2)
    :addStep(Logic.AND(self.inKharaziJungle, self.talkedToUngadulu), self.swingBullRoarer2)
    :addStep(Logic.AND(self.inCaves, self.talkedToUngadulu), self.leaveCaves)
    :addStep(self.inCaves, self.investigateFirewall)
    :addStep(self.inKharaziJungle, self.enterMossyRock)

  self.enterJungleWithRoarerCaves2 = self.enterJungleWithRoarer:copy()
  self.swingBullRoarer3 = self.swingBullRoarer:copy()
  self.talkToGujuo3 = self.talkToGujuo:copy()
  self.fightNezikchenedInFire = NpcStep:new(
    self,
    "Fight Nezikchened. Move away once defeated or you will be hit for 2500+ typeless damage.",
    id.NPC.NEZIKCHENED,
    wp(2793, 9329, 0)
  )
  self.useBindingBookOnUngadulu = NpcStep:new(
    self,
    "Right-click Use the Binding book on Ungadulu.",
    UngaduluNpc,
    wp(2792, 9328, 0),
    self.bindingBook:copy():setHighlightInInventory():setRightClick()
  ):addIcon(id.Obj.BOOK_OF_BINDING)
  self.useGoldBowlOnFirewall = LocStep:new(self, "Use the gold bowl on the fire wall.", Firewall, wp(2789, 9333, 0))
    :addRequirements(self.goldBowlBlessed:copy():setHighlightInInventory())
    :addIcon(id.Obj.GOLDBOWLBLESS_PURE)
  self.enterMossyRockWithBowl = self.enterMossyRock:copy():addRequirements(self.goldBowlFull)

  self.makeBowl = LocStep:new(self, "Travel to an anvil and make a gold bowl.", id.Loc.SMITHING_HUMAN_ANVIL, wp(2790, 3101, 0))
    :addRequirements({ self.goldBars, self.goldBowlSketch })
    :addDialogStep("Golden bowl")
    :addTele(Lodestones.Karamja)
  self.useReedOnPool = LocStep:new(self, "Use the reed on the pool of water.", id.Loc.SACRED_WATER, wp(2837, 2915, 0))
    :addRequirements({ self.hollowReed, self.goldBowlBlessed })
    :addIcon(id.Obj.REED_HOLLOW)
  self.getReedFromReeds = LocStep:new(self, "Cut a hollow reed from the tall reeds.", id.Loc.TALL_REEDS, wp(2837, 2917, 0))
    :allowMultipleHighlights(false)
  self.talkToGujuoWithBowl = NpcStep
    :new(self, "Talk to Gujuo with the gold bowl.", id.NPC.GUJUO, nil, self.goldBowl, self.prayerPointsNeeded)
    :addDialogStep("Yes, I'd like you to bless my gold bowl.", "Yes, please!")
    :addRecommended(self.prayerPotions)
  self.swingBullRoarer4 = self.swingBullRoarer:copy()

  self.makeWayToKharaziJungle2 = self.makeWayToKharaziJungle
    :copy()
    :setText("Return to the Kharazi Jungle in southern Karamja with your gold bowl and be prepared for a fight.")
    :addRecommended(self.combatGear)
  self.enterKharaziJungle2 = ConditionalStep:new(self, self.makeWayToKharaziJungle2)
    :addStep(self.atWestJungleEntrance, self.chopWestEntryPlant:copy())
    :addStep(self.atWestJunglePlant2, self.chopWestEntryPlant2:copy())

  self.blessBowl = ConditionalStep:new(self, self.makeBowl, "Create the blessed gold bowl and fill it with water.")
    :addStep(Logic.AND(self.inKharaziJungle, self.goldBowlBlessed:alsoCheckBank(), self.hollowReed), self.useReedOnPool)
    :addStep(Logic.AND(self.inKharaziJungle, self.goldBowlBlessed:alsoCheckBank()), self.getReedFromReeds)
    :addStep(Logic.AND(self.inKharaziJungle, self.goldBowl:alsoCheckBank(), self.isGujuoNearby), self.talkToGujuoWithBowl)
    :addStep(Logic.AND(self.inKharaziJungle, self.goldBowl:alsoCheckBank()), self.swingBullRoarer4)
    :addStep(self.goldBowl:alsoCheckBank(), self.enterKharaziJungle2)

  for _, gem in pairs(GemPlacements) do
    self["place" .. gem.Name:gsub("%s+", "")] = LocStep:new(
      self,
      ("Use %s %s on the %s carved rock. If you already have, search it instead."):format(gem.Article, gem.Name, gem.Location),
      id.Loc.LG_GEMPLACEROCK,
      gem.Point,
      gem.Requirement:copy():setHighlightInInventory():setRightClick()
    )
      :addIcon(gem.ObjId)
      :setMaxRange(0)
      :allowMultipleHighlights(false)
  end

  self.bookNearby = GroundItemRequirement:new(id.Obj.BOOK_OF_BINDING)
  self.pickUpBook = ObjStep:new(self, "Pick up the binding book.", id.Obj.BOOK_OF_BINDING)
  self.waitForBook = DetailedStep:new(self, "Wait for the binding book to appear.")

  self.gemPuzzleSteps = ConditionalStep:new(self, self.placeSapphire)
    :addStep(
      Logic.AND(self.sapphirePlaced, self.emeraldPlaced, self.rubyPlaced, self.diamondPlaced, self.redTopazPlaced, self.jadePlaced),
      self.placeOpal
    )
    :addStep(Logic.AND(self.sapphirePlaced, self.rubyPlaced, self.diamondPlaced, self.redTopazPlaced, self.jadePlaced), self.placeEmerald)
    :addStep(Logic.AND(self.sapphirePlaced, self.rubyPlaced, self.diamondPlaced, self.redTopazPlaced), self.placeJade)
    :addStep(Logic.AND(self.sapphirePlaced, self.rubyPlaced, self.diamondPlaced), self.placeRedTopaz)
    :addStep(Logic.AND(self.sapphirePlaced, self.rubyPlaced), self.placeDiamond)
    :addStep(Logic.AND(self.sapphirePlaced), self.placeRuby)
  self.solveGemPuzzle =
    PuzzleWrapperStep:new(self, self.gemPuzzleSteps, "Solve the gem puzzle by placing the gems in the correct Carved rocks.")
  self.completeGemPuzzle = ConditionalStep:new(self, self.solveGemPuzzle, "Complete the gem puzzle.")
    :addStep(self.bookNearby, self.pickUpBook)
    :addStep(self.allGemsPlaced, self.waitForBook)

  self.useSoulRune = ObjStep:new(self, "Use a soul rune on the marked wall.", RuneDoor, wp(2779, 9305, 0), self.soulRune)
    :addIcon(id.Obj.SOULRUNE)
  self.useMindRune = ObjStep:new(self, "Use a mind rune on the marked wall.", RuneDoor, wp(2779, 9305, 0), self.mindRune)
    :addIcon(id.Obj.MINDRUNE)
  self.useEarthRune = ObjStep:new(self, "Use an earth rune on the marked wall.", RuneDoor, wp(2779, 9305, 0), self.earthRune)
    :addIcon(id.Obj.EARTHRUNE)
  self.useLawRune = ObjStep:new(self, "Use a law rune on the marked wall.", RuneDoor, wp(2779, 9305, 0), self.lawRune2)
    :addIcon(id.Obj.LAWRUNE)
  self.useLawRune2 = self.useLawRune:copy():setText("Use another law rune on the marked wall.")
  self.searchMarkedWall = LocStep:new(self, "Search the marked wall.", RuneDoor, wp(2779, 9305, 0))
    :addDialogStep("Investigate the outline of the door.", "Yes, I'll go through!", "Yes, I'll read it.")
  self.jumpJaggedWall = LocStep:new(
    self,
    "Follow the cave around until you reach the Jagged wall and jump over it. Optionally, kill a Death wing to complete a Hard Karamja achievement.",
    id.Loc.CRUMBLED_WALL_LOW,
    wp(2791, 9294, 0)
  )
  self.enterGate2Door =
    LocStep:new(self, "Open the ancient gate.", { id.Loc.LGSTRENGTHTRIALGATEL, id.Loc.LGSTRENGTHTRIALGATER }, wp(2810, 9314, 0))
      :addDialogStep("Yes, I'm very strong, I'll force them open.")
  self.enterGate2Boulder1 = LocStep:new(self, "Smash the first boulder.", id.Loc.MINE_TEST_BOULDER1, wp(2810, 9328, 0))
  self.enterGate2Boulder2 = LocStep:new(self, "Smash the second boulder.", id.Loc.MINE_TEST_BOULDER2, wp(2810, 9324, 0))
  self.enterGate2Boulder3 = LocStep:new(self, "Smash the third boulder.", id.Loc.MINE_TEST_BOULDER3, wp(2810, 9320, 0))

  self.enterGate2 = ConditionalStep
    :new(self, self.enterGate2Door, "Smash through the boulders and enter the gate at the end of the corridor.")
    :addStep(self.atBoulder1, self.enterGate2Boulder1)
    :addStep(self.atBoulder2, self.enterGate2Boulder2)
    :addStep(self.atBoulder3, self.enterGate2Boulder3)

  self.enterGate1 = LocStep:new(
    self,
    "Right-click Search the gate.",
    { id.Loc.LGLOCKPICKGATEBOTTOML, id.Loc.LGLOCKPICKGATEBOTTOMR },
    wp(2809, 9332, 0),
    self.thingsThatPickLocks
  )
    :setRightClick()
    :addDialogStep("Yes, I'll pick the lock.")
  self.enterBookcase =
    LocStep:new(self, "Search the bookcase and slide past it. This may take a few attempts.", id.Loc.SHAMAN_BOOKCASE, wp(2796, 9339, 0))
      :addDialogStep("Yes please!")

  self.runeWallPuzzleSteps = ConditionalStep:new(self, self.useSoulRune, "Solve the rune wall puzzle.")
    :addStep(Logic.AND(self.inCaveRoom4End, self.addedLawRune), self.useLawRune2)
    :addStep(Logic.AND(self.inCaveRoom4End, self.addedEarthRune), self.useLawRune)
    :addStep(Logic.AND(self.inCaveRoom4End, self.addedMindRune), self.useEarthRune)
    :addStep(Logic.AND(self.inCaveRoom4End, self.addedSoulRune), self.useMindRune)

  self.runeWallPuzzle =
    PuzzleWrapperStep:new(self, self.runeWallPuzzleSteps, "Solve the rune wall puzzle by using the runes in the correct order.")

  self.enterMossyRockAgain = self.enterMossyRock:copy()
  self.searchMarkedWall2 = self.searchMarkedWall:copy():setText("Search the marked wall again.")
  self.solveRunePuzzle = ConditionalStep:new(self, self.enterMossyRockAgain, "Solve the rune puzzle.")
    :addStep(Logic.AND(self.inCaveRoom4End, self.addedLawRune2), self.searchMarkedWall2)
    :addStep(Logic.AND(self.inCaveRoom4End, self.searchedMarkedWall), self.runeWallPuzzle)
    :addStep(self.inCaveRoom4End, self.searchMarkedWall)
    :addStep(self.inCaveRoom4Start, self.jumpJaggedWall)
    :addStep(self.inCaveRoom3, self.enterGate2)
    :addStep(self.inCaveRoom2, self.enterGate1)
    :addStep(self.inCaveRoom1, self.enterBookcase)

  self.solveCaves = ConditionalStep:new(self, self.enterJungleWithRoarerCaves2)
    :addStep(Logic.AND(self.inFire, self.isNezikchenedNearby), self.fightNezikchenedInFire)
    :addStep(Logic.AND(self.inFire, self.bindingBook:alsoCheckBank()), self.useBindingBookOnUngadulu)
    :addStep(Logic.AND(self.inCaves, self.bindingBook:alsoCheckBank(), self.goldBowlFull), self.useGoldBowlOnFirewall)
    :addStep(Logic.AND(self.bindingBook:alsoCheckBank(), self.goldBowlFull), self.enterMossyRockWithBowl)
    :addStep(self.bindingBook:alsoCheckBank(), self.blessBowl)
    :addStep(self.inCaveRoom5, self.completeGemPuzzle)
    :addStep(self.goldBowlSketch, self.solveRunePuzzle)
    :addStep(Logic.AND(self.inKharaziJungle, self.isGujuoNearby), self.talkToGujuo3)
    :addStep(self.inKharaziJungle, self.swingBullRoarer3)
    :addStep(self.inCaves, self.leaveCaves)

  self.enterMossyRockAfterFight = self.enterMossyRock:copy()
  self.enterFireAfterFight = LocStep:new(self, "Touch the wall of fire to pass through it.", Firewall, wp(2789, 9333, 0))
  self.talkToUngadulu = NpcStep:new(self, "Right-click talk to Ungadulu.", UngaduluNpc)
    :setRightClick()
    :addDialogStep("I need to collect some Yommi tree seeds", "How do I grow the Yommi tree?", "What will you do now?")
  self.useBowlOnSeeds =
    DetailedStep:new(self, "Use the blessed bowl of water on the yommi seeds", nil, self.yommiSeedsHighlight, self.goldBowlFullHighlight)
  self.talkingToUngadulu = ConditionalStep:new(self, self.enterMossyRockAfterFight, "Complete the dialog with Ungadulu.")
    :addStep(self.yommiSeeds, self.useBowlOnSeeds)
    :addStep(self.inFire, self.talkToUngadulu)

  self.getReedFromReeds2 = self.getReedFromReeds:copy()
  self.useReedOnPool2 = self.useReedOnPool:copy()
  self.leaveCavesWithSeed = self.leaveCaves:copy()
  self.getReedFromReeds2 = self.getReedFromReeds:copy()
  self.getWaterFromPoolAttempt = ConditionalStep:new(self, self.getReedFromReeds2, "Leave and attempt to get water from the sacred pool.")
    :addStep(self.inFire, self.enterFireAfterFight)
    :addStep(self.inCaves, self.leaveCavesWithSeed)
    :addStep(self.hollowReed, self.useReedOnPool2)

  self.swingBullRoarerWithSeeds = self.swingBullRoarer:copy()
  self.talkToGujuoWithSeeds = NpcStep:new(self, "Talk to Gujuo.", id.NPC.GUJUO):addDialogStep(
    "The water pool has dried up and I need more water.",
    "Where is the source of the spring of pure water?",
    "If I went, could you help me?"
  )

  self.enterJungleAfterSeeds = self.enterKharaziJungle:copy()
  self.learnAboutThePool = ConditionalStep:new(self, self.enterJungleAfterSeeds, "Learn about the dry pool.")
    :addStep(self.isGujuoNearby, self.talkToGujuoWithSeeds)
    :addStep(self.inKharaziJungle, self.swingBullRoarerWithSeeds)

  self.addSnakeToArdrigalMixture =
    DetailedStep:new(self, "Add snake weed to the ardrigal mixture..", nil, self.cleanSnakeWeedHighlight, self.ardrigalMixture)
  self.addArdrigalToSnakeMixture =
    DetailedStep:new(self, "Add ardrigal to the snake weed mixture", nil, self.cleanArdrigalHighlight, self.snakeweedMixture)
  self.addArdrigal = DetailedStep:new(
    self,
    "Add ardrigal to a vial of water to make an ardrigal mixture.",
    nil,
    self.cleanArdrigalHighlight,
    self.vialWaterHighlight
  )

  self.cleanHerbs = DetailedStep:new(self, "Clean both grimy herbs.", nil):addRequirements({
    self.grimyArdrigal:copy():setHighlightInInventory(),
    self.grimySnakeWeed:copy():setHighlightInInventory(),
  })
  self.collectArdrigal = LocStep:new(
    self,
    "Collect a grimy ardrigal on the northern coast of Karamja. Watch out for aggressive Harpie Bug Swarms.",
    id.Loc.ARDRIGAL_PALM_FULL,
    wp(2870, 3115, 0)
  ):addTele(Lodestones.Karamja)
  self.collectSnakeWeed =
    LocStep:new(self, "Collect a grimy snake weed on the western coast of Karamja.", id.Loc.SNAKE_VINE_FULL, wp(2759, 3043, 0))
  self.gatherHerbs = ConditionalStep:new(self, self.addArdrigal, "Gather the herbs for the bravery potion.")
    :addStep(Logic.NOR(self.grimyArdrigal, self.cleanArdrigal), self.collectArdrigal)
    :addStep(Logic.NOR(self.grimySnakeWeed, self.cleanSnakeWeed), self.collectSnakeWeed)
    :addStep(Logic.NAND(self.cleanArdrigal, self.cleanSnakeWeed), self.cleanHerbs)

  self.drinkBraveryPotionAndClimbDown = LocStep:new(
    self,
    "Drink the bravery potion, then climb down the winch.",
    { id.Loc.LG_WINCHDOWN_NOROPE, id.Loc.LG_WINCHDOWN_ROPE },
    wp(2761, 9331, 0)
  )
    :addRequirements({ self.braveryPotion:copy():setHighlightInInventory() })
    :addDialogStep("Yes, I'll bravely drink the bravery potion", "Yes, I'll shimmy down the rope into possible doom.")
  self.useRopeOnWinch = LocStep:new(self, "Use the rope on the winch.", id.Loc.LG_WINCHDOWN_NOROPE, wp(2761, 9331, 0))
    :addRequirements(self.rope:copy():setHighlightInInventory())
    :addIcon(id.Obj.ROPE)

  local function castOnGate(spell)
    return LocStep:new(self, "Cast a charge orb spell on the ancient gate.", MagicTrialGate, wp(2763, 9316, 0))
      :addRequirements({ self.unpoweredOrb, spell })
  end

  self.useSpellOnDoor = ConditionalStep:new(self, castOnGate(self.singleCastChargeOrb))
  for _, spell in ipairs({ self.chargeAirOrb, self.chargeWaterOrb, self.chargeEarthOrb, self.chargeFireOrb }) do
    self.useSpellOnDoor:addStep(spell, castOnGate(spell))
  end

  self.spellDoorPuzzle = PuzzleWrapperStep:new(self, self.useSpellOnDoor, "Solve the riddle to enter the Ancient Gate.")

  self.searchMarkedWallToSource = self.searchMarkedWall:copy()
  self.jumpJaggedWallToSource =
    self.jumpJaggedWall:copy():setText("Follow the cave around until you reach the Jagged wall and jump over it.")
  self.enterGate2ToSource = self.enterGate2:copy()
  self.enterGate1ToSource = self.enterGate1:copy()
  self.enterBookcaseToSource = self.enterBookcase:copy()
  self.enterMossyRockToSource = self.enterMossyRock:copy()
  self.enterJungleToGoToSource = self.enterKharaziJungle:copy()

  self.reachingDeeperIntoTheCaves = ConditionalStep:new(self, self.gatherHerbs, "Explore deeper into the caves.")
    :addStep(Logic.AND(self.inCaveRoom6, self.addedRope), self.drinkBraveryPotionAndClimbDown)
    :addStep(self.inCaveRoom6, self.useRopeOnWinch)
    :addStep(self.inCaveRoom5, self.spellDoorPuzzle)
    :addStep(self.inCaveRoom4End, self.searchMarkedWallToSource)
    :addStep(self.inCaveRoom4Start, self.jumpJaggedWallToSource)
    :addStep(self.inCaveRoom3, self.enterGate2ToSource)
    :addStep(self.inCaveRoom2, self.enterGate1ToSource)
    :addStep(Logic.AND(self.inCaveRoom1, self.braveryPotion), self.enterBookcaseToSource)
    :addStep(Logic.AND(self.inKharaziJungle, self.braveryPotion), self.enterMossyRockToSource)
    :addStep(self.braveryPotion:alsoCheckBank(), self.enterJungleToGoToSource)
    :addStep(self.snakeweedMixture, self.addArdrigalToSnakeMixture)
    :addStep(self.ardrigalMixture, self.addSnakeToArdrigalMixture)

  local function useCrystalOnFurnace(crystal, itemId)
    return LocStep:new(self, "Use the heart fragment on the furnace in the northeast.", id.Loc.FURNACE_LEGENDSQUEST, wp(2427, 4727, 0))
      :addRequirements(crystal)
      :addIcon(itemId)
  end

  self.useLumpOnFurnace = useCrystalOnFurnace(self.lumpCrystal:copy():setHighlightInInventory(), LumpCrystal)
  self.useChunkOnFurnace = useCrystalOnFurnace(self.chunkCrystal:copy():setHighlightInInventory(), ChunkCrystal)
  self.useHunkOnFurnace = useCrystalOnFurnace(self.hunkCrystal:copy():setHighlightInInventory(), HunkCrystal)

  local function climbRockyLedge(rock)
    return LocStep:new(self, "Climb-over the Rocky Ledge.", rock.LocId, rock.At):addDialogStep("Yes, I can think of nothing more exciting!")
  end
  local function climbRocks(rock)
    return LocStep:new(self, "Climb-over the Rocks.", rock.LocId, rock.At):addDialogStep("Yes, I want to climb over the rocks.")
  end

  self.climbDownRockyLedge = climbRockyLedge(ViyeldiRocks.RockyLedge)
  self.climbDownRockyLedge1 = climbRockyLedge(ViyeldiRocks.RockyLedge1)
  self.climbDownRockyLedge2 = climbRockyLedge(ViyeldiRocks.RockyLedge2)
  self.climbDownViyeldiRock1 = climbRocks(ViyeldiRocks.ClimbRock1)
  self.climbDownViyeldiRock2 = climbRocks(ViyeldiRocks.ClimbRock2)
  self.climbDownViyeldiRock3 = climbRocks(ViyeldiRocks.ClimbRock3)

  self.climbDownRocks = ConditionalStep:new(self, self.climbDownRockyLedge, "Climb down the rocks to the bottom of the cave.")
    :addStep(self.betweenLedgeAndLedge1, self.climbDownRockyLedge1)
    :addStep(self.betweenLedge1AndLedge2, self.climbDownRockyLedge2)
    :addStep(self.betweenLedge2AndRock1, self.climbDownViyeldiRock1)
    :addStep(self.betweenRock1AndRock2, self.climbDownViyeldiRock2)
    :addStep(self.betweenRock2AndRock3, self.climbDownViyeldiRock3)

  self.defeatSkeletons = NpcStep:new(self, "Defeat the three skeletons to get the three heart fragments.", SkeletonNpc)
  self.collectCrystalsAndForgeHeart = ConditionalStep
    :new(self, self.useLumpOnFurnace, "Collect the heart fragments and make the heart crystal.")
    :addStep(self.onViyeldiRockPath, self.climbDownRocks)
    :addStep(Logic.AND(self.addedLumpCrystal, self.addedChunkCrystal), self.useHunkOnFurnace)
    :addStep(self.addedLumpCrystal, self.useChunkOnFurnace)
    :addStep(Logic.NAND(self.lumpCrystal, self.chunkCrystal, self.hunkCrystal), self.defeatSkeletons)

  self.climbDownWinch =
    LocStep:new(self, "Climb down the winch.", { id.Loc.LG_WINCHDOWN_NOROPE, id.Loc.LG_WINCHDOWN_ROPE }, wp(2761, 9331, 0))

  self.solvingViyeldiCaves = self:addDefaultChallengeCaveSteps(
    self
      :createDefaultCaveStep("Climb over the rocky ledges, defeat the skeletons, and make the heart crystal.")
      :addStep(self.inViyeldiCaves, self.collectCrystalsAndForgeHeart)
  )

  self.useHeartOnRecess =
    LocStep
      :new(self, "Right-click Use the heart on the recess next to the barrier to the south.", id.Loc.HEART_RECESS_EMPTY, wp(2422, 4691, 0))
      :addRequirements(self.heartCrystalActivated)
      :addIcon(id.Obj.HEARTCRYSTAL_GLOW)
  self.useHeartOnRock =
    LocStep
      :new(self, "Right-click Use the heart on the the mossy rock in the center of the area.", id.Loc.DRAGONS_EYE_ROCK, wp(2410, 471, 0))
      :addRequirements(self.heartCrystal)
      :addIcon(id.Obj.HEARTCRYSTAL)
  self.useHeart = self:addDefaultChallengeCaveSteps(
    self
      :createDefaultCaveStep()
      :addStep(self.heartCrystalActivated, self.useHeartOnRecess)
      :addStep(self.inViyeldiCaves, self.useHeartOnRock)
  )

  self.talkToEchned = NpcStep:new(self, "Talk to Echned Zekin", id.NPC.ECHNED_ZEKIN, wp(2385, 4681, 0))
    :addDialogStep("Who's asking?", "What can I do about that?", "I'll do what I must to get the water.")
  self.walkThroughBarrier = LocStep:new(self, "Walk-through the Shimmering field.", id.Loc.LEGENDSQUEST_FORCE_BARRIER, wp(2421, 4690, 0))
  self.pushBoulder = NpcStep:new(self, "Attempt to push one of the boulders to the west.", id.NPC.BOULDER_LEGENDS, wp(2393, 4679, 0))

  self.attemptToPushBoulder = self:addDefaultChallengeCaveSteps(
    self
      :createDefaultCaveStep()
      :addStep(self.isEchnedNearby, self.talkToEchned)
      :addStep(Logic.NOT(self.inBoulderCave), self.walkThroughBarrier)
      :addStep(self.inBoulderCave, self.pushBoulder)
  )

  self.fightNezikchenedAtSource = NpcStep:new(self, "Fight Nezikchened.", id.NPC.NEZIKCHENED, wp(2385, 4681, 0))
  self.pushBoulderAgain = self.pushBoulder:copy():setText(
    "Return to the southern cave and attempt to push one of the boulders. Continue the dialog with Echned Zekin."
  )
  self.defeatViyeldiSpawned =
    NpcStep:new(self, "Defeat Viyeldi. Continue clicking to attack when the dialog starts.", id.NPC.VIYELDI, wp(2379, 4712, 0))
  self.walkThroughBarrier2 = self.walkThroughBarrier:copy()
  self.walkThroughBarrier3 = self.walkThroughBarrier:copy()

  self.climbUpViyeldiRock3 = climbRocks(ViyeldiRocks.ClimbRock3)
  self.climbUpViyeldiRock2 = climbRocks(ViyeldiRocks.ClimbRock2)
  self.climbUpViyeldiRock1 = climbRocks(ViyeldiRocks.ClimbRock1)
  self.climbUpRockyLedge2 = climbRockyLedge(ViyeldiRocks.RockyLedge2)
  self.climbUpRockyLedge1 = climbRockyLedge(ViyeldiRocks.RockyLedge1)
  self.climbUpRockyLedge = climbRockyLedge(ViyeldiRocks.RockyLedge)
  self.attemptPickUpHat = ObjStep:new(
    self,
    "Attempt to pick up the hat.",
    id.Obj.VIYELDIHAT,
    wp(2379, 4712, 0),
    self.darkDagger:equipped():setHighlightInInventory()
  )
  self.pickUpHat =
    ConditionalStep
      :new(self, self.climbUpViyeldiRock3, "Equip the dark dagger. Return to the top of the cave entrance and attempt to pick up the hat.")
      :addStep(self.betweenRock2AndRock3, self.climbUpViyeldiRock2)
      :addStep(self.betweenRock1AndRock2, self.climbUpViyeldiRock1)
      :addStep(self.betweenLedge2AndRock1, self.climbUpRockyLedge2)
      :addStep(self.betweenLedge1AndLedge2, self.climbUpRockyLedge1)
      :addStep(self.betweenLedgeAndLedge1, self.climbUpRockyLedge)
      :addStep(self.atViyeldiCaveEntrance, self.attemptPickUpHat)

  self.returnToBoulderCave = ConditionalStep:new(self, self.walkThroughBarrier3, "Return to the cave through the Shimmering field.")
    :addStep(self.atViyeldiCaveEntrance, self.climbDownRockyLedge:copy())
    :addStep(self.betweenLedgeAndLedge1, self.climbDownRockyLedge1:copy())
    :addStep(self.betweenLedge1AndLedge2, self.climbDownRockyLedge2:copy())
    :addStep(self.betweenLedge2AndRock1, self.climbDownViyeldiRock1:copy())
    :addStep(self.betweenRock1AndRock2, self.climbDownViyeldiRock2:copy())
    :addStep(self.betweenRock2AndRock3, self.climbDownViyeldiRock3:copy())

  self.defeatViyeldi = self:addDefaultChallengeCaveSteps(
    self
      :createDefaultCaveStep("Defeat Viyeldi to get a charged dagger.")
      :addStep(Logic.AND(self.isNezikchenedNearby, self.inBoulderCave), self.fightNezikchenedAtSource)
      :addStep(Logic.AND(self.inBoulderCave, self.glowingDagger), self.pushBoulderAgain)
      :addStep(Logic.AND(self.inViyeldiCaves, self.glowingDagger), self.returnToBoulderCave)
      :addStep(self.isViyeldiNearby, self.defeatViyeldiSpawned)
      :addStep(self.inBoulderCave, self.walkThroughBarrier3)
      :addStep(self.inViyeldiCaves, self.pickUpHat)
  )

  self.useBowlOnSacredWater =
    LocStep:new(self, "Use the empty blessed golden bowl on the spring of sacred water.", id.Loc.LGWATERPOOL, wp(2392, 4678, 0))
      :addIcon(id.Obj.GOLDBOWLBLESS_EMPTY)
  self.pushBoulderAfterChallengeCave =
    self.pushBoulder:copy():setText("Attempt to push one of the boulders. You must stand on the east side of it.")
  NpcStep:new(self, "Boulder", id.NPC.BOULDER_LEGENDS, wp(2392, 4678, 0))

  self.saveTheSource = self:addDefaultChallengeCaveSteps(
    self
      :createDefaultCaveStep()
      :addStep(self.isSacredWaterNearby, self.useBowlOnSacredWater)
      :addStep(self.inBoulderCave, self.pushBoulderAfterChallengeCave)
  )

  self.enterJungleToPlant = self.enterKharaziJungle:copy()
  self.useWaterOnTree =
    LocStep:new(self, "Use the golden bowl on the sapling.", id.Loc.YOMMITREE_SAPLING, wp(2778, 2916, 0), self.goldBowlFullHighlight)
  self.useAxe =
    LocStep:new(self, "Use your axe on the adult yommi tree.", id.Loc.YOMMITREE_ADULT, wp(2778, 2916, 0), self.unaugmentedHatchet)
  self.useAxeAgain =
    LocStep:new(self, "Use your axe on the felled yommi tree.", id.Loc.YOMMITREE_FELLED, wp(2778, 2916, 0), self.unaugmentedHatchet)
  self.craftTree =
    LocStep:new(self, "Use your axe once more on the tree.", id.Loc.YOMMITREE_TRIMMED, wp(2778, 2916, 0), self.unaugmentedHatchet)
  self.pickUpTotem = LocStep:new(self, "Pick up the crafted totem pole.", id.Loc.YOMMITREE_TOTEM, wp(2778, 2916, 0))
  self.plantSeed = LocStep:new(
    self,
    "Right-click use the Yommi tree seeds on the fertile soil to plant them.",
    id.Loc.FERTILESOIL,
    wp(2778, 2916, 0),
    self.germinatedYommiSeeds:copy():setHighlightInInventory():setRightClick()
  ):addIcon(id.Obj.YOMMISEEDS_GERM)
  self.useReedOnPool3 = self.useReedOnPool:copy()
  self.getReedFromReeds3 = self.getReedFromReeds:copy()
  self.returnToSurface = DetailedStep:new(self, "Return to the surface. Teleporting out is the quickest option.")
    :addTele(Lodestones.Karamja)

  self.growTree = ConditionalStep:new(self, self.enterJungleToPlant, "Grow the Yommi tree.")
    :addStep(Logic.AND(self.inKharaziJungle, self.isTotemNearby), self.pickUpTotem)
    :addStep(Logic.AND(self.inKharaziJungle, self.isTrimmedNearby), self.craftTree)
    :addStep(Logic.AND(self.inKharaziJungle, self.isFelledNearby), self.useAxeAgain)
    :addStep(Logic.AND(self.inKharaziJungle, self.isAdultNearby), self.useAxe)
    :addStep(Logic.AND(self.inKharaziJungle, self.isSaplingNearby), self.useWaterOnTree)
    :addStep(Logic.AND(self.inKharaziJungle, self.goldBowlFull), self.plantSeed)
    :addStep(Logic.AND(self.inKharaziJungle, self.hollowReed), self.useReedOnPool3)
    :addStep(self.inKharaziJungle, self.getReedFromReeds3)
    :addStep(self.inCaves, self.returnToSurface)

  self.useTotemOnTotem = LocStep:new(
    self,
    "Use the Yommi totem on a Totem Pole in the Kharazi Jungle. Be prepared for several fights.",
    TotemPlacement,
    wp(2793, 2908, 0),
    self.yommiTotem
  ):addIcon(id.Obj.THTOTEMPOLE)

  self.killRanalph = NpcStep:new(self, "Kill Ranalph.", id.NPC.RANALPH_DEVERE)
  self.killIrvig = NpcStep:new(self, "Kill Irvig.", id.NPC.IRVIG_SENAY)
  self.killSan = NpcStep:new(self, "Kill San.", id.NPC.SAN_TOJALON)
  self.killNezikchened = NpcStep:new(self, "Defeat Nezikchened.", id.NPC.NEZIKCHENED)
  self.enterKharaziJungle3 = self.enterKharaziJungle:copy()
  self.placingTheTotem = ConditionalStep
    :new(
      self,
      self.useTotemOnTotem,
      "Defeat Nezikchened and the enemies that spawn. There will be times where you are attacked but cannot do anything, so maintain high hitpoints."
    )
    :addStep(Logic.AND(self.inKharaziJungle, self.isRanalphNearby), self.killRanalph)
    :addStep(Logic.AND(self.inKharaziJungle, self.isIrvigNearby), self.killIrvig)
    :addStep(Logic.AND(self.inKharaziJungle, self.isSanNearby), self.killSan)
    :addStep(Logic.AND(self.inKharaziJungle, self.isNezikchenedNearby), self.killNezikchened)
    :addStep(Logic.NOT(self.inKharaziJungle), self.enterKharaziJungle3)

  self.swingBullRoarer5 = self.swingBullRoarer:copy()
  self.returnToRadimus = NpcStep:new(self, "Return to Radimus Erkle in the Legends' Guild grounds.", RadimusOutsideNpc, wp(2725, 3368, 0))
    :addRequirements({
      self.gildedTotem,
      self.radimusNotesComplete,
    })
    :addTele(Lodestones.Ardougne)
  self.talkToGujuoForTotem = NpcStep:new(self, "Talk to Gujuo for a gilded totem.", id.NPC.GUJUO, nil, self.bullRoarer)
  self.returnWithTotem = ConditionalStep:new(self, self.swingBullRoarer5)
    :addStep(self.gildedTotem, self.returnToRadimus)
    :addStep(self.isGujuoNearby, self.talkToGujuoForTotem)

  self.useTotemOnTotemAgain = self.useTotemOnTotem:copy():setText("Use the Yommi totem on a Totem Pole in the Kharazi Jungle.")

  self.talkToRadimusInGuild =
    NpcStep:new(self, "Talk to Radimus in the Legends' Guild. You must accept the training to complete the quest.", RadimusInsideNpc)
      :setAllowMultipleHighlights(false)
      :addDialogStep("Yes, I'll train now.")
  self.talkToRadimusInGuildAgain = NpcStep:new(self, "Talk to Radimus in the Legends' Guild.", RadimusInsideNpc)
    :setAllowMultipleHighlights(false)
  self.questComplete = Step:new(self, "Quest complete!")
end

function LegendsQuest:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[1] = self.mapKharaziJungle
  steps[2] = self.leaveJungleAndGiveForesterNotes
  steps[3] = self.talkWithGujuo
  steps[4] = self.talkWithGujuo
  steps[5] = self.investigateTheCaves
  steps[6] = self.investigateTheCaves
  steps[7] = self.investigateTheCaves
  steps[8] = self.solveCaves
  steps[9] = self.solveCaves
  steps[10] = self.solveCaves
  steps[11] = self.solveCaves
  steps[12] = self.talkingToUngadulu
  steps[13] = self.getWaterFromPoolAttempt
  steps[14] = self.learnAboutThePool
  steps[15] = self.reachingDeeperIntoTheCaves
  steps[16] = self.solvingViyeldiCaves
  steps[17] = self.useHeart
  steps[18] = self.attemptToPushBoulder
  steps[19] = self.attemptToPushBoulder
  steps[20] = self.defeatViyeldi
  steps[22] = self.saveTheSource
  steps[25] = self.growTree
  steps[30] = self.placingTheTotem
  steps[31] = self.placingTheTotem
  steps[32] = self.placingTheTotem
  steps[33] = self.placingTheTotem
  steps[34] = self.placingTheTotem
  steps[35] = self.useTotemOnTotemAgain
  steps[40] = self.returnWithTotem
  steps[45] = self.returnWithTotem
  steps[50] = self.talkToRadimusInGuild
  steps[55] = self.talkToRadimusInGuild
  steps[60] = self.talkToRadimusInGuild
  steps[65] = self.talkToRadimusInGuild
  steps[70] = self.talkToRadimusInGuildAgain
  steps[75] = self.questComplete
  return steps
end

function LegendsQuest:getCombatRequirements()
  return {
    Combat:new("Nezikchened", id.NPC.NEZIKCHENED, 84),
    Combat:new("Ranalph Devere", id.NPC.RANALPH_DEVERE, 63),
    Combat:new("Irvig Senay", id.NPC.IRVIG_SENAY, 70),
    Combat:new("San Tojalon", id.NPC.SAN_TOJALON, 70),
  }
end

function LegendsQuest:getRequiredItems() return self.itemReqs end

function LegendsQuest:getRecommendedItems() return self.itemRecs end

function LegendsQuest:getSkillRequirements() return self.skillReqs end

function LegendsQuest:getSections()
  return {
    Section:new("Getting started", {
      self.talkToGuards,
      self.takePapyrusFromTable:setVisibleWhen(Logic.NOT(self.papyrus)),
      self.talkToRadimusErkle,
    }),
    Section:new("Kharazi Jungle", {
      self.getNotesBackFromRadimus:setVisibleWhen(Logic.NOT(self.radimusNotes)),
      self.enterKharaziJungle,
      self.moveToWest,
      self.sketchWestNotes,
      self.moveToMiddle,
      self.sketchMiddleNotes,
      self.moveToEast,
      self.sketchEastNotes,
      self.leaveJungleAndGiveForesterNotes,
    }, { self.radimusNotes, self.papyrus, self.charcoal }, { self.bittercapMushrooms }),
    Section:new("Viyeldi caves", {
      self.enterJungleWithRoarer,
      self.swingBullRoarer,
      self.talkToGujuo,
      self.enterMossyRock,
      self.investigateFirewall,
      self.leaveCaves,
      self.swingBullRoarer2,
      self.talkToGujuo2,
      self.enterMossyRockAgain,
      self.enterBookcase,
      self.enterGate1,
      self.enterGate2,
      self.jumpJaggedWall,
      self.searchMarkedWall,
      self.runeWallPuzzle,
      self.searchMarkedWall2,
      self.completeGemPuzzle,
    }, self.viyeldiCavesReqs, { self.combatGear, self.food }),
    Section:new("Sacred pool", {
      self.blessBowl,
      self.enterMossyRockWithBowl,
      self.useGoldBowlOnFirewall,
      self.useBindingBookOnUngadulu,
      self.fightNezikchenedInFire,
      self.talkingToUngadulu,
      self.getWaterFromPoolAttempt,
      self.learnAboutThePool,
    }, self.sacredPoolReqs, { self.combatGear, self.food }),
    Section:new("Picking the herbs", {
      self.gatherHerbs,
    }),
    Section:new("Preparation in the caves", {
      self.addArdrigal,
      self.addSnakeToArdrigalMixture:setVisibleWhen(self.ardrigalMixture),
      self.addArdrigalToSnakeMixture:setVisibleWhen(self.snakeweedMixture),
      self.enterJungleToGoToSource,
      self.enterMossyRockToSource,
      self.enterBookcaseToSource,
      self.enterGate1ToSource,
      self.enterGate2ToSource,
      self.searchMarkedWallToSource,
      self.reachingDeeperIntoTheCaves,
      self.solvingViyeldiCaves,
      self.useHeartOnRock,
      self.useHeartOnRecess,
      self.walkThroughBarrier,
      self.pushBoulder,
      self.talkToEchned,
      self.defeatViyeldi,
      self.defeatViyeldiSpawned,
      self.pushBoulderAgain,
      self.fightNezikchenedAtSource,
    }, {
      self.anyPickaxe,
      self.radimusNotes,
      self.cleanArdrigal,
      self.cleanSnakeWeed,
      self.vialWater,
      self.unpoweredOrb,
      self.goldBowlBlessed,
      self.hollowReed,
      self.yommiSeeds,
      self.rope,
      self.thingsThatPickLocks,
      self.singleCastChargeOrb,
    }, { self.combatGear, self.food }),
    Section:new(
      "Planting yommi",
      { self.growTree },
      { self.hollowReed, self.goldBowlFull, self.germinatedYommiSeeds, self.unaugmentedHatchet }
    ),
    Section:new("The final fight", {
      self.useTotemOnTotem,
      self.placingTheTotem,
      self.useTotemOnTotemAgain,
      self.returnToRadimus,
      self.talkToRadimusInGuild,
      self.talkToRadimusInGuildAgain,
    }, { self.radimusNotes, self.bullRoarer, self.yommiTotem }, { self.combatGear, self.food }),
  }
end

function LegendsQuest:getRewards()
  return {
    Reward:questPoints(4),
    Reward:new("Access to the Legends' Guild (including a shop to buy the cape of legends)"),
    Reward:new(
      "7,650 experience each in four skills of your choice amongst the following - Attack, Defence, Strength, Constitution, Prayer, Magic, Woodcutting, Crafting, Smithing, Herblore, Agility, and Thieving (You can choose the same skill multiple times if you wish)"
    ),
    Reward:new("Binding book"),
    Reward:new("Bull roarer, used to summon Gujuo to bless more golden bowls"),
    Reward:new("Ability to wield a dragon square shield"),
    Reward:new("Ability to make holy water"),
    Reward:new("Access to the Kharazi Jungle and red gecko pets"),
    Reward:new("Chronicle, Book of legends pet (if not already unlocked)"),
  }
end

---@param text string?
---@return ConditionalStep
function LegendsQuest:createDefaultCaveStep(text) return ConditionalStep:new(self, self.enterMossyRock:copy(), text) end

---@param step ConditionalStep
---@return ConditionalStep
function LegendsQuest:addDefaultChallengeCaveSteps(step)
  return step
    :addStep(self.inCaveRoom6, self.climbDownWinch:copy())
    :addStep(self.inCaveRoom5, self.useSpellOnDoor:copy())
    :addStep(self.inCaveRoom4End, self.searchMarkedWall:copy())
    :addStep(self.inCaveRoom4Start, self.jumpJaggedWall:copy())
    :addStep(self.inCaveRoom3, self.enterGate2:copy())
    :addStep(self.inCaveRoom2, self.enterGate1:copy())
    :addStep(self.inCaveRoom1, self.enterBookcase:copy())
end

return LegendsQuest
