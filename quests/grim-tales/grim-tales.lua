local CombatRequirement = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local SYLAS = wp(2912, 3379, 0)
local MIAZRQA = wp(2968, 3473, 0)
local MOUND = wp(2911, 3375, 0)
local PIANO = wp(2773, 9753, 0)
local WINDOW = wp(2968, 3467, 2)
local WALL = wp(2971, 3462, 0)
local PIPE = wp(2966, 3465, 0)
local GATE = { id.Loc.SHOCKGATEL, id.Loc.SHOCKGATER }

---@class GrimTales: QuestHelper
local GrimTales = QuestHelper:new("Grim Tales", "GRIM_TALES")

local function area(x, z, x2, z2, level) return ZoneRequirement:new(Coords.Zone:new(wp(x, z, level), wp(x2, z2, level))) end

local function item(name, ids, count) return ItemRequirement:new(name, ids, count):setHighlightInInventory(true) end

function GrimTales:setupRequirements()
  self.water = item("Vial of water", id.Obj.VIAL_WATER, 2)
  self.herb = item("Clean tarromin", id.Obj.TARROMIN, 2)
  self.gloves = item("Leather gloves", id.Obj.LEATHER_GLOVES):includeWorn():setObtainableDuringQuest(true)
  self.wearingGloves = ItemRequirement:new("Leather gloves", id.Obj.LEATHER_GLOVES):equipped()
  self.dibber = ItemRequirement:new("Seed dibber", id.Obj.DIBBER):includeToolBelt("TOOLBELT_DIBBER")
  self.can = item("Watering can with water (in backpack)", {
    id.Obj.WATERING_CAN_8,
    id.Obj.WATERING_CAN_7,
    id.Obj.WATERING_CAN_6,
    id.Obj.WATERING_CAN_5,
    id.Obj.WATERING_CAN_4,
    id.Obj.WATERING_CAN_3,
    id.Obj.WATERING_CAN_2,
    id.Obj.WATERING_CAN_1,
    id.Obj.FT3_WATERING_CAN,
  }):setTooltip("The magic watering can works too, but not from the tool belt.")
  self.canOnBelt = VarRequirement:new("TOOLBELT_FAIRY_WATERING_CAN", 1)
  self.hatchet = ItemRequirement:category("Hatchet", id.Category.WEAPON_AXE)
    :addAlternates(id.Obj.FIREDUP_ADZE, id.Obj.FIREDUP_ADZE_AUGMENTED)
    :includeWorn()
    :includeToolBelt("TOOLBELT_HATCHET")
  self.gear = Requirement:new("Combat gear and food"):setGearPreference("combat")
  self.feather = ItemRequirement:new("Griffin feather", id.Obj.GRIM_GRIFFIN_FEATHER)
  self.key = item("House key", id.Obj.WITCHES_DOORKEY)
  self.music = item("Music sheet", id.Obj.GRIM_MUSICSHEET)
  self.unf = item("Tarromin potion (unf)", id.Obj.TARROMINVIAL)
  self.root = ItemRequirement:new("Shrunk ogleroot", id.Obj.GRIM_TURNIP)
  self.potion = item("Shrink-me-quick", id.Obj.GRIM_SHRINKING_POTION)
  self.bothPotions = item("Shrink-me-quick", id.Obj.GRIM_SHRINKING_POTION, 2)
  self.pendant = ItemRequirement:new("Miazrqa's pendant", id.Obj.GRIM_PENDANT)
  self.helmet = ItemRequirement:new("Rupert's helmet", id.Obj.GRIM_HELMET)
  self.beans = item("Magic beans", id.Obj.GRIM_BEANS)
  self.goblin = ItemRequirement:new("Golden goblin", id.Obj.GRIM_GOLDEN_GOBLIN)
  self.goblinSlot = FreeInventorySlotRequirement:new(1):hideConditioned(Logic.OR(self.goblin, VarRequirement:new("GRIM_QUEST", 40, ">=")))
  self.sphere = item("Goblin village sphere", id.Obj.SLICE_TELEPORT_ARTIFACT):setTooltip("A Bandosian token also works.")
  self.faladorTele = item("Falador teleport", id.Obj.POH_TABLET_FALADORTELEPORT)
  self.house = area(2893, 3366, 2899, 3376, 0)
  self.cellar = area(2762, 9753, 2776, 9760, 0)
  self.behindGate = area(2762, 9753, 2770, 9760, 0)
  self.courtyard = area(2966, 3460, 2970, 3464, 0)
  self.tower = area(2966, 3465, 2972, 3473, 2)
  self.island = area(2130, 5518, 2156, 5547, 3)
