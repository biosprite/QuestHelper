--[[To reset:
To mimic a normal replay: 
!setvar Q200_DS_BASEVAR1 0

to mimic a 'fresh account' run:
!setvar Q200_DS_BASEVAR1 0
!setvar Q200_DS_PRYSIN_KEY_LAST_SEARCH 0
!setvar Q200_DS_BOSS_SHORTCUT 0
!setvar Q200_BLACKROBES_OVERRIDE 0
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ShopStep = require("src/steps/shop")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NewVarrock = require("quests/dimension-of-disaster/new-varrock")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class NotSearched: Requirement
---@field bit integer
local NotSearched = setmetatable({}, { __index = Requirement })
NotSearched.__index = NotSearched

---@param bit integer the spot's bit in Q200_DS_PRYSIN_KEY_SEARCH
---@return NotSearched
function NotSearched:new(bit)
  local r = Requirement.new(self, "Not searched yet")
  r.bit = bit
  return r
end

function NotSearched:_check() return (var.VarPlayer.Q200_DS_PRYSIN_KEY_SEARCH.value >> self.bit) & 1 == 0 end

---@class DoDDemonSlayer: QuestHelper
local DoDDemonSlayer = QuestHelper:new("Dimension of Disaster: Demon Slayer", "Q200_DS")

local aris = id.NPC.Q200_FORTUNETELLER
local arisLoc = wp(3714, 9056, 0)
local prysin = NewVarrock.npc.prysin
local prysinLoc = NewVarrock.loc.prysin
local spiritOfFaith = id.NPC.Q200_SPIRIT_OF_FAITH_MULTI
local spiritOfFaithLoc = wp(3698, 9099, 0)
local harlow = id.NPC.Q200_DR_HARLOW
local harlowLoc = wp(3734, 9033, 0)
local bartender = id.NPC.Q200_BARTENDER
local bartenderLoc = wp(3738, 9031, 0)
local apothecary = id.NPC.Q200_APOTHECARY
local apothecaryLoc = wp(3706, 9038, 0)
local spiritOfTheBody = id.NPC.Q200_SPIRIT_OF_BODY_MULTI
local spiritOfTheBodyLoc = wp(3735, 9033, 0)
local animatedBook = id.NPC.Q200_ANIMATED_BOOK
local spiritOfTheMind = id.NPC.Q200_SPIRIT_OF_MIND_MULTI
local bookcaseRoomLoc = wp(3753, 9102, 0)
local thessalia = NewVarrock.npc.thessalia
local thessaliaLoc = NewVarrock.loc.thessalia
local evilDave = id.NPC.Q200_EVIL_DAVE_GATE
local evilDaveLoc = wp(3774, 9039, 0)
local delrith = id.NPC.Q200_DELRITH_CIRCLE
local delrithLoc = wp(3784, 9028, 0)
local agrith = id.NPC.Q200_BOSS_AGRITH_NAAR
local agrithLoc = wp(3785, 9029, 0)
local lesserDemon = id.NPC.Q200_BOSS_NAAR_ADD
local lesserDemonLoc = wp(3787, 9032, 0)

local drain = id.Loc.Q200_PRYSIN_DRAIN_OP
local drainLoc = wp(3752, 9114, 0)
local wideCabinet = {
  id.Loc.Q200_PRYSIN_POSH_CABINET_1A_OP,
  id.Loc.Q200_PRYSIN_POSH_CABINET_1B_OP,
}
local wideCabinetLoc = wp(3749, 9119, 0)
local cabinet = id.Loc.Q200_PRYSIN_POSH_CABINET_OP
local cabinetLoc = wp(3750, 9122, 0)
local wardrobe = id.Loc.Q200_PRYSIN_POSH_WARDROBE_OP
local wardrobeLoc = wp(3756, 9119, 1)
local sink = id.Loc.Q200_PRYSIN_SINK_OP
local sinkLoc = wp(3751, 9115, 0)
local bed = id.Loc.Q200_PRYSIN_BED_OP
local bedLoc = wp(3755, 9115, 1)
local dresser = id.Loc.Q200_PRYSIN_POSH_DRESSER_OP
local dresserLoc = wp(3750, 9115, 1)
local drawers = id.Loc.Q200_PRYSIN_POSH_DRAWERS_OP
local drawersLoc = wp(3756, 9118, 1)
local desk = id.Loc.Q200_PRYSIN_POSH_DESK_UNTIDY_OP
local deskLoc = wp(3749, 9121, 1)
local stairsUp = id.Loc.FAI_VARROCK_STAIRS_TALLER
local stairsUpLoc = wp(3753, 9121, 0)
local stairsDown = id.Loc.FAI_VARROCK_STAIRS_TOP
local stairsDownLoc = wp(3754, 9121, 1)
local trapdoor = id.Loc.Q200_SARADOMIN_TRAPDOOR
local trapdoorLoc = wp(3762, 9108, 0)
local cryptLadder = id.Loc.Q200_SARADOMIN_LADDER
local cryptLadderLoc = wp(3552, 9031, 0)
local altar = {
  id.Loc.Q200_SILVERLIGHT_FORCEFIELD_01,
  id.Loc.Q200_SILVERLIGHT_FORCEFIELD_02,
  id.Loc.Q200_SILVERLIGHT_FORCEFIELD_03,
  id.Loc.Q200_SILVERLIGHT_SWORD,
}
local altarLoc = wp(3550, 9053, 0)
local tombstoneStack = id.Loc.Q200_TOMBSTONE_STACK_OP
local tombstoneStackLoc = wp(3697, 9099, 0)
local tomatoCrate = id.Loc.Q200_PILLORY_ROTTEN_TOMATO_CRATE
local tomatoCrateLoc = wp(3738, 9045, 0)
local cabbagePatch = id.Loc.Q200_CABBAGE
local cabbagePatchLoc = wp(3739, 9018, 0)
local kennel = id.Loc.Q200_KENNEL
local kennelLoc = wp(3697, 9043, 0)
local bloodFountain = {
  id.Loc.Q200_BLOOD_FOUNTAIN,
  id.Loc.Q200_PALACE_LVL0_MAIN_ENTRANCE_BLOOD_FOUNTAIN,
  id.Loc.Q200_PALACE_LVL0_MAIN_ENTRANCE_BLOOD_FOUNTAIN_M,
}
local bloodFountainLoc = wp(3750, 9066, 0)
local bookcase = id.Loc.Q200_HAUNTED_BOOKCASE_SHAKING
local bookcaseLoc = wp(3754, 9102, 0)
local mushroom = id.Loc.Q200_BLACK_MUSHROOM
local mushroomLoc = wp(3773, 9036, 0)
local barrier = id.Loc.Q200_2014_DELRITH_FORCEFIELD_3X1
local barrierLoc = wp(3775, 9037, 0)

function DoDDemonSlayer:setupZones()
  self.prysinUpstairs = Zone:new(wp(3749, 9115, 1), wp(3756, 9122, 1))
  self.crypt = Zone:new(wp(3520, 9024, 0), wp(3583, 9087, 0))
  self.demonCamp = Zone:new(wp(3776, 9008, 0), wp(3801, 9039, 0))
end

function DoDDemonSlayer:setupRequirements()
  self.zemomarks = NewVarrock.zemomarks(92)
  self.prysinKey = ItemRequirement:new("Sir Prysin's key", id.Obj.Q200_PRYSIN_KEY)
  self.rottenTomato = ItemRequirement:new("Rotten tomato", id.Obj.Q200_ROTTEN_TOMATO)
  self.cabbage = ItemRequirement:new("Cabbage", id.Obj.Q200_CABBAGE)
  self.dogHair = ItemRequirement:new("Dog hair", id.Obj.Q200_DOG_HAIR)
  self.beer = ItemRequirement:new("Beer", id.Obj.Q200_BEER)
  self.sobrietyPotion = ItemRequirement:new("Sobriety potion", id.Obj.Q200_SOBRIETY_POTION)
  self.spikedBeer = ItemRequirement:new("Sobriety potion in a beer glass", id.Obj.Q200_SOBRIETY_POTION_IN_BEER_GLASS)
  self.emptyVial = ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY)
  self.vialOfBlood = ItemRequirement:new("Vial of blood", id.Obj.Q200_VIAL_OF_BLOOD)
  self.silverlight = ItemRequirement:new("Silverlight", id.Obj.Q200_SILVERLIGHT)
  self.blackMushroom = ItemRequirement:new("Black mushroom", id.Obj.Q200_BLACK_MUSHROOM)
  self.silverlightDyed = ItemRequirement:new("Silverlight (dyed)", id.Obj.Q200_SILVERLIGHT_DYED)
  self.blackHood = ItemRequirement:new("Black hood", id.Obj.Q200_BLACK_HOOD)
  self.blackTop = ItemRequirement:new("Black robe top", id.Obj.Q200_BLACK_TORSO)
  self.blackBottom = ItemRequirement:new("Black robe bottom", id.Obj.Q200_BLACK_LEGS)

  self.itemReqs = { --most items are copies so they don't set obtainable on task view
    self.zemomarks,
    self.cabbage:copy():setObtainableDuringQuest(),
    self.rottenTomato:copy():setObtainableDuringQuest(),
    self.beer:copy():setObtainableDuringQuest(),
    self.dogHair:copy():setObtainableDuringQuest(),
    self.emptyVial:copy():setObtainableDuringQuest(),
    self.blackMushroom:copy():setObtainableDuringQuest(),
    self.blackHood:copy():setObtainableDuringQuest():setNote("Not needed with the New Varrock Cultist override"),
    self.blackTop:copy():setObtainableDuringQuest():setNote("Not needed with the New Varrock Cultist override"),
    self.blackBottom:copy():setObtainableDuringQuest():setNote("Not needed with the New Varrock Cultist override"),
  }
  self.itemRecs = { Requirement:new("Armour and food in New Varrock") }

  self.inNewVarrock = NewVarrock.inNewVarrock()
  self.inPrysinUpstairs = ZoneRequirement:new(self.prysinUpstairs)
  self.inCrypt = ZoneRequirement:new(self.crypt)
  self.inDemonCamp = ZoneRequirement:new(self.demonCamp)
  -- the crypt is outside the shared New Varrock zone
  self.inDimension = Logic.OR(self.inNewVarrock, self.inCrypt)

  -- Q200_DS_PRYSIN_KEY_SEARCH does some bit math to allow any order, so VarRequirement was impractical. I'm just doing bitshifted checks instead
  self.drainNotSearched = NotSearched:new(0) --no sink, because that's what we're guiding fresh player towards, that's bit 1
  self.wideCabinetNotSearched = NotSearched:new(2)
  self.cabinetNotSearched = NotSearched:new(3)
  self.bedNotSearched = NotSearched:new(4)
  self.dresserNotSearched = NotSearched:new(5)
  self.drawersNotSearched = NotSearched:new(6)
  self.wardrobeNotSearched = NotSearched:new(7)
  self.deskNotSearched = NotSearched:new(8)
  -- LAST_SEARCH remembers the key's spot as bit + 1
  self.keyInDrain = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 1)
  self.keyInSink = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 2)
  self.keyInWideCabinet = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 3)
  self.keyInCabinet = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 4)
  self.keyInBed = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 5)
  self.keyInDresser = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 6)
  self.keyInDrawers = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 7)
  self.keyInWardrobe = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 8)
  self.keyInDesk = VarRequirement:new("Q200_DS_PRYSIN_KEY_LAST_SEARCH", 9)

  self.faithStart = VarRequirement:new("Q200_DS_SPIRIT_FAITH", 0)
  self.faithStack = VarRequirement:new("Q200_DS_SPIRIT_FAITH", 1)
  self.faithNotDone = VarRequirement:new("Q200_DS_SPIRIT_FAITH", 3, "<")
  self.bodyStart = VarRequirement:new("Q200_DS_SPIRIT_BODY", 0)
  self.bodyHarlowDrunk = VarRequirement:new("Q200_DS_SPIRIT_BODY", 1)
  self.bodyNotDone = VarRequirement:new("Q200_DS_SPIRIT_BODY", 3, "<")
  self.mindStart = VarRequirement:new("Q200_DS_SPIRIT_MIND", 0)
  self.mindBookUp = VarRequirement:new("Q200_DS_SPIRIT_MIND", 1)
  self.bloodCircleDrawn = VarRequirement:new("Q200_DS_BLOOD_CIRCLE", 1)
  self.needsVialOfBlood = Logic.NOT(Logic.OR(self.vialOfBlood, self.bloodCircleDrawn))
  self.replaying = VarRequirement:new("Q200_COMPLETE", 1)
  self.bossShortcut = VarRequirement:new("Q200_DS_BOSS_SHORTCUT", 1)

  self.robesOverride = VarRequirement:new("Q200_BLACKROBES_OVERRIDE", 1)
  self.robesOverrideShown = NewVarrock.OverrideShown:new("Cultist outfit override shown", {
    id.Obj.Q200_CULTIST_OUTFIT_HOOD,
    id.Obj.Q200_CULTIST_OUTFIT_BODY,
    id.Obj.Q200_CULTIST_OUTFIT_LEGS,
  })
  self.hasBlackRobes = Logic.OR(Logic.AND(self.blackHood, self.blackTop, self.blackBottom), self.robesOverrideShown)
  self.outfitEquipped = Logic.AND(
    Logic.OR(
      Logic.AND(self.blackHood:copy():equipped(), self.blackTop:copy():equipped(), self.blackBottom:copy():equipped()),
      self.robesOverrideShown
    ),
    self.silverlightDyed:copy():equipped()
  )

  self.confirmOpen = NewVarrock.confirmOpen()
  self.shopOpen = NewVarrock.shopOpenAt("Thessalia's shop", thessaliaLoc)
  self.minionsUp = NPCRequirement:new("Lesser demons", lesserDemon)

  self.chewToyFound = DialogRequirement:message({ "It was just a chew toy" }, true, true)
  self.fleasDrowned = DialogRequirement:message({ "drowned a zombified family" }, true, true)
  self.dogHairFound = DialogRequirement:message({ "stuck to it is a dog hair" }, true, true)
  self.talkedToFaith = DialogRequirement:new({ "My instructions are to take a step to the right" }, true, true)
