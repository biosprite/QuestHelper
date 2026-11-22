--[[To reset:
To mimic a normal replay:
!setvar Q200 40
!setvar Q200_COA_BASEVAR1 0
!setvar Q200_COA_BASEVAR2 0
!setvar Q200_ARRAV 2
!setvar Q200_WATERING_CAN 1
!setvar Q200_SOA_MUSEUM 1

to mimic a 'fresh account' run:
!setvar Q200 40
!setvar Q200_COA_BASEVAR1 0
!setvar Q200_COA_BASEVAR2 0
!setvar Q200_ARRAV 2
!setvar Q200_WATERING_CAN 1
!setvar Q200_SOA_MUSEUM 1
!setvar Q200_COA_BOSS_SHORTCUT 0
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local ShopStep = require("src/steps/shop")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NewVarrock = require("quests/dimension-of-disaster/new-varrock")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class NotFullHealth: Requirement
local NotFullHealth = setmetatable({}, { __index = Requirement })
NotFullHealth.__index = NotFullHealth

function NotFullHealth:_check() return var.VarPlayer.LIFEPOINTS.value < var.VarPlayer.MAXLIFEPOINTS.value end

---@class DoDCurseOfArrav: QuestHelper
local DoDCurseOfArrav = QuestHelper:new("Dimension of Disaster: Curse of Arrav", "Q200_COA")

local arrav = NewVarrock.npc.arrav
local arravLoc = NewVarrock.loc.arrav
local ernie = id.NPC.Q200_ERNIE
local ernieLoc = wp(3775, 9032, 1)
local zombieCow = id.NPC.Q200_ZOMBIE_COW
local zombieCowLoc = wp(3778, 9048, 0)
local auburyLoc = NewVarrock.loc.aubury
local urist = id.NPC.Q200_CRAFTER
local uristLoc = wp(3734, 9056, 0)
local saniLoc = NewVarrock.loc.sani
local generalStore = id.NPC.Q200_GENERAL_SHOP
local generalStoreLoc = wp(3728, 9046, 0)
local thessalia = NewVarrock.npc.thessalia
local thessaliaLoc = NewVarrock.loc.thessalia
local fatherLawrence = id.NPC.Q200_FATHER_LAWRENCE
local fatherLawrenceLoc = wp(3766, 9116, 0)
local ellamaria = id.NPC.Q200_QUEEN_ELLAMARIA_DUNGEON
local ellamariaLoc = wp(3732, 9106, 0)
local xuan = id.NPC.Q200_XUAN
local xuanLoc = wp(3720, 9065, 0)
local straven = NewVarrock.npc.straven
local stravenLoc = NewVarrock.loc.straven
local katrine = NewVarrock.npc.katrine
local katrineLoc = NewVarrock.loc.katrine
local prysin = NewVarrock.npc.prysin
local prysinLoc = NewVarrock.loc.prysin
local curator = id.NPC.Q200_CURATOR
local curatorLoc = wp(3766, 9077, 0)
local sharathteerkLoc = wp(3723, 9137, 0)
local zemouregalLoc = wp(3723, 9115, 3)
local portal = id.NPC.Q200_BOSS_BLUE_PORTAL
local portalLoc = wp(3728, 9119, 3)
local bossCow = id.NPC.Q200_BOSS_ZOMBIE_COW

local ladderUp = id.Loc.FAI_VARROCK_LADDER
local ladderDown = id.Loc.FAI_VARROCK_LADDERTOP
local ladderLoc = wp(3774, 9035, 0)
local ladderTopLoc = wp(3774, 9035, 1)
local range = id.Loc.FAI_VARROCK_RANGE
local rangeLoc = wp(3749, 9041, 0)
local furnace = id.Loc.SMITHING_HUMAN_FURNACE
local furnaceLoc = wp(3701, 9052, 0)
local gardenCan = id.Loc.Q200_PALACE_LVL0_GARDEN_WATERING_CAN
local gardenCanLoc = wp(3727, 9117, 0)
local prysinSink = id.Loc.Q200_PRYSIN_SINK_NOOP
local prysinSinkLoc = wp(3751, 9115, 0)
local kitchenSink = id.Loc.Q200_PALACE_LVL0_KITCHEN_SINK
local kitchenSinkLoc = wp(3740, 9125, 0)
local altar = id.Loc.Q200_SARADOMIN_ALTAR
local altarLoc = wp(3765, 9118, 0)
local redBarrier = id.Loc.Q200_PALACE_DOOR_RED_CHILD
local redBarrierLoc = wp(3737, 9112, 0)
local deadGnome = id.Loc.Q200_PALACE_LVL0_DUNGEON_DEAD_GNOME
local deadGnomeLoc = wp(3738, 9114, 0)
local delphiniumPatch = {
  id.Loc.Q200_PALACE_LVL0_GARDEN_DELPHINIUM_WEEDS,
  id.Loc.Q200_PALACE_LVL0_GARDEN_DELPHINIUM_WEEDED,
  id.Loc.Q200_PALACE_LVL0_GARDEN_DELPHINIUM_SEEDS,
  id.Loc.Q200_PALACE_LVL0_GARDEN_DELPHINIUM_FLOWERS,
}
local delphiniumPatchLoc = wp(3727, 9122, 0)
local orangeBarrier = id.Loc.Q200_PALACE_DOOR_ORANGE
local orangeBarrierLoc = wp(3711, 9126, 0)
local studyDesk = id.Loc.Q200_PALACE_LVL0_STUDY_DESK
local studyDeskLoc = wp(3708, 9132, 0)
local purpleBarrier = id.Loc.Q200_PALACE_DOOR_PURPLE
local purpleBarrierLoc = wp(3731, 9136, 1)
local footlocker = id.Loc.Q200_PALACE_LVL1_CONTAINER_VAULT_KEY
local footlockerLoc = wp(3739, 9127, 1)
local vaultOuterDoor = { id.Loc.Q200_PALACE_LVL1_VAULT_OUTER_DOOR_LOCKED, id.Loc.Q200_PALACE_LVL1_VAULT_OUTER_DOOR_UNLOCKED }
local vaultOuterDoorLoc = wp(3732, 9104, 1)
local grappleEnter = id.Loc.Q200_PALACE_LVL1_VAULT_GRAPPLE_ENTER
local grappleEnterLoc = wp(3720, 9106, 1)
local grappleExit = id.Loc.Q200_PALACE_LVL1_VAULT_GRAPPLE_EXIT
local grappleExitLoc = wp(3712, 9106, 1)
local decoderDoor = { id.Loc.Q200_PALACE_LVL1_VAULT_DECODER_DOOR_LOCKED, id.Loc.Q200_PALACE_LVL1_VAULT_DECODER_DOOR_UNLOCKED }
local decoderDoorLoc = wp(3707, 9104, 1)
local pedestal = { id.Loc.Q200_PALACE_LVL1_VAULT_PEDESTAL_HEART, id.Loc.Q200_PALACE_LVL1_VAULT_PEDESTAL_EMPTY }
local pedestalLoc = wp(3704, 9101, 1)
local museumButton = id.Loc.Q200_MUSEUM_LOARNAB_BUTTON
local museumButtonLoc = wp(3772, 9078, 0)
local displayCase = id.Loc.Q200_MUSEUM_DISPLAY_SOA
local displayCaseLoc = wp(3774, 9084, 0)
local throneRoomDoor = id.Loc.Q200_PALACE_LVL0_THRONE_ROOM_DOOR
local throneRoomDoorLoc = wp(3722, 9125, 0)
local roofStairs = id.Loc.Q200_PALACE_LVL0_STAIRS_UP_TO_LVL3
local roofStairsLoc = wp(3740, 9139, 0)
local healingOrbLoc = wp(3724, 9137, 0)

function DoDCurseOfArrav:setupZones()
  self.ernieUpstairs = Zone:new(wp(3772, 9028, 1), wp(3775, 9035, 1))
  self.gnomeRoom = Zone:new(wp(3735, 9112, 0), wp(3741, 9116, 0))
  self.study = Zone:new(wp(3707, 9127, 0), wp(3716, 9140, 0))
  self.purpleRoom = Zone:new(wp(3731, 9131, 1), wp(3743, 9142, 1))
  self.purpleBedroom = Zone:new(wp(3736, 9124, 1), wp(3743, 9130, 1))
  self.vaultBeforeBeams = Zone:new(wp(3720, 9102, 1), wp(3732, 9110, 1))
  self.vaultAfterBeams = Zone:new(wp(3702, 9099, 1), wp(3712, 9110, 1))
  self.throneRoom = Zone:new(wp(3717, 9127, 0), wp(3743, 9147, 0))
  self.roof = Zone:new(wp(3702, 9099, 3), wp(3746, 9148, 3))
end

function DoDCurseOfArrav:setupRequirements()
  self.zemomarks = NewVarrock.zemomarks()
  self.earthRunes = ItemRequirement:new("Earth rune", id.Obj.EARTHRUNE, 10)
  self.earthStaff = ItemRequirement:new("Earth staff", { id.Obj.STAFF_OF_EARTH, id.Obj.EARTH_BATTLESTAFF, id.Obj.MYSTIC_EARTH_STAFF })
    :includeWorn()
  self.earthRunesOrStaff = Logic.OR("10 earth runes or an earth staff", self.earthRunes, self.earthStaff)
  self.earthRunesOrEquippedStaff = Logic.OR("10 earth runes or an equipped earth staff", self.earthRunes, self.earthStaff:copy():equipped())
  self.cosmicRune = ItemRequirement:new("Cosmic rune", id.Obj.COSMICRUNE)
  self.uncutDiamond = ItemRequirement:new("Uncut diamond", id.Obj.UNCUT_DIAMOND):setHighlightInInventory(true)
  self.diamond = ItemRequirement:new("Diamond", id.Obj.DIAMOND)
  self.goldOre = ItemRequirement:new("Gold ore", id.Obj.GOLD_ORE)
  self.goldBar = ItemRequirement:new("Gold bar", id.Obj.GOLD_BAR)
  self.diamondRing = ItemRequirement:new("Diamond ring", id.Obj.DIAMOND_RING):setHighlightInInventory(true)
  self.ringOfLife = ItemRequirement:new("Ring of life", id.Obj.RING_OF_LIFE):setHighlightInInventory(true)
  self.onion = ItemRequirement:new("Onion", id.Obj.ONION)

  -- every beef adds a set amount of boosted xp into the urn. so I check which urn and calculated how many beef per, instead of looping.
  -- the minimum cooking req is 35 and the beef stops burning at 34, so there is no change of burning either. Suspiciously convenient.
  self.fragileUrn = ItemRequirement:new("Cooking urn", { id.Obj.URNS_COOKING2_RUNE, id.Obj.URNS_COOKING2_STARTED })
  self.plainOrStrongUrn = ItemRequirement:new("Cooking urn", {
    id.Obj.URNS_COOKING3_RUNE,
    id.Obj.URNS_COOKING3_STARTED,
    id.Obj.URNS_COOKING4_RUNE,
    id.Obj.URNS_COOKING4_STARTED,
  })
  self.decoratedUrn = ItemRequirement:new("Cooking urn", { id.Obj.URNS_COOKING5_RUNE, id.Obj.URNS_COOKING5_STARTED })
  self.urnToFill = Logic.OR("Cooking urn", self.fragileUrn, self.plainOrStrongUrn, self.decoratedUrn)
  self.urnStarted = ItemRequirement:new("Cooking urn", {
    id.Obj.URNS_COOKING2_STARTED,
    id.Obj.URNS_COOKING3_STARTED,
    id.Obj.URNS_COOKING4_STARTED,
    id.Obj.URNS_COOKING5_STARTED,
  })
  self.rawBeef = ItemRequirement:new("Raw undead beef", id.Obj.RAW_BEEF_UNDEAD)

  self.jar = ItemRequirement:new("Canopic jar", {
    id.Obj.Q200_CANOPIC_JAR_EMPTY,
    id.Obj.Q200_CANOPIC_JAR_BERRIES,
    id.Obj.Q200_CANOPIC_JAR_OIL,
    id.Obj.Q200_CANOPIC_JAR_RING,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_OIL,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_RING,
    id.Obj.Q200_CANOPIC_JAR_OIL_RING,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_OIL_RING,
  }):setHighlightInInventory(true)
  self.jarHasRing = ItemRequirement:new("Canopic jar with the ring of life", {
    id.Obj.Q200_CANOPIC_JAR_RING,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_RING,
    id.Obj.Q200_CANOPIC_JAR_OIL_RING,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_OIL_RING,
  })
  self.jarHasOil = ItemRequirement:new("Canopic jar with the sacred oil", {
    id.Obj.Q200_CANOPIC_JAR_OIL,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_OIL,
    id.Obj.Q200_CANOPIC_JAR_OIL_RING,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_OIL_RING,
  })
  self.jarHasBerries = ItemRequirement:new("Canopic jar with the dwellberries", {
    id.Obj.Q200_CANOPIC_JAR_BERRIES,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_OIL,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_RING,
    id.Obj.Q200_CANOPIC_JAR_BERRIES_OIL_RING,
  })
  self.preparedJar = ItemRequirement:new("Prepared canopic jar", id.Obj.Q200_CANOPIC_JAR_BERRIES_OIL_RING)
  self.heartJar = ItemRequirement:new("Canopic jar (heart)", id.Obj.Q200_CANOPIC_JAR_HEART)
  self.sacredOil = ItemRequirement:new("Sacred oil", id.Obj.Q200_SACRED_OIL):setHighlightInInventory(true)
  self.dwellberries = ItemRequirement:new("Dwellberries", id.Obj.Q200_DWELLBERRIES):setHighlightInInventory(true)

  -- watering can 0 is the empty can
  self.anyWateringCan = ItemRequirement:new("Watering can", {
    id.Obj.WATERING_CAN_0,
    id.Obj.WATERING_CAN_1,
    id.Obj.WATERING_CAN_2,
    id.Obj.WATERING_CAN_3,
    id.Obj.WATERING_CAN_4,
    id.Obj.WATERING_CAN_5,
    id.Obj.WATERING_CAN_6,
    id.Obj.WATERING_CAN_7,
    id.Obj.WATERING_CAN_8,
  })
  self.wateringCan = ItemRequirement:new("Watering can (with water)", {
    id.Obj.WATERING_CAN_1,
    id.Obj.WATERING_CAN_2,
    id.Obj.WATERING_CAN_3,
    id.Obj.WATERING_CAN_4,
    id.Obj.WATERING_CAN_5,
    id.Obj.WATERING_CAN_6,
    id.Obj.WATERING_CAN_7,
    id.Obj.WATERING_CAN_8,
  })
  self.emptyWateringCan = ItemRequirement:new("Watering can (empty)", id.Obj.WATERING_CAN_0)
  --the can can only be picked up once, so I use the var to send to garden
  self.canInGarden = VarRequirement:new("Q200_WATERING_CAN", 1)

  self.outfit = NewVarrock.zombieOutfit()

  -- vials, water, mists and dyes
  self.emptyVial = ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY)
  self.waterVial = ItemRequirement:new("Vial of water", id.Obj.VIAL_WATER)
  self.redMistVial = ItemRequirement:new("Vial of red mist", id.Obj.Q200_VIAL_MIST_RED)
  self.threeVials = ItemRequirement:new("Vials", { id.Obj.VIAL_EMPTY, id.Obj.VIAL_WATER, id.Obj.Q200_VIAL_MIST_RED }, 3)
  self.orangeMistVial = ItemRequirement:new("Vial of orange mist", id.Obj.Q200_VIAL_MIST_ORANGE)
  self.purpleMistVial = ItemRequirement:new("Vial of purple mist", id.Obj.Q200_VIAL_MIST_PURPLE)
  self.yellowDye = ItemRequirement:new("Yellow dye", id.Obj.Q200_YELLOW_DYE)
  self.blueDye = ItemRequirement:new("Blue dye", id.Obj.Q200_BLUE_DYE)
  self.delphiniumSeeds = ItemRequirement:new("Delphinium seeds", id.Obj.Q200_DELPHINIUM_SEEDS)
  self.delphinium = ItemRequirement:new("Delphinium", id.Obj.Q200_DELPHINIUM_FLOWER)

  self.yellowDyeMade = VarRequirement:new("Q200_COA_DYE_YELLOW", 1)
  self.blueDyeMade = VarRequirement:new("Q200_COA_DYE_BLUE", 1)
  self.yellowCovered = Logic.OR(self.yellowDye, self.orangeMistVial)
  self.blueCovered = Logic.OR(self.blueDye, self.purpleMistVial)
  self.dyesDone = Logic.AND(self.yellowCovered, self.blueCovered)
  -- one red stays red for the red barrier, the other two get dyed
  self.enoughMist = Logic.OR(
    self.redMistVial:quantity(3),
    Logic.AND(self.redMistVial:quantity(2), Logic.OR(self.orangeMistVial, self.purpleMistVial)),
    Logic.AND(self.redMistVial, self.orangeMistVial, self.purpleMistVial)
  )
  self.mistsDone = Logic.AND(self.orangeMistVial, self.purpleMistVial)
  self.replaying = VarRequirement:new("Q200_COMPLETE", 1)
  -- dyes or coloured mists kept from an earlier run need no water, and a replay doesn't need the orange mist
  self.yellowNotNeeded = Logic.OR(self.yellowCovered, self.replaying)
  self.enoughWater = Logic.OR(
    self.waterVial:quantity(2),
    Logic.AND(self.waterVial, Logic.OR(self.yellowNotNeeded, self.blueCovered)),
    Logic.AND(self.yellowNotNeeded, self.blueCovered)
  )
  self.enoughVials = Logic.OR(
    self.threeVials,
    Logic.AND(self.threeVials:quantity(2), Logic.OR(self.yellowNotNeeded, self.blueCovered)),
    Logic.AND(self.threeVials:quantity(1), self.yellowNotNeeded, self.blueCovered)
  )

  self.oilAtMysticMight = VarRequirement:new("Q200_COA_OIL", 10, ">=")
  self.oilGiven = VarRequirement:new("Q200_COA_OIL", 16, ">=")
  self.noPrayer = VarRequirement:new("PRAYER_POINTS", 0)
  self.patchRaked = VarRequirement:new("Q200_COA_DELPHINIUM", 2, ">=")
  self.patchPlanted = VarRequirement:new("Q200_COA_DELPHINIUM", 4, ">=")
  self.patchWatered = VarRequirement:new("Q200_COA_DELPHINIUM", 6, ">=")
  self.heartAsked = VarRequirement:new("Q200_COA_HEART_ARRAV", 1)
  self.vaultAsked = VarRequirement:new("Q200_COA_VAULT_ARRAV", 1)
  self.dyeAsked = VarRequirement:new("Q200_COA_DYE_THESSALIA", 1)
  self.codeKey = ItemRequirement:new("Code key", id.Obj.Q200_HEART_CODE_KEY):setHighlightInInventory(true)
  self.codeKeyRead = VarRequirement:new("Q200_COA_CODE_KEY", 1)
  self.decoderStrips = NewVarrock.decoderStrips()
  self.vaultKey = ItemRequirement:new("Vault key", id.Obj.Q200_VAULT_KEY)
  self.crossbow = ItemRequirement:new("Mithril crossbow", id.Obj.Q200_CROSSBOW):includeWorn()
  self.grapple = ItemRequirement:new("Mithril grapple", id.Obj.Q200_GRAPPLE):includeWorn()
  self.grappleGear = Logic.AND(self.crossbow, self.grapple)
  self.grappleGearEquipped = Logic.AND(self.crossbow:copy():equipped(), self.grapple:copy():equipped())
  self.joinedPhoenix = VarRequirement:new("Q200_SOA_PHOENIX", 45)
  self.joinedBlackArm = VarRequirement:new("Q200_SOA_BLACKARM", 55)
  self.curatorKey = ItemRequirement:new("Curator's key", id.Obj.Q200_CURATOR_KEY)
  self.orlandoWalking = VarRequirement:new("Q200_COA_ORLANDO", 2)
  self.orlandoTalking = VarRequirement:new("Q200_COA_ORLANDO", 4)
  self.orlandoDistracted = Logic.OR(self.orlandoWalking, self.orlandoTalking)
  self.shield = ItemRequirement:new("Shield of Arrav", id.Obj.Q200_SHIELDOFARRAV)
  self.shieldInCase = VarRequirement:new("Q200_SOA_MUSEUM", 1)
  self.darklight = ItemRequirement:new("Darklight", id.Obj.Q200_DARKLIGHT):includeWorn()
  self.portalsUp = NPCRequirement:new("Protection portal", portal)
  self.bossCowsAround = NPCRequirement:new("Zombie cow", bossCow)
  self.notFullHealth = NotFullHealth:new("Not at full health")
  self.bossShortcut = VarRequirement:new("Q200_COA_BOSS_SHORTCUT", 1)

  self.inNewVarrock = NewVarrock.inNewVarrock()
  self.inErnieUpstairs = ZoneRequirement:new(self.ernieUpstairs)
  self.inGnomeRoom = ZoneRequirement:new(self.gnomeRoom)
  self.inStudy = ZoneRequirement:new(self.study)
  self.inPurpleArea = ZoneRequirement:new({ self.purpleRoom, self.purpleBedroom })
  self.inVaultBeforeBeams = ZoneRequirement:new(self.vaultBeforeBeams)
  self.inVaultAfterBeams = ZoneRequirement:new(self.vaultAfterBeams)
  self.inThroneRoom = ZoneRequirement:new(self.throneRoom)
  self.onRoof = ZoneRequirement:new(self.roof)
  self.inThroneRoomOrRoof = Logic.OR(self.inThroneRoom, self.onRoof)

  self.auburyShopOpen = NewVarrock.shopOpenAt("Aubury's rune shop", auburyLoc)
  self.uristShopOpen = NewVarrock.shopOpenAt("Urist Loric's gem shop", uristLoc)
  self.saniShopOpen = NewVarrock.shopOpenAt("Sani's ore shop", saniLoc)
  self.generalStoreOpen = NewVarrock.shopOpenAt("the general store", generalStoreLoc)
  self.xuanShopOpen = NewVarrock.shopOpenAt("Xuan's shop", xuanLoc)

  self.confirmOpen = NewVarrock.confirmOpen()

  self.enoughBeef = Logic.OR(
    Logic.AND(self.fragileUrn, self.rawBeef:quantity(4)),
    Logic.AND(self.plainOrStrongUrn, self.rawBeef:quantity(7)),
    Logic.AND(self.decoratedUrn, self.rawBeef:quantity(11))
  )

  self.itemReqs = { --copies so they don't set obtainable on task view
    self.zemomarks:quantity(594),
    Logic.OR("10 earth runes or an earth staff", self.earthRunes:copy():setObtainableDuringQuest(), self.earthStaff),
    self.cosmicRune:copy():setObtainableDuringQuest(),
    self.goldOre:copy():setObtainableDuringQuest(),
    self.uncutDiamond:copy():setObtainableDuringQuest(),
    self.onion:copy():setObtainableDuringQuest(),
    self.anyWateringCan:copy():setObtainableDuringQuest(),
    self.emptyVial:quantity(2):setObtainableDuringQuest():setNote("Fewer if you still have vials of red mist from Defender of Varrock"),
    self.decoderStrips:copy():setObtainableDuringQuest():setNote("From Defender of Varrock"),
    self.crossbow:copy():setObtainableDuringQuest():setNote("From Shield of Arrav"),
    self.grapple:copy():setObtainableDuringQuest():setNote("From Shield of Arrav"),
    self.darklight:copy():setObtainableDuringQuest():setNote("From Demon Slayer"),
  }
  for _, piece in ipairs(self.outfit.itemReqs()) do
    table.insert(self.itemReqs, piece)
  end
  self.skillReqs = {
    SkillRequirement:new(SkillType.CRAFTING, 43, false):setNote("To cut the diamond and make the diamond ring"):ironman(),
    SkillRequirement:new(SkillType.SMITHING, 40, false):setNote("To smelt the gold bar"):ironman(),
    SkillRequirement:new(SkillType.MAGIC, 57, false):setNote("To cast Lvl-4 Enchant for the ring of life"):ironman(),
  }
end

function DoDCurseOfArrav:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Arrav in the palace courtyard.", arrav, arravLoc):addDialogStep("Accept quest")
  self.takeGardenCan = LocStep:new(self, "Pick up the watering can in the courtyard.", gardenCan, gardenCanLoc)
  self.climbErnieLadder = LocStep:new(self, "Climb up the ladder in the pottery building.", ladderUp, ladderLoc):addCoords(ladderLoc)
  self.climbDownErnieLadder = LocStep:new(self, "Climb down the ladder.", ladderDown, ladderTopLoc):addCoords(ladderTopLoc)
  self.askErnieForJar = NpcStep:new(self, "Talk to Ernie.", ernie, ernieLoc):addDialogStep("Arrav said you might have a canopic jar.")
  self.replaceUrn = NpcStep:new(self, "Talk to Ernie for a new cooking urn.", ernie, ernieLoc, self.zemomarks:quantity(1000))
    :addDialogStep("I've lost the cooking urn.", "Yes")
  self.killCowsFragile = NpcStep:new(self, "Kill zombie cows for 4 raw undead beef.", zombieCow, zombieCowLoc)
  self.killCowsPlainOrStrong = NpcStep:new(self, "Kill zombie cows for 7 raw undead beef.", zombieCow, zombieCowLoc)
  self.killCowsDecorated = NpcStep:new(self, "Kill zombie cows for 11 raw undead beef.", zombieCow, zombieCowLoc)
  self.cookBeef = LocStep:new(self, "Cook all the raw undead beef on the range west.", range, rangeLoc, self.rawBeef, self.urnToFill)
    :makes(id.Obj.COOKED_MEAT_UNDEAD)
  self.reportBackToErnie = NpcStep:new(self, "Talk to Ernie again after filling the urn.", ernie, ernieLoc)
    :addDialogStep("Now will you give me the canopic jar?")
  self.replaceJar = NpcStep:new(self, "Talk to Ernie for another canopic jar.", ernie, ernieLoc)
    :addDialogStep("Thanks for the canopic jar.")

  self.tradeAubury = NewVarrock.tradeAubury(self):addRequirements(self.zemomarks:quantity(232))
  self.buyEarthRunes = ShopStep:new(self, "Take 10 earth runes from the free stock.", id.Obj.EARTHRUNE, auburyLoc)
  self.buyCosmicRune = ShopStep:new(self, "Buy a cosmic rune.", id.Obj.COSMICRUNE, auburyLoc)
  self.tradeUrist = NpcStep:new(self, "Trade with Urist Loric in his gem shop.", urist, uristLoc, self.zemomarks:quantity(200))
  self.buyUncutDiamond = ShopStep:new(self, "Buy an uncut diamond.", id.Obj.UNCUT_DIAMOND, uristLoc)
  self.cutDiamond = DetailedStep:new(self, "Cut the diamond.", nil, self.uncutDiamond):makes(id.Obj.DIAMOND)
  self.tradeSani = NewVarrock.tradeSani(self):addRequirements(self.zemomarks:quantity(150))
  self.buyGoldOre = ShopStep:new(self, "Buy a gold ore.", id.Obj.GOLD_ORE, saniLoc)
  self.useFurnaceForBar = LocStep:new(self, "Use the furnace to smelt the gold ore.", furnace, furnaceLoc, self.goldOre)
    :makes(id.Obj.GOLD_BAR)
  self.useFurnaceForRing = LocStep:new(self, "Use the furnace to make a diamond ring.", furnace, furnaceLoc, self.goldBar, self.diamond)
    :makes(id.Obj.DIAMOND_RING)
  self.equipEarthStaff = DetailedStep:new(self, "Equip the earth staff.", nil, self.earthStaff:copy():equipped())
  self.enchantRing = DetailedStep:new(
    self,
    "Cast Lvl-4 Enchant on the diamond ring.",
    nil,
    self.cosmicRune,
    self.earthRunesOrEquippedStaff,
    self.diamondRing
  )
  self.useRingOnJar = DetailedStep:new(self, "Use the ring of life on the canopic jar.", nil, self.ringOfLife, self.jar)
  self.useOilOnJar = DetailedStep:new(self, "Use the sacred oil on the canopic jar.", nil, self.sacredOil, self.jar)
  self.useBerriesOnJar = DetailedStep:new(self, "Use the dwellberries on the canopic jar.", nil, self.dwellberries, self.jar)

  self.tradeGeneralStore = NpcStep:new(
    self,
    "Trade with the general store, south of New Varrock Square.",
    generalStore,
    generalStoreLoc,
    self.zemomarks:quantity(8)
  )
  self.buyWateringCan = ShopStep:new(self, "Buy a watering can.", id.Obj.WATERING_CAN_0, generalStoreLoc)
  self.fillWateringCan = LocStep:new(
    self,
    "Fill the watering can at the sink in Sir Prysin's house, north-west of the church.",
    prysinSink,
    prysinSinkLoc,
    self.emptyWateringCan
  ):makes(id.Obj.WATERING_CAN_8)

  self.prayAtAltar = LocStep:new(self, "Pray at the altar in the church.", altar, altarLoc)
  self.prayFourAndTalk = NpcStep:new(
    self,
    "Turn on the following prayers:<br>Ultimate Strength<br>Rapid Restore<br>Eagle Eye<br>Protect from Summoning<br>Then talk to Father Lawrence.",
    fatherLawrence,
    fatherLawrenceLoc
  )
  self.prayMysticMightAndTalk =
    NpcStep:new(self, "Turn on Mystic Might, then talk to Father Lawrence again.", fatherLawrence, fatherLawrenceLoc)
  self.replaceOil = NpcStep:new(self, "Talk to Father Lawrence for another vial of sacred oil.", fatherLawrence, fatherLawrenceLoc)

  self.takeVials = NewVarrock.kitchenVialsStep(self, "Pick up some more vials.")
  self.takeMistVials = NewVarrock.kitchenVialsStep(self, "Take 2 empty vials from the table in the palace kitchen.")
  self.useVialsOnSink = LocStep:new(
    self,
    "Use an empty vial on the kitchen sink. Fill at least 2 with water, and keep 1 empty if you have no vial of red mist.",
    kitchenSink,
    kitchenSinkLoc,
    self.emptyVial
  ):makes(id.Obj.VIAL_WATER)
  self.palace = NewVarrock.palaceStairs(self, self.outfit)

  self.enterGnomeRoom =
    LocStep:new(self, "Go through the red barrier south of the palace kitchen.", redBarrier, redBarrierLoc, self.redMistVial)
  self.leaveGnomeRoom = LocStep:new(self, "Go back out through the red barrier.", redBarrier, redBarrierLoc, self.redMistVial)
  self.searchGnome = LocStep:new(self, "Search the dead gnome for dwellberries.", deadGnome, deadGnomeLoc)

  self.showArravJar = NpcStep:new(self, "Talk to Arrav in the courtyard.", arrav, arravLoc, self.preparedJar)
    :addDialogStepWithExclusion("Where is your heart?", self.heartAsked)
    :addDialogStepWithExclusion("How do I get into the vault?", self.vaultAsked)

  self.buyOnionFromXuan =
    NpcStep:new(self, "Trade with Xuan at his vegetable stall in the square.", xuan, xuanLoc, self.zemomarks:quantity(12))
  self.buyOnion = ShopStep:new(self, "Buy an onion.", id.Obj.ONION, xuanLoc)
  self.talkToEllamaria = NpcStep:new(self, "Talk to Queen Ellamaria in the palace for delphinium seeds.", ellamaria, ellamariaLoc)
  self.rakePatch = LocStep:new(self, "Rake the delphinium patch in the garden, just east of Arrav.", delphiniumPatch, delphiniumPatchLoc)
  self.plantSeeds = LocStep:new(self, "Plant the delphinium seeds in the patch.", delphiniumPatch, delphiniumPatchLoc, self.delphiniumSeeds)
  self.waterPatch = LocStep:new(self, "Water the delphinium patch.", delphiniumPatch, delphiniumPatchLoc, self.wateringCan)
  self.pickDelphinium = LocStep:new(self, "Pick a delphinium from the patch.", delphiniumPatch, delphiniumPatchLoc)
  self.yellowDyeFromThessalia =
    NpcStep:new(self, "Talk to Thessalia in her clothes shop to make yellow dye.", thessalia, thessaliaLoc, self.onion, self.waterVial)
      :addDialogStepWithExclusion("Arrav said you can make some dye.", self.dyeAsked)
      :addDialogStep("I have the ingredients to make yellow dye.")
  self.blueDyeFromThessalia =
    NpcStep:new(self, "Talk to Thessalia in her clothes shop to make blue dye.", thessalia, thessaliaLoc, self.delphinium, self.waterVial)
      :addDialogStepWithExclusion("Arrav said you can make some dye.", self.dyeAsked)
      :addDialogStep("I have the ingredients to make blue dye.")
  self.replaceYellowDye = NpcStep:new(self, "Talk to Thessalia for more yellow dye.", thessalia, thessaliaLoc)
    :addDialogStep("Thanks for the yellow dye.")
  self.replaceBlueDye = NpcStep:new(self, "Talk to Thessalia for more blue dye.", thessalia, thessaliaLoc)
    :addDialogStep("Thanks for the blue dye.")
  self.makeOrangeMist = DetailedStep:new(
    self,
    "Use the yellow dye on a vial of red mist.",
    nil,
    self.yellowDye:copy():setHighlightInInventory(true),
    self.redMistVial:copy():setHighlightInInventory(true)
  )
  self.makePurpleMist = DetailedStep:new(
    self,
    "Use the blue dye on a vial of red mist.",
    nil,
    self.blueDye:copy():setHighlightInInventory(true),
    self.redMistVial:copy():setHighlightInInventory(true)
  )

  self.enterStudy =
    LocStep:new(self, "Go through the orange barrier north of the library.", orangeBarrier, orangeBarrierLoc, self.orangeMistVial)
  self.leaveStudy = LocStep:new(self, "Go back out through the orange barrier.", orangeBarrier, orangeBarrierLoc, self.orangeMistVial)
  self.searchDesk = LocStep:new(self, "Search the desk in the study for the code key.", studyDesk, studyDeskLoc)
  self.readCodeKey = DetailedStep:new(self, "Read the code key.", nil, self.codeKey)
  self.searchStripsCrate = NewVarrock.stripsCrateStep(self)
  self.enterPurpleArea = LocStep:new(
    self,
    "Go through the purple barrier into the north-east room upstairs.",
    purpleBarrier,
    purpleBarrierLoc,
    self.purpleMistVial
  )
  self.leavePurpleArea = LocStep:new(self, "Go back out through the purple barrier.", purpleBarrier, purpleBarrierLoc, self.purpleMistVial)
  self.searchFootlocker = LocStep:new(
    self,
    "Search the footlocker in the bedroom, south of the purple barrier room, for the vault key.",
    footlocker,
    footlockerLoc
  )
  self.openVaultDoor =
    LocStep:new(self, "Open the vault door in the south of the upper floor.", vaultOuterDoor, vaultOuterDoorLoc, self.vaultKey)

  self.talkToStraven = NpcStep:new(self, "Talk to Straven by the south wall for a new mithril crossbow and grapple.", straven, stravenLoc)
  self.talkToKatrine =
    NpcStep:new(self, "Talk to Katrine, west of the south gate, for a new mithril crossbow and grapple.", katrine, katrineLoc)
  self.talkToGangLeader =
    DetailedStep:new(self, "Talk to the leader of the gang you joined in Shield of Arrav for a new mithril crossbow and grapple.")
  self.equipGrappleGear = DetailedStep:new(
    self,
    "Equip the mithril crossbow and mithril grapple.",
    nil,
    self.crossbow:copy():equipped(),
    self.grapple:copy():equipped()
  )
  self.enterVault = LocStep:new(self, "Go through the vault door.", vaultOuterDoor, vaultOuterDoorLoc)
  self.grappleIn = LocStep:new(
    self,
    "Grapple across the light beams at the west end of the vault.",
    grappleEnter,
    grappleEnterLoc,
    self.crossbow:copy():equipped(),
    self.grapple:copy():equipped()
  )
  self.grappleOut = LocStep:new(
    self,
    "Grapple back across the light beams.",
    grappleExit,
    grappleExitLoc,
    self.crossbow:copy():equipped(),
    self.grapple:copy():equipped()
  )

  self.enterCode = NewVarrock.decoderCodeStep(self, "MAH3_STRIP", "the decoder door", decoderDoor, decoderDoorLoc, self.decoderStrips)
  self.enterFoundCode = LocStep:new(
    self,
    "Open the decoder door and enter the code from the chat, using the decoder strips.",
    decoderDoor,
    decoderDoorLoc,
    self.decoderStrips
  )
  self.takeHeart = LocStep:new(
    self,
    "Click the decoder door again to step through, then take the heart from the pedestal.",
    pedestal,
    pedestalLoc,
    self.preparedJar
  )
  self.dropCheesyPun = NpcStep:new(self, "Bring the heart to Arrav in the courtyard.", arrav, arravLoc, self.heartJar)

  self.pressMuseumButton = LocStep:new(self, "Press the button in the Varrock Museum to distract Orlando.", museumButton, museumButtonLoc)
  self.symbolSteps = {}
  for i = 1, 8 do
    local button = id.Component["TRH_DIALOG_SELECT__POSITIVE_BUTTON_ON_LAYER_" .. i]
    local disabled = id.Component["TRH_DIALOG_SELECT__POSITIVE_BUTTON_DISABLED_LAYER_" .. i]
    self.symbolSteps[#self.symbolSteps + 1] = {
      req = Logic.AND(
        WidgetRequirement:new("static", button, true, false),
        Logic.NOT(WidgetRequirement:new("static", disabled, true, false))
      ),
      step = WidgetStep:new(self, "Pick a symbol. Any one you can use works.", button, "static"),
    }
  end
  self.pickpocketCurator = NpcStep:new(self, "Pickpocket the curator while Orlando is distracted.", curator, curatorLoc)
  self.takeShield = LocStep:new(
    self,
    "Take the Shield of Arrav from the display case while Orlando is distracted.",
    displayCase,
    displayCaseLoc,
    self.curatorKey
  )
  self.retakeShield = LocStep:new(self, "Take the Shield of Arrav from the display case again.", displayCase, displayCaseLoc)
  self.talkToPrysin = NpcStep:new(self, "Talk to Sir Prysin in his house, north-west of the church, for Darklight.", prysin, prysinLoc)
  self.giveArravShield = NpcStep:new(self, "Bring Arrav the Shield of Arrav and Darklight.", arrav, arravLoc, self.shield, self.darklight)
  self.giveArravDarklight = NpcStep:new(self, "Give Arrav Darklight.", arrav, arravLoc, self.darklight)

  self.openThroneRoom = LocStep:new(
    self,
    "Go through the throne room door behind Arrav. The portal to New Varrock closes after the fight, so finish anything else first.",
    throneRoomDoor,
    throneRoomDoorLoc
  )
  self.confirmThroneRoom = NewVarrock.confirmStep(self, "Click OK to enter the throne room.")
  self.confirmSkip = NewVarrock.confirmStep(self, "Click Yes to skip the fight with Zemouregal.")
  self.enterThroneRoom = LocStep:new(self, "Go back into the throne room, just north of the courtyard.", throneRoomDoor, throneRoomDoorLoc)
  self.talkToSharathteerk = NpcStep:new(self, "Talk to Sharathteerk.", id.NPC.Q200_SHARATHTEERK, sharathteerkLoc)
  self.fightSharathteerk = NpcStep:new(self, "Defeat Sharathteerk.", id.NPC.Q200_SHARATHTEERK_ATTACK, sharathteerkLoc)
  self.decideSharathteerk = NpcStep
    :new(self, "Talk to Sharathteerk and choose his fate.", id.NPC.Q200_SHARATHTEERK_DEFEATED, sharathteerkLoc)
    :addDialogStep("Spare Sharathteerk.", "Kill Sharathteerk.")
  self.takeHealingOrb = ObjStep:new(self, "Pick up the healing orb to restore your health.", id.Obj.Q200_HEALING_ORB, healingOrbLoc)
  self.climbToRoof =
    LocStep:new(self, "Climb the stairs in the north-east corner of the throne room up to the roof.", roofStairs, roofStairsLoc)
  self.approachZemouregal = LocStep:new(self, "Walk up to Zemouregal.", id.Loc.Q200_ZEMOUREGAL_BOSS, zemouregalLoc)
  self.destroyPortals = NpcStep:new(self, "Destroy the protection portals. Zemouregal can't be hurt while any are up.", portal, portalLoc)
    :setAllowMultipleHighlights(true)
  self.destroyPortalsWithCows = NpcStep:new(
    self,
    "Destroy the protection portals. Zemouregal can't be hurt while any are up. The zombie cows' explosions destroy portals faster.",
    portal,
    portalLoc
  ):setAllowMultipleHighlights(true)
  self.fightZemouregal = NpcStep:new(self, "Defeat Zemouregal.", id.NPC.Q200_ZEMOUREGAL_BOSS, zemouregalLoc)
  self.watchEnding = DetailedStep:new(self, "Watch the final cutscene."):addDialogStep("I guess this is goodbye.")

  self.enterNewVarrock = NewVarrock.enterStep(self)

  self.leaveVault = ConditionalStep:new(self, self.grappleOut, "Grapple back across the light beams.")
    :addStep(Logic.NOT(self.grappleGearEquipped), self.equipGrappleGear)

  ---these are functions instead of :gated, because they need more branches and nesting a bunch of :gated became too complex
  local function toGroundFloor(step, text)
    return ConditionalStep:new(self, self.palace.toDownstairs(step), text)
      :addStep(self.inVaultAfterBeams, self.leaveVault)
      :addStep(self.inPurpleArea, self.leavePurpleArea)
      :addStep(self.inErnieUpstairs, self.climbDownErnieLadder)
      :addStep(self.inStudy, self.leaveStudy)
      :addStep(self.inGnomeRoom, self.leaveGnomeRoom)
  end
  local function toHallway(step, text)
    return ConditionalStep:new(self, self.palace.toUpstairs(step), text)
      :addStep(self.inVaultAfterBeams, self.leaveVault)
      :addStep(self.inPurpleArea, self.leavePurpleArea)
      :addStep(self.inErnieUpstairs, self.climbDownErnieLadder)
      :addStep(self.inStudy, self.leaveStudy)
      :addStep(self.inGnomeRoom, self.leaveGnomeRoom)
  end
  local toErnie = ConditionalStep:gated(self, Logic.NOT(self.inErnieUpstairs), toGroundFloor(self.climbErnieLadder))

  self.getUrn = ConditionalStep:new(self, toErnie(self.askErnieForJar), "Talk to Ernie upstairs in his house.")
    :addStep(Logic.AND(self.canInGarden, Logic.NOT(self.anyWateringCan)), self.takeGardenCan) --the player should be right next to it at this point
  self.killCows = ConditionalStep:new(self, self.killCowsFragile)
    :addStep(self.plainOrStrongUrn, self.killCowsPlainOrStrong)
    :addStep(self.decoratedUrn, self.killCowsDecorated)
  self.fillUrn = ConditionalStep:new(self, toGroundFloor(self.killCows), "Fill the cooking urn.")
    :addStep(Logic.NOT(self.urnToFill), toErnie(self.replaceUrn))
    :addStep(
      Logic.AND(self.rawBeef, Logic.OR(self.enoughBeef, self.urnStarted, Logic.NOT(FreeInventorySlotRequirement:new(1)))),
      self.cookBeef
    )
  self.getJar = toErnie(self.reportBackToErnie, "Report your success back to Ernie.")
  self.reclaimJar = toErnie(self.replaceJar, "Get another canopic jar from Ernie.")

  self.buyRunes = ConditionalStep:new(self, self.tradeAubury, "Get 10 earth runes and a cosmic rune from Aubury.")
    :addStep(Logic.AND(self.auburyShopOpen, Logic.NOT(self.earthRunesOrStaff)), self.buyEarthRunes)
    :addStep(Logic.AND(self.auburyShopOpen, Logic.NOT(self.cosmicRune)), self.buyCosmicRune)
  self.buyDiamond = ConditionalStep:new(self, self.tradeUrist, "Buy an uncut diamond from Urist Loric.")
    :addStep(self.uristShopOpen, self.buyUncutDiamond)
  self.buyOre = ConditionalStep:new(self, self.tradeSani, "Buy a gold ore from Sani."):addStep(self.saniShopOpen, self.buyGoldOre)
  self.enchant = ConditionalStep:new(self, self.enchantRing, "Enchant the diamond ring into a ring of life.")
    :addStep(Logic.NOT(Logic.AND(self.cosmicRune, self.earthRunesOrStaff)), self.buyRunes)
    :addStep(Logic.NOT(self.earthRunesOrEquippedStaff), self.equipEarthStaff)
  self.makeRingOfLife = toGroundFloor(
    ConditionalStep:new(self, self.useFurnaceForRing)
      :addStep(self.diamondRing, self.enchant)
      :addStep(Logic.NOT(Logic.AND(self.cosmicRune, self.earthRunesOrStaff)), self.buyRunes)
      :addStep(Logic.NOT(Logic.OR(self.diamond, self.uncutDiamond)), self.buyDiamond)
      :addStep(self.uncutDiamond, self.cutDiamond)
      :addStep(Logic.NOT(Logic.OR(self.goldBar, self.goldOre)), self.buyOre)
      :addStep(Logic.NOT(self.goldBar), self.useFurnaceForBar),
    "Make a ring of life."
  )

  self.getWateringCan = ConditionalStep:new(self, self.tradeGeneralStore, "Get a watering can with water in it.")
    :addStep(self.emptyWateringCan, self.fillWateringCan)
    :addStep(self.generalStoreOpen, self.buyWateringCan)
  self.getZombieOutfit = ConditionalStep:new(self, self.palace.buyOutfit, "Buy the zombie outfit from Thessalia.")
  self.getSacredOil = ConditionalStep:new(self, self.prayFourAndTalk, "Get the sacred oil from Father Lawrence.")
    :addStep(self.oilGiven, self.replaceOil)
    :addStep(self.noPrayer, self.prayAtAltar)
    :addStep(self.oilAtMysticMight, self.prayMysticMightAndTalk)

  self.getVials = toGroundFloor(self.takeVials, "Take empty vials from the palace kitchen.")
  self.getMistVials = ConditionalStep:new(self, self.takeMistVials, "Take empty vials from the palace kitchen.")
  self.getWater = ConditionalStep:new(self, self.useVialsOnSink, "Fill vials with water at the kitchen sink.")
    :addStep(Logic.NOT(self.emptyVial), self.takeVials)
  self.getRedMist = toHallway(NewVarrock.redMistStep(self), "Kill an armoured zombie upstairs and collect its red mist.")
  self.getDwellberries = ConditionalStep:new(self, toGroundFloor(self.enterGnomeRoom), "Get the dwellberries from the dead gnome.")
    :addStep(self.inGnomeRoom, self.searchGnome)
  self.prepareBerries = ConditionalStep
    :new(self, self.getDwellberries, "Get the dwellberries.")
    :addStep(Logic.NOT(self.enoughVials), self.getVials) --did the vial check here, since the player is close to the kitchen anyway and might need to pick up vials for red mist.
    :addStep(Logic.NOT(self.enoughWater), self.getWater)
    :addStep(Logic.AND(Logic.NOT(self.redMistVial), Logic.NOT(self.emptyVial)), self.getVials) --this is basically in case the player fills all 3 vials with water immediately and doesn't have a red mist vial now.
    :addStep(Logic.NOT(self.redMistVial), self.getRedMist)

  self.prepareJar = ConditionalStep
    :new(self, self.prepareBerries, "Prepare the canopic jar.")
    :addStep(Logic.NOT(self.jar), self.reclaimJar) --if destroyed at any point, Ernie just gives it back as whatever it was before. Thankfully.
    :addStep(Logic.AND(self.dwellberries, Logic.NOT(self.jarHasBerries)), self.useBerriesOnJar)
    :addStep(Logic.AND(self.inGnomeRoom, Logic.NOT(self.jarHasBerries)), self.getDwellberries)
    :addStep(Logic.AND(self.ringOfLife, Logic.NOT(self.jarHasRing)), self.useRingOnJar)
    :addStep(Logic.AND(self.sacredOil, Logic.NOT(self.jarHasOil)), self.useOilOnJar)
    :addStep(Logic.NOT(self.jarHasRing), self.makeRingOfLife)
    :addStep(Logic.AND(Logic.NOT(self.jarHasOil), Logic.NOT(self.outfit.has)), self.getZombieOutfit)
    :addStep(Logic.AND(Logic.NOT(self.jarHasOil), Logic.NOT(self.wateringCan), Logic.NOT(self.blueCovered)), self.getWateringCan) --this spot made the most sense for shopping, since you can fill it on the way
    :addStep(Logic.NOT(self.jarHasOil), self.getSacredOil)

  self.goShowArravJar = ConditionalStep:new(self, toGroundFloor(self.showArravJar), "Show Arrav the prepared canopic jar.")
    :addStep(Logic.NOT(self.preparedJar), self.reclaimJar)
  self.askArrav = ConditionalStep:new(self, self.showArravJar, "Ask Arrav where his heart is and how to get into the vault.")

  self.getOnion = ConditionalStep:new(self, self.buyOnionFromXuan, "Buy an onion from Xuan."):addStep(self.xuanShopOpen, self.buyOnion)
  self.growDelphinium = ConditionalStep:new(self, self.rakePatch, "Grow a delphinium in the garden.")
    :addStep(self.patchWatered, self.pickDelphinium)
    :addStep(Logic.AND(self.patchPlanted, Logic.NOT(self.wateringCan)), self.getWateringCan)
    :addStep(self.patchPlanted, self.waterPatch)
    :addStep(Logic.NOT(self.delphiniumSeeds), self.talkToEllamaria)
    :addStep(self.patchRaked, self.plantSeeds)
  self.getDyes = ConditionalStep:new(self, self.getWater, "Get yellow and blue dye from Thessalia.")
    :addStep(Logic.AND(Logic.NOT(self.yellowDyeMade), Logic.NOT(self.blueDyeMade), Logic.NOT(self.waterVial:quantity(2))), self.getWater)
    :addStep(Logic.AND(Logic.OR(Logic.NOT(self.yellowDyeMade), Logic.NOT(self.blueDyeMade)), Logic.NOT(self.waterVial)), self.getWater)
    :addStep(Logic.AND(Logic.NOT(self.blueCovered), Logic.NOT(self.blueDyeMade), Logic.NOT(self.delphinium)), self.growDelphinium)
    :addStep(Logic.AND(Logic.NOT(self.yellowCovered), Logic.NOT(self.yellowDyeMade), Logic.NOT(self.onion)), self.getOnion)
    :addStep(Logic.AND(self.yellowDyeMade, Logic.NOT(self.yellowCovered)), self.replaceYellowDye)
    :addStep(Logic.AND(self.blueDyeMade, Logic.NOT(self.blueCovered)), self.replaceBlueDye)
    :addStep(Logic.AND(Logic.NOT(self.yellowCovered), self.onion, self.waterVial), self.yellowDyeFromThessalia)
    :addStep(Logic.AND(Logic.NOT(self.blueCovered), self.delphinium, self.waterVial), self.blueDyeFromThessalia)
  self.makeMists = ConditionalStep:new(self, self.makePurpleMist, "Make the orange and purple mists.")
    :addStep(Logic.NOT(self.dyesDone), self.getDyes)
    :addStep(Logic.AND(Logic.NOT(self.enoughMist), Logic.NOT(self.emptyVial)), self.getMistVials)
    :addStep(Logic.NOT(self.enoughMist), self.getRedMist)
    :addStep(Logic.NOT(self.orangeMistVial), self.makeOrangeMist)

  self.getCodeKey = ConditionalStep:new(self, toGroundFloor(self.enterStudy), "Get the code key from the study.")
    :addStep(self.inStudy, self.searchDesk)
  self.getDecoderStrips = toHallway(self.searchStripsCrate, "Get the decoder strips.")
  self.getVaultKey = ConditionalStep:new(self, toHallway(self.enterPurpleArea), "Get the key to the vault.")
    :addStep(self.inPurpleArea, self.searchFootlocker)
  self.goOpenVault = toHallway(self.openVaultDoor, "Open the vault door.")
  self.makePurple = ConditionalStep:new(self, self.makePurpleMist, "Make the purple mist.")
    :addStep(Logic.NOT(self.blueCovered), self.getDyes)
    :addStep(Logic.AND(Logic.NOT(self.redMistVial), Logic.NOT(self.emptyVial)), self.getMistVials)
    :addStep(Logic.NOT(self.redMistVial), self.getRedMist)
  self.replayVault = ConditionalStep:new(self, self.makePurple, "Get into Zemouregal's vault.")
    :addStep(Logic.NOT(self.preparedJar), self.reclaimJar)
    :addStep(Logic.OR(Logic.NOT(self.heartAsked), Logic.NOT(self.vaultAsked)), self.askArrav)
    :addStep(self.vaultKey, self.goOpenVault)
    :addStep(Logic.AND(self.decoderStrips, self.purpleMistVial), self.getVaultKey)
    :addStep(self.purpleMistVial, self.getDecoderStrips)
  self.findVault = ConditionalStep:new(self, self.makeMists, "Get into Zemouregal's vault.")
    :addStep(self.replaying, self.replayVault)
    :addStep(Logic.NOT(self.preparedJar), self.reclaimJar)
    :addStep(Logic.OR(Logic.NOT(self.heartAsked), Logic.NOT(self.vaultAsked)), self.askArrav)
    :addStep(self.vaultKey, self.goOpenVault)
    :addStep(Logic.AND(self.codeKeyRead, self.decoderStrips, self.purpleMistVial), self.getVaultKey)
    :addStep(Logic.AND(self.codeKeyRead, Logic.NOT(self.decoderStrips)), self.getDecoderStrips)
    :addStep(Logic.AND(self.codeKey, Logic.NOT(self.codeKeyRead)), self.readCodeKey)
    :addStep(Logic.AND(self.mistsDone, Logic.NOT(self.codeKeyRead)), self.getCodeKey)

  self.getGrappleGear = toGroundFloor(
    ConditionalStep:new(self, self.talkToGangLeader)
      :addStep(self.joinedPhoenix, self.talkToStraven)
      :addStep(self.joinedBlackArm, self.talkToKatrine),
    "Get a new mithril crossbow and grapple."
  )
  self.openDecoderDoor = PuzzleWrapperStep:new(self, self.enterCode, self.enterFoundCode)

  local function toInnerVault(step, text)
    return ConditionalStep:new(self, toHallway(self.enterVault), text)
      :addStep(self.inVaultAfterBeams, step)
      :addStep(Logic.NOT(self.grappleGear), self.getGrappleGear)
      :addStep(Logic.NOT(self.grappleGearEquipped), self.equipGrappleGear)
      :addStep(self.inVaultBeforeBeams, self.grappleIn)
  end
  self.crackVault = ConditionalStep:new(self, toInnerVault(self.openDecoderDoor, "Open the decoder door."), "Open the decoder door.")
    :addStep(Logic.NOT(self.decoderStrips), self.getDecoderStrips)
  self.getHeart = ConditionalStep:new(self, toInnerVault(self.takeHeart, "Take Arrav's heart."), "Take Arrav's heart.")
    :addStep(Logic.NOT(self.preparedJar), self.reclaimJar)
  self.bringHeart = ConditionalStep:new(self, toGroundFloor(self.dropCheesyPun), "Bring the heart to Arrav.")
    :addStep(Logic.NOT(self.heartJar), self.reclaimJar)

  self.distract = ConditionalStep:new(self, self.pressMuseumButton)
  for _, symbol in ipairs(self.symbolSteps) do
    self.distract:addStep(symbol.req, symbol.step)
  end
  self.getShield = ConditionalStep:new(self, self.distract, "Steal back the Shield of Arrav from the museum.")
    :addStep(Logic.AND(self.curatorKey, self.orlandoDistracted), self.takeShield)
    :addStep(Logic.AND(Logic.NOT(self.curatorKey), self.orlandoDistracted), self.pickpocketCurator)
  self.bringShield = ConditionalStep
    :new(self, self.giveArravShield, "Bring Arrav his shield.")
    :addStep(Logic.AND(Logic.NOT(self.shield), self.shieldInCase), self.retakeShield) --I had to add shieldInCase, because Arrav takes it away and the step changed to get it from museum, where it isn't anymore
    :addStep(Logic.NOT(self.darklight), self.talkToPrysin)
  self.bringDarklight = ConditionalStep:new(self, self.giveArravDarklight, "Give Arrav Darklight.")
    :addStep(Logic.NOT(self.darklight), self.talkToPrysin)

  self.goThroneRoom = ConditionalStep:new(self, self.openThroneRoom, "Enter the throne room.")
    :addStep(self.confirmOpen, self.confirmThroneRoom)
  local inThroneRoom = ConditionalStep:gated(self, Logic.NOT(self.inThroneRoomOrRoof), self.enterThroneRoom)
  self.talkSharathteerk = inThroneRoom(self.talkToSharathteerk, "Talk to Sharathteerk.")
  self.defeatSharathteerk = inThroneRoom(self.fightSharathteerk, "Defeat Sharathteerk.")
  self.chooseFate = inThroneRoom(self.decideSharathteerk, "Spare or kill Sharathteerk.")
  self.goToRoof = inThroneRoom(
    ConditionalStep:new(self, self.climbToRoof)
      :addStep(Logic.AND(self.confirmOpen, self.bossShortcut), self.confirmSkip)
      :addStep(Logic.AND(self.inThroneRoom, self.notFullHealth), self.takeHealingOrb),
    "Climb up to the roof."
  )
  local onRoof = ConditionalStep:gated(self, Logic.NOT(self.onRoof), self.goToRoof)
  self.meetZemouregal = onRoof(self.approachZemouregal, "Confront Zemouregal on the roof.")
  self.defeatZemouregal = onRoof(
    ConditionalStep:new(self, self.fightZemouregal)
      :addStep(Logic.AND(self.portalsUp, self.bossCowsAround), self.destroyPortalsWithCows)
      :addStep(self.portalsUp, self.destroyPortals),
    "Defeat Zemouregal."
  )
end

function DoDCurseOfArrav:loadSteps()
  local insideNewVarrock = ConditionalStep:gated(self, Logic.NOT(self.inNewVarrock), self.enterNewVarrock)
  local steps = {}
  steps[0] = insideNewVarrock(self.startQuest)
  steps[5] = insideNewVarrock(self.startQuest)
  steps[10] = insideNewVarrock(self.getUrn)
  steps[15] = insideNewVarrock(self.fillUrn)
  steps[20] = insideNewVarrock(self.getJar)
  steps[25] = insideNewVarrock(self.prepareJar)
  steps[30] = insideNewVarrock(self.goShowArravJar)
  steps[35] = insideNewVarrock(self.findVault)
  steps[40] = insideNewVarrock(self.crackVault)
  steps[45] = insideNewVarrock(self.getHeart)
  steps[50] = insideNewVarrock(self.bringHeart)
  steps[55] = insideNewVarrock(self.getShield)
  steps[60] = insideNewVarrock(self.bringShield)
  steps[65] = insideNewVarrock(self.bringDarklight)
  steps[70] = insideNewVarrock(self.goThroneRoom)
  steps[75] = insideNewVarrock(self.talkSharathteerk)
  steps[80] = insideNewVarrock(self.defeatSharathteerk)
  steps[85] = insideNewVarrock(self.chooseFate)
  steps[90] = insideNewVarrock(self.goToRoof)
  steps[95] = insideNewVarrock(self.meetZemouregal)
  steps[100] = insideNewVarrock(self.defeatZemouregal)
  steps[105] = insideNewVarrock(self.watchEnding)

  return steps
end

function DoDCurseOfArrav:getCombatRequirements()
  return {
    Combat:new("Armoured zombie", NewVarrock.npc.armouredZombies, 42),
    Combat:new("Sharathteerk", id.NPC.Q200_SHARATHTEERK_ATTACK, 98),
    Combat:new("Zemouregal", id.NPC.Q200_ZEMOUREGAL_BOSS, 98),
  }
end

function DoDCurseOfArrav:getRequiredItems() return self.itemReqs end

function DoDCurseOfArrav:getSkillRequirements() return self.skillReqs end

function DoDCurseOfArrav:getSections()
  return {
    Section:new("Getting started", {
      self.enterNewVarrock,
      self.startQuest,
      self.getUrn,
      self.fillUrn,
      self.getJar,
    }),
    Section:new("The ring of life", {
      self.buyRunes,
      self.buyDiamond,
      self.cutDiamond,
      self.buyOre,
      self.useFurnaceForBar,
      self.useFurnaceForRing,
      self.enchant,
      self.useRingOnJar,
    }),
    Section:new("Sacred oil and dwellberries", {
      self.getWateringCan,
      self.getZombieOutfit,
      self.getSacredOil,
      self.useOilOnJar,
      self.getVials,
      self.getWater,
      self.getRedMist,
      self.getDwellberries,
      self.useBerriesOnJar,
      self.goShowArravJar,
      self.askArrav,
    }),
    Section:new("Making the orange and purple mists", {
      self.growDelphinium,
      self.getOnion,
      self.getDyes,
      self.getMistVials,
      self.makeOrangeMist,
      self.makePurpleMist,
    }),
    Section:new("Getting into the vault", {
      self.getCodeKey,
      self.readCodeKey,
      self.getDecoderStrips,
      self.getVaultKey,
      self.goOpenVault,
      self.crackVault,
      self.getHeart,
      self.bringHeart,
    }),
    Section:new("The museum", {
      self.getShield,
      self.bringShield,
      self.bringDarklight,
    }),
    Section:new("The fight", {
      self.goThroneRoom,
      self.talkSharathteerk,
      self.defeatSharathteerk,
      self.chooseFate,
      self.goToRoof,
      self.meetZemouregal,
      self.defeatZemouregal,
      self.watchEnding,
    }),
  }
end

function DoDCurseOfArrav:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("30,000 XP lamp (any combat skill)"),
    Reward:experience(SkillType.THIEVING, 14000),
    Reward:experience(SkillType.RANGED, 9000),
    Reward:experience(SkillType.AGILITY, 9000),
    Reward:experience(SkillType.CRAFTING, 9000),
    Reward:experience(SkillType.FARMING, 4000),
    Reward:experience(SkillType.MAGIC, 2500),
    Reward:new("Zemomarks depending on how many New Varrock Tasks you have completed"),
  }
end

function DoDCurseOfArrav:getReplayAction() return "Complete Dimension of Disaster / start a new replay" end

function DoDCurseOfArrav:startReplay() UI.onSelectHelper("quest", "Dimension of Disaster: Coin of the Realm") end

return DoDCurseOfArrav