end

local function flag(name) return VarRequirement:new(name, 1) end
local function dwarf(stage) return VarRequirement:new("GRIM_DWARFQUEST", stage, ">=") end

function GrimTales:makeTowerSteps()
  self.wall = LocStep:new(
    self,
    "Climb over the crumbling wall south-east of the tower, between the Falador lodestone and Goblin Village.",
    id.Loc.GRIM_WATCHTOWER_COURTYARD_WALL_JUMP,
    WALL
  )
    :addTele(Lodestones.Falador)
    :addRecommended(self.sphere)
  self.pipe = LocStep:new(self, "Talk into the drainpipe.", id.Loc.GRIM_WATCHTOWER_03_PIPE, PIPE)
  self.pipeAgain = LocStep:new(self, "Talk into the pipe again and ask Rupert for a way up.", id.Loc.GRIM_WATCHTOWER_03_PIPE, PIPE)
    :addDialogStep("I could try and climb up")
    :addDialogStep("Is there anything up there that can help?")
  self.beard = LocStep:parent(self, "Climb up Rupert's beard.", id.Loc.GRIM_WATCHTOWER_BEARD_BOTTOM_MULTI, wp(2968, 3464, 0))
  self.rupert = LocStep:parent(self, "Talk to Rupert in the window.", id.Loc.GRIM_WATCHTOWER_SOUTH_WINDOW_MULTI, WINDOW)
  self.descend = LocStep:parent(self, "Right-click Rupert and climb down.", id.Loc.GRIM_WATCHTOWER_SOUTH_WINDOW_MULTI, WINDOW)
    :setRightClick(true)
  self.out = LocStep:new(self, "Climb back over the crumbling wall.", id.Loc.GRIM_WATCHTOWER_COURTYARD_WALL_JUMP, WALL)
  self.princess = NpcStep:new(self, "Talk to Miazrqa north of the tower and ask for the house key.", id.NPC.GRIM_MIAZRQA, MIAZRQA)
    :addDialogStep("Your second-cousin, twice removed?")
    :addDialogStep("I need a key for the house.")
    :addDialogStep("I should be off, I think.")
  local inside =
    ConditionalStep:new(self, self.pipe):addStep(dwarf(15), self.out):addStep(dwarf(10), self.beard):addStep(dwarf(5), self.pipeAgain)
  return ConditionalStep:new(self, self.wall)
    :addStep(Logic.AND(self.tower, dwarf(15)), self.descend)
    :addStep(self.tower, self.rupert)
    :addStep(self.courtyard, inside)
    :addStep(dwarf(15), self.princess)
end