end

function DoDDemonSlayer:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Aris in New Varrock Square.", aris, arisLoc):addDialogStep("Accept quest")
  self.talkToPrysin = NpcStep:new(self, "Talk to Sir Prysin in his house north-west of the church.", prysin, prysinLoc)
  self.getSpiritMeasure = NpcStep:new(self, "Talk to Aris in New Varrock Square to get a spirit measure.", aris, arisLoc)
  self.talkToSpiritOfFaith = NpcStep:new(self, "Talk to the Spirit of Faith.", spiritOfFaith, spiritOfFaithLoc)
  self.talkToHarlow = NpcStep:new(self, "Talk to Dr Harlow in the Blue Moon Inn.", harlow, harlowLoc)
  self.buyBeer = NpcStep:new(self, "Buy a beer from the bartender.", bartender, bartenderLoc, self.zemomarks:quantity(2))
    :addDialogStep("A glass of your finest ale.")
  self.makeSobrietyPotion = NpcStep:new(
    self,
    "Talk to the Apothecary, south-east of the kennel, for a sobriety potion.",
    apothecary,
    apothecaryLoc,
    self.rottenTomato,
    self.cabbage,
    self.dogHair
  ):addDialogStep("Do you know a potion to sober someone up?")
  self.giveHarlowBeer = NpcStep:new(self, "Give Dr Harlow the spiked beer.", harlow, harlowLoc, self.spikedBeer)
  self.talkToSpiritOfTheBody = NpcStep:new(self, "Talk to the Spirit of the Body and let it kill you.", spiritOfTheBody, spiritOfTheBodyLoc)
    :addDialogStep("Would you killing me count?", "Yes, do it - I'll be fine!", "Yes! Kill me already!")
  self.killBook = NpcStep:new(self, "Kill the animated book.", animatedBook, bookcaseRoomLoc)
  self.talkToSpiritOfTheMindReplay =
    NpcStep:new(self, "Talk to the Spirit of the Mind.", spiritOfTheMind, bookcaseRoomLoc)
      :addDialogStep("I'm looking for you!", "A sword that slays demons.", "I need it to help Delrith get home.", "Agrith Naar.", "Aris!")
  self.talkToSpiritOfTheMind = NpcStep:new(self, "Talk to the Spirit of the Mind.", spiritOfTheMind, bookcaseRoomLoc)
    :addDialogStep(
      "I seek Silverlight.",
      "An exorcism.",
      "I like hanging out in houses.",
      "A musical troupe.",
      "A magical candle.",
      "A sword that slays demons.",
      "Why *don't* you need a sword that slays demons?",
      "A powerful demon threatens Varrock.",
      "It will look nice in my weapon rack.",
      "Delrith.",
      "Zamorak.",
      "Gideon Bede.",
      "Denath.",
      "King Roald.",
      "Zemouregal.",
      "Queen Ellamaria.",
      "Varrock.",
      "Old Varrock.",
      "Avarrocka.",
      "Sir Prysin!",
      "Wally.",
      "Sang Crawler!",
      "75.", --Pretty sure there's a fixed list of questions it could be, but I have no way of knowing if I've encountered them all.
      "85.",
      "Infinity?",
      "16.",
      "0.",
      "1.",
      "2.",
      "3.",
      "4.",
      "5.",
      "Yes, I do.",
      "No, I don't."
    )
    :addSubSteps(self.talkToSpiritOfTheMindReplay)
  self.tradeThessalia = NpcStep:new(
    self,
    "Trade with Thessalia in her clothes shop for a black robe set.",
    thessalia,
    thessaliaLoc,
    self.zemomarks:quantity(90)
  )
  self.tradeThessaliaOrOverride = NpcStep:new(
    self,
    "Equip the Cultist outfit override or buy black robes from Thessalia.",
    thessalia,
    thessaliaLoc,
    self.zemomarks:quantity(90)
  )
  self.talkToEvilDave = NpcStep:new(self, "Talk to Evil Dave in south-east New Varrock.", evilDave, evilDaveLoc)
  self.talkToDelrith =
    NpcStep:new(self, "Talk to Delrith twice.", delrith, delrithLoc, self.vialOfBlood:copy():hideConditioned(self.bloodCircleDrawn)) --the condition was needed in case player stops chatting after drawing the blood circle
  self.attackAgrith =
    NpcStep:new(self, "Fight Agrith Naar. When he shouts 'Prepare to be incinerated!', run away from him.", agrith, agrithLoc)
  self.confirmSkip = NewVarrock.confirmStep(self, "Click Yes to skip the fight with Agrith Naar.")
  self.killMinions = NpcStep:new(self, "Kill the lesser demons.", lesserDemon, lesserDemonLoc):setAllowMultipleHighlights(true) --not fully sure if needed tbh. if you're strong enough, you can power through, but this a beginner quest.
  self.confirmFight = NewVarrock.confirmStep(self, "Click Yes to fight Agrith Naar.")
  self.returnToAris = NpcStep:new(self, "Return to Aris in New Varrock Square.", aris, arisLoc)

  self.stepEast = DetailedStep:new(self, "Take one step east.")
  self.goStepEast = ConditionalStep:new(self, self.talkToSpiritOfFaith, "Talk to the Spirit of Faith, then step east.")
    :addStep(self.talkedToFaith, self.stepEast)
  function self.stepEast:startUp()
    DetailedStep.startUp(self)
    local player = Player.GetEntity()
    if not player then return end
    local playerTile = player.coordGrid
    self.tileMarkers = { wp(playerTile.x + 1, playerTile.z, playerTile.level) }
  end
  self.spikeBeer = DetailedStep:new(
    self,
    "Use the sobriety potion on the beer. Keep the empty vial.",
    nil,
    self.sobrietyPotion:copy():setHighlightInInventory(true),
    self.beer:copy():setHighlightInInventory(true)
  )
  self.unequipSilverlight = DetailedStep:new(self, "Unequip Silverlight.")
  self.dyeSilverlight = DetailedStep:new(
    self,
    "Use the black mushroom on Silverlight.",
    nil,
    self.blackMushroom:copy():setHighlightInInventory(true),
    self.silverlight:copy():setHighlightInInventory(true)
  ):addSubSteps(self.unequipSilverlight)
  self.equipOverrideOutfit = DetailedStep:new(self, "Equip the dyed Silverlight.", nil, self.silverlightDyed:copy():equipped())
  self.equipOutfit = DetailedStep:new(
    self,
    "Equip the black robe set and the dyed Silverlight.",
    nil,
    self.blackHood:copy():equipped(),
    self.blackTop:copy():equipped(),
    self.blackBottom:copy():equipped(),
    self.silverlightDyed:copy():equipped()
  ):addSubSteps(self.equipOverrideOutfit)

  self.searchDrain = LocStep:new(self, "Search the drain outside Sir Prysin's house.", drain, drainLoc)
  self.searchWideCabinet = LocStep:new(self, "Search the wide cabinet.", wideCabinet, wideCabinetLoc)
  self.searchCabinet = LocStep:new(self, "Search the cabinet.", cabinet, cabinetLoc)
  self.climbUpstairs = LocStep:new(self, "Climb up the stairs.", stairsUp, stairsUpLoc):addCoords(stairsUpLoc)
  self.searchWardrobe = LocStep:new(self, "Search the wardrobe.", wardrobe, wardrobeLoc)
  self.searchSink = LocStep:new(self, "Search the sink.", sink, sinkLoc)
  self.searchBed = LocStep:new(self, "Search the bed.", bed, bedLoc)
  self.searchDresser = LocStep:new(self, "Search the dresser.", dresser, dresserLoc)
  self.searchDrawers = LocStep:new(self, "Search the drawers.", drawers, drawersLoc)
  self.searchDesk = LocStep:new(self, "Search the desk.", desk, deskLoc)
  self.climbDownstairs = LocStep:new(self, "Climb down the stairs.", stairsDown, stairsDownLoc):addCoords(stairsDownLoc)
  self.unlockTrapdoor =
    LocStep:new(self, "Climb down the trapdoor along the western wall of the church.", trapdoor, trapdoorLoc, self.prysinKey)
  self.enterCrypt = LocStep:new(self, "Climb down the trapdoor along the western wall of the church.", trapdoor, trapdoorLoc)
  self.tryPullSilverlight = LocStep:new(self, "Try to take Silverlight from the altar.", altar, altarLoc)
  self.leaveCrypt = LocStep:new(self, "Climb up the ladder out of the crypt.", cryptLadder, cryptLadderLoc)
  self.leaveCryptWithSilverlight = LocStep:new(self, "Climb up the ladder out of the crypt.", cryptLadder, cryptLadderLoc)
  self.searchTombstones = LocStep:new(
    self,
    "Inspect the tombstone stack next to the Zemouregal statue, in the cemetery north of the west bank.",
    tombstoneStack,
    tombstoneStackLoc
  )
  self.pickTomato = LocStep:new(self, "Take a rotten tomato from the crate north of the Blue Moon Inn.", tomatoCrate, tomatoCrateLoc)
  self.pickCabbage = LocStep:new(self, "Pick a cabbage south of the Blue Moon Inn.", cabbagePatch, cabbagePatchLoc)
  self.searchKennel = LocStep:new(self, "Search the kennel by Gertrude's house, north of the tanner.", kennel, kennelLoc)
    :addDialogStep("Yes.", "Rub in some jelly.", "Leave it where it is.")
    :addDialogStepWithExclusion("Reach left.", self.chewToyFound)
    :addDialogStepWithExclusion("Reach right.", self.fleasDrowned)
    :addDialogStepWithExclusion("Reach further in.", self.dogHairFound)
  local kennelChecks = { self.chewToyFound, self.fleasDrowned, self.dogHairFound }
  function self.searchKennel:startUp()
    LocStep.startUp(self)
    for _, check in ipairs(kennelChecks) do
      check:reset() --the kennel searching system didn't work 2nd time round, ie delete the potion/hair etc
    end
  end
  self.fillVial = LocStep:new(
    self,
    "Use the empty vial on a blood fountain, north-west of the east bank or at the palace entrance.",
    bloodFountain,
    bloodFountainLoc,
    self.emptyVial
  ):addIcon(id.Obj.VIAL_EMPTY)
  self.searchBookcase = LocStep:new(self, "Search the southern bookcase in the house south of Sir Prysin's.", bookcase, bookcaseLoc)
  self.takeSilverlight = LocStep:new(self, "Take Silverlight from the altar.", altar, altarLoc)
  self.pickMushroom = LocStep:new(self, "Pick a black mushroom near Evil Dave in south-east New Varrock.", mushroom, mushroomLoc)
  self.passBarrierIn = LocStep:new(self, "Pass the barrier into the demon camp.", barrier, barrierLoc)
  self.passBarrierOut = LocStep:new(self, "Pass the barrier out of the demon camp.", barrier, barrierLoc)

  self.buyHood = ShopStep:new(self, "Buy the black hood.", id.Obj.Q200_BLACK_HOOD, thessaliaLoc)
  self.buyTop = ShopStep:new(self, "Buy the black robe top.", id.Obj.Q200_BLACK_TORSO, thessaliaLoc)
  self.buyBottom = ShopStep:new(self, "Buy the black robe bottom.", id.Obj.Q200_BLACK_LEGS, thessaliaLoc)

  self.enterNewVarrock = NewVarrock.enterStep(self)

  --wrapping all of these for downstairs/upstairs, because LAST_SEARCH could be anything on replay.
  local function downstairsSpot(step) return ConditionalStep:new(self, step):addStep(self.inPrysinUpstairs, self.climbDownstairs) end
  local function upstairsSpot(step) return ConditionalStep:new(self, self.climbUpstairs):addStep(self.inPrysinUpstairs, step) end
  local drainSpot = downstairsSpot(self.searchDrain)
  local sinkSpot = downstairsSpot(self.searchSink)
  local wideCabinetSpot = downstairsSpot(self.searchWideCabinet)
  local cabinetSpot = downstairsSpot(self.searchCabinet)
  local bedSpot = upstairsSpot(self.searchBed)
  local dresserSpot = upstairsSpot(self.searchDresser)
  local drawersSpot = upstairsSpot(self.searchDrawers)
  local wardrobeSpot = upstairsSpot(self.searchWardrobe)
  local deskSpot = upstairsSpot(self.searchDesk)

  self.findKey = ConditionalStep:new(self, sinkSpot, "Search Sir Prysin's house for the key.")
    :addStep(self.keyInDrain, drainSpot)
    :addStep(self.keyInSink, sinkSpot)
    :addStep(self.keyInWideCabinet, wideCabinetSpot)
    :addStep(self.keyInCabinet, cabinetSpot)
    :addStep(self.keyInBed, bedSpot)
    :addStep(self.keyInDresser, dresserSpot)
    :addStep(self.keyInDrawers, drawersSpot)
    :addStep(self.keyInWardrobe, wardrobeSpot)
    :addStep(self.keyInDesk, deskSpot)
    :addStep(self.deskNotSearched, deskSpot)
    :addStep(self.dresserNotSearched, dresserSpot)
    :addStep(self.bedNotSearched, bedSpot)
    :addStep(self.drawersNotSearched, drawersSpot)
    :addStep(self.wardrobeNotSearched, wardrobeSpot)
    :addStep(self.drainNotSearched, drainSpot)
    :addStep(self.wideCabinetNotSearched, wideCabinetSpot)
    :addStep(self.cabinetNotSearched, cabinetSpot)
  self.goToTrapdoor = ConditionalStep:new(self, self.unlockTrapdoor, "Climb down the trapdoor in the church.")
    :addStep(self.inPrysinUpstairs, self.climbDownstairs)
  self.tryTheSword = ConditionalStep:new(self, self.enterCrypt, "Try to take Silverlight."):addStep(self.inCrypt, self.tryPullSilverlight)
  self.goToAris = ConditionalStep:new(self, self.getSpiritMeasure, "Get a spirit measure from Aris."):addStep(self.inCrypt, self.leaveCrypt)

  self.freeSpiritOfFaith = ConditionalStep:new(self, self.talkToSpiritOfFaith, "Free the Spirit of Faith.")
    :addStep(self.faithStart, self.searchTombstones)
    :addStep(self.faithStack, self.goStepEast)
  self.soberUpHarlow = ConditionalStep:new(self, self.searchKennel, "Sober up Dr Harlow.")
    :addStep(self.spikedBeer, self.giveHarlowBeer)
    :addStep(Logic.AND(self.sobrietyPotion, self.beer), self.spikeBeer)
    :addStep(Logic.AND(self.rottenTomato, self.cabbage, self.dogHair, self.beer), self.makeSobrietyPotion)
    :addStep(Logic.NOT(self.beer), self.buyBeer)
    :addStep(Logic.NOT(self.rottenTomato), self.pickTomato)
    :addStep(Logic.NOT(self.cabbage), self.pickCabbage)
  self.freeSpiritOfTheBody = ConditionalStep:new(self, self.talkToSpiritOfTheBody, "Free the Spirit of the Body.")
    :addStep(Logic.AND(self.bodyStart, Logic.NOT(self.rottenTomato)), self.pickTomato)
    :addStep(Logic.AND(self.bodyStart, Logic.NOT(self.cabbage)), self.pickCabbage)
    :addStep(self.bodyStart, self.talkToHarlow)
    :addStep(self.bodyHarlowDrunk, self.soberUpHarlow)
  self.findSpiritOfTheMind = ConditionalStep:new(self, self.searchBookcase, "Find the Spirit of the Mind.")
    :addStep(Logic.AND(self.emptyVial, Logic.NOT(self.vialOfBlood)), self.fillVial)
  self.freeSpiritOfTheMind = ConditionalStep:new(self, self.talkToSpiritOfTheMind, "Free the Spirit of the Mind.")
    :addStep(self.mindStart, self.findSpiritOfTheMind)
    :addStep(self.mindBookUp, self.killBook)
    :addStep(self.replaying, self.talkToSpiritOfTheMindReplay)
  self.threeSpirits = ConditionalStep:new(self, self.freeSpiritOfTheMind, "Free the three spirits.")
    :addStep(self.faithNotDone, self.freeSpiritOfFaith)
    :addStep(self.bodyNotDone, self.freeSpiritOfTheBody)

  self.claimSilverlight = ConditionalStep:new(self, self.enterCrypt, "Take Silverlight."):addStep(self.inCrypt, self.takeSilverlight)
  self.buyRobes = ConditionalStep:new(self, self.tradeThessalia, "Buy a black robe set from Thessalia.")
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.blackHood)), self.buyHood)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.blackTop)), self.buyTop)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.blackBottom)), self.buyBottom)
    :addStep(self.robesOverride, self.tradeThessaliaOrOverride)
  self.getPastEvilDave = ConditionalStep:new(self, self.talkToEvilDave, "Get past Evil Dave.")
    :addStep(self.inCrypt, self.leaveCryptWithSilverlight)
    :addStep(Logic.NOT(self.hasBlackRobes), self.buyRobes)
    :addStep(Logic.AND(Logic.NOT(self.silverlightDyed), Logic.NOT(self.blackMushroom)), self.pickMushroom)
    :addStep(Logic.AND(Logic.NOT(self.silverlightDyed), self.silverlight:copy():equipped()), self.unequipSilverlight)
    :addStep(Logic.NOT(self.silverlightDyed), self.dyeSilverlight)
    :addStep(self.needsVialOfBlood, self.fillVial)
    :addStep(Logic.AND(Logic.NOT(self.outfitEquipped), self.robesOverrideShown), self.equipOverrideOutfit)
    :addStep(Logic.NOT(self.outfitEquipped), self.equipOutfit)
  self.summonDelrith = ConditionalStep:new(self, self.passBarrierIn, "Talk to Delrith.")
    :addStep(self.needsVialOfBlood, self.fillVial)
    :addStep(self.inDemonCamp, self.talkToDelrith)
  self.fightAgrith = ConditionalStep:new(self, self.passBarrierIn, "Defeat Agrith Naar.")
    :addStep(Logic.AND(self.inDemonCamp, self.confirmOpen, self.bossShortcut), self.confirmSkip)
    :addStep(Logic.AND(self.inDemonCamp, self.confirmOpen), self.confirmFight)
    :addStep(self.minionsUp, self.killMinions)
    :addStep(self.inDemonCamp, self.attackAgrith)
  self.finishUp = ConditionalStep:new(self, self.returnToAris, "Return to Aris."):addStep(self.inDemonCamp, self.passBarrierOut)