function GrimTales:makePianoSteps()
  self.play = LocStep:parent(self, "Play the piano. Use upper E F E D C, then lower A E G A.", id.Loc.GRIM_GRANDPIANO, PIANO)
  self.search = LocStep:parent(
    self,
    "Leave four slots free. Close the keyboard, right-click Search the piano and read the recipe.",
    id.Loc.GRIM_GRANDPIANO,
    PIANO
  ):setRightClick(true)
  local keys = {
    { "upper E", id.Component.GRIM_PIANO__UE },
    { "upper F", id.Component.GRIM_PIANO__UF },
    { "upper E", id.Component.GRIM_PIANO__UE },
    { "upper D", id.Component.GRIM_PIANO__UD },
    { "upper C", id.Component.GRIM_PIANO__UC },
    { "lower A", id.Component.GRIM_PIANO__LA },
    { "lower E", id.Component.GRIM_PIANO__LE },
    { "lower G", id.Component.GRIM_PIANO__LG },
    { "lower A", id.Component.GRIM_PIANO__LA },
  }
  local notes = ConditionalStep:new(self, self.play)
  for index, note in ipairs(keys) do
    local step = WidgetStep:new(self, "Play " .. note[1] .. " (" .. index .. "/9). Upper E F E D C, then lower A E G A.", note[2])
    notes:addStep(VarRequirement:new("GRIM_PIANOTRACK", index - 1, "=="), step)
    self.play:addSubSteps(step)
  end
  self.crates = LocStep:new(
    self,
    "Search the crates by the piano until you find leather gloves.",
    { id.Loc.GRIM_2017_WITCH_BASEMENT_CRATE_01, id.Loc.GRIM_2017_WITCH_BASEMENT_CRATE_02 },
    wp(2773, 9755, 0)
  ):allowMultipleHighlights(true)
  self.equip = DetailedStep:new(self, "Wear the leather gloves before touching the electrified gate.", nil, self.gloves)
  self.gate = LocStep:new(self, "Open the gate with your gloves on.", GATE, wp(2770, 9756, 0), self.wearingGloves)
  self.stand = LocStep:parent(self, "Search the music stand.", id.Loc.GRIM_MUSIC_STAND_MULTI, wp(2768, 9758, 0))
  self.back = LocStep:new(
    self,
    "Read the music sheet and go back through the gate wearing leather gloves.",
    GATE,
    wp(2770, 9756, 0),
    self.music,
    self.wearingGloves
  )
  local sheet = Logic.OR(self.music, flag("GRIM_MUSICSHEET_FOUND"))
  return ConditionalStep:new(self, self.crates)
    :addStep(flag("GRIM_PIANO_USED"), self.search)
    :addStep(WidgetRequirement:new("static", id.Component.GRIM_PIANO__UE, true, false), notes)
    :addStep(Logic.AND(self.behindGate, self.gloves, Logic.NOT(self.wearingGloves)), self.equip)
    :addStep(Logic.AND(sheet, self.behindGate), self.back)
    :addStep(sheet, self.play)
    :addStep(self.behindGate, self.stand)
    :addStep(self.wearingGloves, self.gate)
    :addStep(self.gloves, self.equip)
end

function GrimTales:makeHouseSteps()
  self.plant =
    LocStep:new(self, "Look under the potted plant by the witch's front door for a spare house key.", id.Loc.WITCHPOT, wp(2892, 3374, 0))
  self.enter = LocStep:new(self, "Enter the witch's house south of Sylas.", id.Loc.WITCHHOUSEDOOR, wp(2893, 3373, 0), self.key)
  self.down = LocStep:new(self, "Go down the stairs in the north-east corner.", id.Loc.GRIM_WITCH_LADDER_DOWN, wp(2899, 3375, 0))
  self.up = LocStep:new(self, "Return upstairs to the witch's house.", id.Loc.GRIM_WITCH_LADDER_UP, wp(2774, 9759, 0))
  self.mix = DetailedStep:new(
    self,
    "Mix clean tarromin with a vial of water for each missing potion.",
    nil,
    item("Clean tarromin", id.Obj.TARROMIN),
    item("Vial of water", id.Obj.VIAL_WATER)
  )
  self.finishMix = DetailedStep:new(
    self,
    "Click each unfinished tarromin potion to add a shrunk ogleroot. Save one shrink-me-quick for the beanstalk.",
    nil,
    self.unf,
    self.root
  )
  self.moreRoots = LocStep:new(
    self,
    "Retrieve any banked potions or roots. For more roots, enter the manhole outside the house and search the pile or kill an Experiment No.2.",
    id.Loc.GRIM_MANHOLE,
    wp(2891, 3369, 0)
  )
  self.finishMix:addSubSteps(self.moreRoots)
  self.drink = DetailedStep:new(
    self,
    "Stand beside the witch glyph by the mouse hole in the south room. Drink one potion and save the other.",
    wp(2895, 3366, 0),
    self.potion
  )
  self.withdrawPotions = DetailedStep:new(self, "Withdraw your banked shrink-me-quick potions. Bring two to the witch's house.")
  self.mix:addSubSteps(self.withdrawPotions)
  local brew = ConditionalStep:new(self, self.mix)
    :addStep(Logic.AND(Logic.NOT(self.root), self.cellar), self.up)
    :addStep(Logic.NOT(self.root), self.moreRoots)
    :addStep(self.unf, self.finishMix)
  local cellar = self:makePianoSteps()
  return ConditionalStep:new(self, self.plant)
    :addStep(Logic.AND(self.bothPotions, self.cellar), self.up)
    :addStep(Logic.AND(self.bothPotions, self.house), self.drink)
    :addStep(Logic.AND(Logic.NOT(self.bothPotions), self.bothPotions:copy():alsoCheckBank()), self.withdrawPotions)
    :addStep(Logic.AND(Logic.NOT(self.bothPotions), Logic.OR(self.root, flag("GRIM_HEAD_FOUND"), self.potion)), brew)
    :addStep(self.cellar, cellar)
    :addStep(self.house, self.down)
    :addStep(self.key, self.enter)
end