end

function DoDDemonSlayer:loadSteps()
  local insideNewVarrock = ConditionalStep:gated(self, Logic.NOT(self.inDimension), self.enterNewVarrock)
  local steps = {}
  steps[0] = insideNewVarrock(self.startQuest)
  steps[5] = insideNewVarrock(self.startQuest)
  steps[10] = insideNewVarrock(self.talkToPrysin)
  steps[15] = insideNewVarrock(self.findKey)
  steps[20] = insideNewVarrock(self.goToTrapdoor)
  steps[25] = insideNewVarrock(self.tryTheSword)
  steps[30] = insideNewVarrock(self.goToAris)
  steps[35] = insideNewVarrock(self.threeSpirits)
  steps[40] = insideNewVarrock(self.claimSilverlight)
  steps[45] = insideNewVarrock(self.getPastEvilDave)
  steps[50] = insideNewVarrock(self.summonDelrith)
  steps[55] = insideNewVarrock(self.summonDelrith)
  steps[57] = insideNewVarrock(self.summonDelrith)
  steps[60] = insideNewVarrock(self.fightAgrith)
  steps[65] = insideNewVarrock(self.finishUp)

  return steps
end

function DoDDemonSlayer:getCombatRequirements()
  return {
    Combat:new("Animated book", animatedBook, 32),
    Combat:new("Lesser demons", lesserDemon, 60),
    Combat:new("Agrith Naar", agrith, 63),
  }
end

function DoDDemonSlayer:getRequiredItems() return self.itemReqs end

function DoDDemonSlayer:getRecommendedItems() return self.itemRecs end

function DoDDemonSlayer:getSections()
  return {
    Section:new("Getting started", {
      self.enterNewVarrock,
      self.startQuest,
      self.talkToPrysin,
      self.findKey,
      self.goToTrapdoor,
      self.tryTheSword,
      self.goToAris,
    }),
    Section:new("Spirit of Faith", { self.searchTombstones, self.stepEast, self.talkToSpiritOfFaith }),
    Section:new("Spirit of the Body", {
      self.pickTomato,
      self.pickCabbage,
      self.talkToHarlow,
      self.buyBeer,
      self.searchKennel,
      self.makeSobrietyPotion,
      self.spikeBeer,
      self.giveHarlowBeer,
      self.talkToSpiritOfTheBody,
    }),
    Section:new("Spirit of the Mind", { self.fillVial, self.searchBookcase, self.killBook, self.talkToSpiritOfTheMind }),
    Section:new("Evil Dave", {
      self.claimSilverlight,
      self.leaveCryptWithSilverlight,
      self.buyRobes,
      self.pickMushroom,
      self.dyeSilverlight,
      self.equipOutfit,
      self.talkToEvilDave,
    }),
    Section:new("Finishing up - Boss Fight", { self.summonDelrith, self.fightAgrith, self.finishUp }),
  }
end

function DoDDemonSlayer:getRewards()
  return {
    Reward:new("First time:"),
    Reward:questPoints(3),
    Reward:experience(SkillType.CRAFTING, 5000),
    Reward:experience(SkillType.MAGIC, 5000),
    Reward:item("Darklight", 1, id.Obj.Q200_DARKLIGHT),
    Reward:item("Zemomarks", 300, id.Obj.Q200_ZEMOMARK),
    Reward:new("On repeats:"),
    Reward:item("Darklight", 1, id.Obj.Q200_DARKLIGHT),
    Reward:item("Zemomarks", 300, id.Obj.Q200_ZEMOMARK),
  }
end

function DoDDemonSlayer:getReplayAction() return "Next subquest: Defender of Varrock" end

function DoDDemonSlayer:startReplay() UI.onSelectHelper("quest", "Dimension of Disaster: Defender of Varrock") end

return DoDDemonSlayer