function GrimTales:makeMouseSteps()
  local function nails(text, x, z, level, down)
    local point = wp(x, z, level)
    local loc = down and id.Loc.GRIM_MOUSE_HOLE_WALL_CLIMB_DOWN or id.Loc.GRIM_MOUSE_HOLE_WALL_CLIMB_UP
    return LocStep:new(self, text, loc, point):addCoords(point)
  end
  local function addSideRooms(route, row)
    local up = nails("Climb back up to the long corridor.", 2268, 5515, 0)
    local down = nails("Climb back down to the long corridor.", 2277, 5551, 2, true)
    row:addSubSteps(up, down)
    return route:addStep(area(2263, 5515, 2276, 5519, 0), up):addStep(area(2276, 5549, 2285, 5560, 2), down)
  end
  local corridor = area(2262, 5514, 2285, 5556, 1)
  local southRoom = area(2263, 5514, 2277, 5520, 2)
  local southLedge = area(2263, 5513, 2285, 5532, 3)
  local eastRoom = area(2276, 5524, 2285, 5545, 2)
  local pendantRoom = area(2276, 5539, 2285, 5557, 3)
  self.first = nails("Run north past the mice. Climb the nails on the east wall. Avoid the exit grates.", 2282, 5543, 0)
  self.second = nails("Go south-west and climb up the nails on the north wall.", 2268, 5520, 1)
  self.third = nails("Climb up the nails on the south wall.", 2270, 5515, 2)
  self.fourth = nails("Go north-east and climb down the nails on the east wall.", 2283, 5530, 3, true)
  self.fifth = nails("Head north and climb up the nails on the east wall.", 2284, 5542, 2)
  self.takePendant =
    LocStep:parent(self, "Take Miazrqa's pendant at the end of the corridor.", id.Loc.GRIM_PENDANT_MULTI, wp(2279, 5555, 3))
  local mouseHole = {}
  for level = 0, 3 do
    mouseHole[#mouseHole + 1] = Coords.Zone:new(wp(2262, 5513, level), wp(2286, 5560, level))
  end
  self.hide = DetailedStep:new(self, "Stand behind the rock, where the mice can't reach you.", wp(2279, 5556, 3))
  self.teleport = DetailedStep:new(self, "Teleport out of the mouse hole. Keep the pendant in your backpack.", MIAZRQA)
    :hideArrow()
    :addTele()
    :addRecommended(self.sphere, self.faladorTele)
  local wayBack = {
    nails("Go back the way you came. Climb down the nails on the east wall.", 2284, 5542, 3, true),
    nails("Go south and climb up the nails on the east wall.", 2283, 5530, 2),
    nails("Go south-west and climb down the nails on the south wall.", 2270, 5515, 3, true),
    nails("Climb down the nails on the north wall.", 2268, 5520, 2, true),
    nails("Go north-east and climb down the nails on the east wall.", 2282, 5543, 1, true),
    LocStep:new(self, "Go south and leave through the mouse hole on the west wall.", id.Loc.GRIM_MOUSE_HOLE_MID, wp(2275, 5528, 0)),
  }
  self.teleport:addSubSteps(self.hide, table.unpack(wayBack))
  local canTeleport = Logic.OR(
    self.sphere,
    self.faladorTele,
    VarRequirement:new("THAS_ACTIVE_FALADOR", 1),
    VarRequirement:new("THAS_ACTIVE_TAVERLEY", 1),
    VarRequirement:new("THAS_ACTIVE_BURTHORPE", 1)
  )
  local leave = ConditionalStep:new(self, wayBack[6])
    :addStep(Logic.AND(canTeleport, pendantRoom, Logic.NOT(area(2279, 5556, 2280, 5556, 3))), self.hide)
    :addStep(canTeleport, self.teleport)
    :addStep(pendantRoom, wayBack[1])
    :addStep(eastRoom, wayBack[2])
    :addStep(southLedge, wayBack[3])
    :addStep(southRoom, wayBack[4])
    :addStep(corridor, wayBack[5])
  addSideRooms(leave, self.teleport)
  self.givePendant = NpcStep:new(
    self,
    "Talk to Miazrqa north of Rupert's tower by Goblin Village. Keep the pendant in your backpack.",
    id.NPC.GRIM_MIAZRQA,
    MIAZRQA,
    self.pendant
  )
  self.release = NpcStep:new(self, "Finish talking to Miazrqa to release Rupert.", id.NPC.GRIM_MIAZRQA, MIAZRQA)
  self.getHelmet = NpcStep:new(
    self,
    "Talk to Rupert outside the tower for his helmet.",
    { id.NPC.GRIM_RUPERT, id.NPC.GRIM_RUPERT_VISIBLE },
    wp(2968, 3475, 0)
  )
  self.withdrawPendant = DetailedStep:new(self, "Withdraw Miazrqa's pendant from your bank before returning to the tower.")
  self.givePendant:addSubSteps(self.withdrawPendant)
  local route = ConditionalStep:new(self, self:makeHouseSteps())
    :addStep(flag("GRIM_DWARF_VIS"), self.getHelmet)
    :addStep(Logic.AND(self.pendant, ZoneRequirement:new(mouseHole)), leave)
    :addStep(self.pendant, self.givePendant)
    :addStep(self.pendant:copy():alsoCheckBank(), self.withdrawPendant)
    :addStep(Logic.AND(dwarf(25), Logic.NOT(self.pendant)), self.release)
    :addStep(flag("GRIM_HAVE_PENDANT"), self.givePendant)
    :addStep(pendantRoom, self.takePendant)
    :addStep(eastRoom, self.fifth)
    :addStep(southLedge, self.fourth)
    :addStep(southRoom, self.third)
    :addStep(corridor, self.second)
    :addStep(area(2274, 5521, 2286, 5557, 0), self.first)
  return addSideRooms(route, self.second)
end

function GrimTales:setupSteps()
  self.startSylas = NpcStep:new(self, "Talk to Sylas just north of the witch's house in Taverley.", id.NPC.GRIM_SYLAS, SYLAS)
    :addDialogStep("Accept Quest")
  self.story = NpcStep:new(
    self,
    "Take the east path up White Wolf Mountain near Burthorpe mine. Tell Grimgnash a gruesome story.",
    { id.NPC.GRIM_GRIMGNASH, id.NPC.GRIM_GRIMGNASH_AWAKE },
    wp(2867, 3495, 0)
  )
    :addDialogStep("I heard you were a great and mighty Griffin!")
    :addDialogStep("graveyard filled with undead")
    :addDialogStep("There lived a skeleton named Skullrot.")
    :addDialogStep("Skullrot was insane!")
    :addDialogStep("Skullrot hungrily grabbed the gnome's hair.")
    :addDialogStep("Started to strangle the poor gnome.")
    :addDialogStep("He saw some bones lying in the corner.")
    :addTele()
  self.takeFeather =
    LocStep:new(self, "Take a feather from the pile beside the sleeping griffin.", id.Loc.GRIM_FEATHER_PILE, wp(2867, 3495, 0))
  self.giveFeather = NpcStep:new(self, "Bring the feather to Sylas.", id.NPC.GRIM_SYLAS, SYLAS, self.feather):addTele(Lodestones.Taverley)
  self.giveHelmet = NpcStep:new(self, "Give Rupert's helmet to Sylas.", id.NPC.GRIM_SYLAS, SYLAS, self.helmet)
  self.getBeans = NpcStep:new(self, "Finish talking to Sylas to get the magic beans.", id.NPC.GRIM_SYLAS, SYLAS)
  local helmet = ConditionalStep:new(self, self:makeTowerSteps())
    :addStep(flag("GRIM_GIVEN_HELMET"), self.getBeans)
    :addStep(self.helmet, self.giveHelmet)
    :addStep(dwarf(20), self:makeMouseSteps())
  self.collect = ConditionalStep:new(self, self.story)
    :addStep(flag("GRIM_GIVEN_FEATHER"), helmet)
    :addStep(self.feather, self.giveFeather)
    :addStep(flag("GRIM_GRIFFIN_ASLEEP"), self.takeFeather)

  local needsDibber = Logic.AND(self.beans, Logic.NOT(self.dibber), VarRequirement:new("GRIM_STALK_STATE", 0))
  self.getDibber = DetailedStep:new(self, "Bring a seed dibber from your bank or a farming shop. The tool belt works.", nil, self.dibber)
    :setVisibleWhen(needsDibber)
  self.sow =
    LocStep
      :parent(self, "Use the magic beans on the earth mound beside Sylas.", id.Loc.GRIM_BEANSTALK_MULTI, MOUND, self.beans, self.dibber)
      :addIcon(id.Obj.GRIM_BEANS)
  self.waterBeans =
    LocStep:parent(self, "Use a filled watering can from your backpack on the bean mound.", id.Loc.GRIM_BEANSTALK_MULTI, MOUND, self.can)
      :addIcon(id.Obj.WATERING_CAN_8)
  local needsCan = Logic.AND(flag("GRIM_STALK_STATE"), Logic.NOT(self.can))
  self.getCan = DetailedStep
    :new(
      self,
      "Bring a filled watering can in your backpack. Check the tool leprechaun at Taverley's tree patch or buy a can at a farming shop and fill it.",
      nil,
      self.can
    )
    :setVisibleWhen(needsCan)
  self.takeCan =
    DetailedStep:new(self, "Remove the magic watering can from your tool belt. It has to be in your backpack here.", nil, self.can)
  self.getCan:addSubSteps(self.takeCan)
  self.grow = ConditionalStep:new(self, self.getBeans)
    :addStep(Logic.AND(needsCan, self.canOnBelt), self.takeCan)
    :addStep(needsCan, self.getCan)
    :addStep(flag("GRIM_STALK_STATE"), self.waterBeans)
    :addStep(needsDibber, self.getDibber)
    :addStep(self.beans, self.sow)
  self.climb = LocStep:parent(
    self,
    "Bank pets and summoning pouches, dismiss followers and climb the beanstalk ready for combat.",
    id.Loc.GRIM_BEANSTALK_MULTI,
    MOUND,
    self.goblinSlot
  )
  self.fight = NpcStep:new(self, "Defeat Glod. Leaving the island or dying during the fight can make him stronger.", id.NPC.GRIM_GLOD)
  self.loot = ObjStep:new(self, "Make room and pick up the golden goblin dropped by Glod.", id.Obj.GRIM_GOLDEN_GOBLIN, nil, self.goblinSlot)
  self.leave =
    LocStep:new(self, "Climb down the beanstalk on the south side of the island.", id.Loc.GRIM_BEANSTALK_TOP_TOP, wp(2139, 5518, 3))
  self.deliver = NpcStep:new(self, "Give the golden goblin to Sylas.", id.NPC.GRIM_SYLAS, SYLAS, self.goblin)
  self.withdrawGoblin = DetailedStep:new(self, "Withdraw the golden goblin from your bank and return to Sylas.")
  self.deliver:addSubSteps(self.withdrawGoblin)
  self.battle = ConditionalStep:new(self, self.climb)
    :addStep(Logic.AND(self.island, self.goblin), self.leave)
    :addStep(self.goblin, self.deliver)
    :addStep(self.goblin:copy():alsoCheckBank(), self.withdrawGoblin)
    :addStep(Logic.AND(self.island, flag("GRIM_GIANT_DEAD")), self.loot)
    :addStep(self.island, self.fight)
  self.shrink = LocStep:parent(
    self,
    "Right-click Use the remaining shrink-me-quick on the beanstalk.",
    id.Loc.GRIM_BEANSTALK_MULTI,
    MOUND,
    item("Shrink-me-quick", id.Obj.GRIM_SHRINKING_POTION):setRightClick(true)
  )
  local shrunk = VarRequirement:new("GRIM_STALK_STATE", 3)
  local needsHatchet = Logic.AND(shrunk, Logic.NOT(self.hatchet))
  self.getHatchet = DetailedStep
    :new(self, "Fetch a hatchet from the bank or buy a bronze hatchet from Bob in Lumbridge.", nil, self.hatchet)
    :setVisibleWhen(needsHatchet)
  self.chop = LocStep:parent(self, "Chop down the shrunken beanstalk.", id.Loc.GRIM_BEANSTALK_MULTI, MOUND, self.hatchet)
  self.withdrawPotion = DetailedStep:new(self, "Withdraw your spare shrink-me-quick from the bank for the beanstalk.")
  local moreRoots, mix, finishMix = self.moreRoots:copy(), self.mix:copy(), self.finishMix:copy()
  self.shrink:addSubSteps(self.withdrawPotion, moreRoots, mix, finishMix)
  self.removeStalk = ConditionalStep:new(self, moreRoots)
    :addStep(needsHatchet, self.getHatchet)
    :addStep(shrunk, self.chop)
    :addStep(self.potion, self.shrink)
    :addStep(self.potion:copy():alsoCheckBank(), self.withdrawPotion)
    :addStep(Logic.AND(self.root, self.unf), finishMix)
    :addStep(self.root, mix)
  self.finish = NpcStep:new(self, "Talk to Sylas for your reward.", id.NPC.GRIM_SYLAS, SYLAS)
  self.done = DetailedStep:new(self, "Quest complete!")
  local brewed = Logic.OR(self.bothPotions, flag("GRIM_SMALL"), self.pendant, dwarf(25))
  self.waterToMix = self.water:copy():hideConditioned(brewed)
  self.herbToMix = self.herb:copy():hideConditioned(brewed)
  self.dibberToSow = self.dibber:copy():hideConditioned(VarRequirement:new("GRIM_STALK_STATE", 1, ">="))
  self.canToWater = self.can:copy():hideConditioned(VarRequirement:new("GRIM_QUEST", 30, ">="))
  self.potionToShrink = self.potion:copy():hideConditioned(VarRequirement:new("GRIM_STALK_STATE", 3))
end

function GrimTales:loadSteps()
  return {
    [0] = self.startSylas,
    [1] = self.startSylas,
    [2] = self.startSylas,
    [3] = self.startSylas,
    [4] = self.startSylas,
    [10] = self.collect,
    [12] = self.getBeans,
    [15] = self.getBeans,
    [16] = self.getBeans,
    [17] = self.getBeans,
    [19] = self.getBeans,
    [20] = self.grow,
    [30] = self.battle,
    [40] = self.removeStalk,
    [50] = self.finish,
    [60] = self.done,
  }
end

function GrimTales:getRequiredItems() return { self.water, self.herb, self.gloves, self.dibber, self.can, self.hatchet } end
function GrimTales:getRecommendedItems()
  return {
    self.sphere:copy():setQuantity(2),
    self.faladorTele,
    Requirement:new("Taverley and Falador lodestones or chipped house tablets"),
    self.gear,
  }
end
function GrimTales:getSkillRequirements()
  return {
    SkillRequirement:new(SkillType.AGILITY, 59),
    SkillRequirement:new(SkillType.FARMING, 45),
    SkillRequirement:new(SkillType.HERBLORE, 52),
    SkillRequirement:new(SkillType.THIEVING, 58),
    SkillRequirement:new(SkillType.WOODCUTTING, 71),
  }
end
function GrimTales:getCombatRequirements() return { CombatRequirement:new("Glod", id.NPC.GRIM_GLOD, 68) } end

function GrimTales:getSections()
  return {
    Section:new("Starting Out", { self.startSylas }),
    Section:new("Grimgnash", { self.story, self.takeFeather, self.giveFeather }),
    Section:new(
      "Rupert",
      { self.wall, self.pipe, self.pipeAgain, self.beard, self.rupert, self.descend, self.out, self.princess },
      nil,
      { self.sphere }
    ),
    Section:new("The pendant", {
      self.plant,
      self.enter,
      self.down,
      self.crates,
      self.equip,
      self.gate,
      self.stand,
      self.back,
      self.play,
      self.search,
      self.mix,
      self.finishMix,
      self.up,
      self.drink,
      self.first,
      self.second,
      self.third,
      self.fourth,
      self.fifth,
      self.takePendant,
      self.teleport,
      self.givePendant,
      self.release,
      self.getHelmet,
    }, {
      self.waterToMix,
      self.herbToMix,
      self.gloves,
    }, { self.gear, self.sphere, self.faladorTele }),
    Section:new("The beanstalk", {
      self.giveHelmet,
      self.getBeans,
      self.getDibber,
      self.sow,
      self.getCan,
      self.waterBeans,
      self.climb,
      self.fight,
      self.loot,
      self.leave,
      self.deliver,
      self.shrink,
      self.getHatchet,
      self.chop,
      self.finish,
      self.done,
    }, {
      self.dibberToSow,
      self.canToWater,
      self.potionToShrink,
      self.hatchet,
      self.goblinSlot,
    }, { self.gear }),
  }
end

function GrimTales:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.FARMING, 4000),
    Reward:experience(SkillType.HERBLORE, 5000),
    Reward:experience(SkillType.WOODCUTTING, 14000),
    Reward:experience(SkillType.AGILITY, 6000),
    Reward:experience(SkillType.THIEVING, 6000),
    Reward:experience(SkillType.HITPOINTS, 5000),
    Reward:item("Dwarven helmet", 1, id.Obj.GRIM_WEAR_HELMET),
  }
end

return GrimTales
