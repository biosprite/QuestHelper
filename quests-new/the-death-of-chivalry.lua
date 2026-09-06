local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local IfaceWalk = require("src/render/ifacewalk")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local SIR_OWEN = wp(3051, 3502, 0)
local SARADOMIN = wp(3051, 3505, 0)
local ARMOUR_STAND = wp(3047, 3499, 0)
local PORTCULLIS = wp(3022, 3538, 0)
local YORK = wp(3022, 3558, 0)
local NORTH_WEST_STAIRS = wp(2998, 3576, 0)
local MARIUS = wp(3022, 3546, 1)
local SOUTH_EAST_STAIRS = wp(3030, 3535, 1)
local GRAVES = wp(3022, 3553, 2)
local ATTIC_LADDER = wp(3030, 3576, 2)
local WARDROBE = wp(3026, 3574, 3)
local CANDLE_BOX = wp(3027, 3571, 3)
local CHALK_SHELF = wp(3026, 3576, 3)
local LECTERN = wp(3029, 3576, 3)
local CIRCLE = wp(3032, 3578, 3)
local NORTH_WEST_CANDLE = wp(3032, 3581, 3)
local NORTH_EAST_CANDLE = wp(3035, 3581, 3)
local SOUTH_EAST_CANDLE = wp(3035, 3578, 3)
local PORTAL = wp(3033, 3579, 3)
local CAMPSITE = wp(99, 925, 0)
local CAGE = wp(101, 932, 0)
local BESIDE_THE_CAGE = wp(101, 930, 0)
local SUPPLY_CRATE = wp(96, 923, 0)
local CRYPT_DOORWAY = wp(117, 926, 0)
local BONE_PILE = wp(156, 925, 0)
local CRYPT_PORTCULLIS = wp(159, 911, 0)
local FERN = wp(150, 895, 0)
local WAND = wp(96, 840, 0)
local DAWNS_ARENA = wp(160, 933, 0)

local OWENS = { id.NPC.SIGHERO_OWEN_CASUAL_APPEARANCE, id.NPC.OWEN1_OWEN_MONASTERY_MULTI, id.NPC.OWEN1_OWEN_UNARMED }
local SARADOMINS = { id.NPC.MAH5_SARADOMIN, id.NPC.OWEN1_SARADOMIN_MULTI, id.NPC.OWEN1_SARADOMIN_TALL, id.NPC.OWEN1_SARADOMIN_SMALL }
local YORKS =
  { id.NPC.OWEN1_BKF_BLACK_KNIGHT_AIDE_CHILD, id.NPC.OWEN1_BKF_BLACK_KNIGHT_AIDE_1A, id.NPC.OWEN1_BKF_BLACK_KNIGHT_AIDE_INACTIVE }
local MARIUSES = { id.NPC.OWEN1_BKF_ZAMORAK_PRIEST_CHILD, id.NPC.OWEN1_BKF_ZAMORAK_PRIEST, id.NPC.OWEN1_BKF_ZAMORAK_PRIEST_INACTIVE }
local GRAVESES = { id.NPC.OWEN1_BKF_ELITE_BLACK_KNIGHT_AIDE_AWAKE, id.NPC.OWEN1_BKF_ELITE_BLACK_KNIGHT_AIDE_1A }
local GRAVES_OUT_COLD = { id.NPC.OWEN1_BKF_ELITE_BLACK_KNIGHT_AIDE_UNCONSCIOUS, id.NPC.OWEN1_BKF_ELITE_BLACK_KNIGHT_AIDE_1A }
local KNIGHTS = { id.NPC.OWEN1_CAMPSITE_BLACK_KNIGHT_1A, id.NPC.OWEN1_CAMPSITE_BLACK_KNIGHT_1B, id.NPC.OWEN1_CAMPSITE_BLACK_KNIGHT_1C }
local KNIGHT_CORPSES = { id.NPC.OWEN1_BLACK_KNIGHT_CORPSE_1A, id.NPC.OWEN1_BLACK_KNIGHT_CORPSE_1B, id.NPC.OWEN1_BLACK_KNIGHT_CORPSE_1C }
local DAMSEL = { id.NPC.OWEN1_DAWN_NUN, id.NPC.OWEN1_DAWN_DAMSEL, id.NPC.OWEN1_DAWN_CAGED }
local DAWN_WITH_THE_WAND =
  { id.NPC.OWEN1_DAWN_BOSS, id.NPC.OWEN1_DAWN_CAPTAIN_WAND, id.NPC.OWEN1_DAWN_CAPTAIN_WAND_NORTH, id.NPC.OWEN1_DAWN_CAPTAIN }
local DAWNS_BODY = { id.NPC.OWEN1_DAWN_CORPSE_WAND, id.NPC.OWEN1_DAWN_CORPSE }
local FERNS = { id.NPC.OWEN1_FERN, id.NPC.OWEN1_FERN_COMBAT, id.NPC.OWEN1_FERN_CHARGING }
local ZOMBIES = { id.NPC.OWEN1_ZOMBIE_BLACK_KNIGHT_1A, id.NPC.OWEN1_ZOMBIE_BLACK_KNIGHT_1B, id.NPC.OWEN1_OWEN_ZOMBIE }
local OWENS_BODY = id.NPC.OWEN1_OWEN_ZOMBIE_CORPSE
local SKELETONS =
  { id.NPC.OWEN1_SKELETON_WARRIOR_1A, id.NPC.OWEN1_SKELETON_WARRIOR_1B, id.NPC.OWEN1_SKELETON_ARCHER_1A, id.NPC.OWEN1_SKELETON_MAGE_1A }

local ARMOUR_STANDS = { id.Loc.OWEN1_ARMOUR_STAND_MULTI, id.Loc.OWEN1_ARMOUR_STAND_FULL }
local WARDROBES = { id.Loc.OWEN1_BKF_2013_RITUAL_DRESSER, id.Loc.OWEN1_BKF_2013_RITUAL_DRESSER_OPEN }
local LECTERNS = { id.Loc.OWEN1_BKF_2013_SPELLBOOK_LECTERN_MULTI, id.Loc.OWEN1_BKF_2013_SPELLBOOK_LECTERN_BOOK }
local CIRCLES = {
  id.Loc.OWEN1_BKF_2013_RITUAL_CIRCLE_MULTI,
  id.Loc.OWEN1_BKF_2013_RITUAL_CIRCLE_DEFAULT,
  id.Loc.OWEN1_BKF_2013_RITUAL_CIRCLE_WHITE_1,
  id.Loc.OWEN1_BKF_2013_RITUAL_CIRCLE_WHITE_2,
  id.Loc.OWEN1_BKF_2013_RITUAL_CIRCLE_WHITE_3,
  id.Loc.OWEN1_BKF_2013_RITUAL_CIRCLE_WHITE_4,
}
local CANDLE_STANDS = {
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_MELTED,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_UNLIT,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_LIT,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_MELTED_OFFSET,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_UNLIT_OFFSET,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_LIT_OFFSET,
}
local PORTALS =
  { id.Loc.OWEN1_BKF_2013_RITUAL_PORTAL_MULTI, id.Loc.OWEN1_BKF_2013_RITUAL_PORTAL_SPAWN, id.Loc.OWEN1_BKF_2013_RITUAL_PORTAL_ACTIVE }
local CRYPT_PORTCULLISES = { id.Loc.OWEN1_TOMB_WARDROOM_ENTER_CLOSED, id.Loc.OWEN1_TOMB_WARDROOM_ENTER }
local COFFINS = {
  id.Loc.OWEN1_TOMB_COFFIN_VAR1,
  id.Loc.OWEN1_TOMB_COFFIN_VAR3,
  id.Loc.OWEN1_TOMB_COFFIN_VAR4,
  id.Loc.OWEN1_TOMB_COFFIN_CABBAGE_CLOSED,
  id.Loc.OWEN1_TOMB_COFFIN_ARMOUR_CLOSED,
  id.Loc.OWEN1_TOMB_COFFIN_PRAYER_LAMP_CLOSED,
  id.Loc.OWEN1_TOMB_COFFIN_VAR1_INACTIVE,
  id.Loc.OWEN1_TOMB_COFFIN_VAR3_INACTIVE,
  id.Loc.OWEN1_TOMB_COFFIN_VAR4_INACTIVE,
  id.Loc.OWEN1_TOMB_COFFIN_CABBAGE_INACTIVE,
  id.Loc.OWEN1_TOMB_COFFIN_ARMOUR_INACTIVE,
  id.Loc.OWEN1_TOMB_COFFIN_PRAYER_LAMP_INACTIVE,
}
local WANDS = { id.Loc.OWEN1_WAND, id.Loc.OWEN1_WAND_BARRIER, id.Loc.OWEN1_PEDESTAL }

---@alias TilePair { loc: integer, at: CoordGrid[] }
---@type TilePair[]
local TILE_PAIRS = {
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_CENTAUR, at = { wp(94, 842, 0), wp(96, 838, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_LION, at = { wp(95, 842, 0), wp(98, 840, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_OWL, at = { wp(94, 839, 0), wp(96, 842, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_RABBIT, at = { wp(97, 842, 0), wp(98, 838, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_UNICORN, at = { wp(95, 838, 0), wp(98, 842, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_ICYENE, at = { wp(94, 838, 0), wp(94, 841, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_STAR, at = { wp(97, 838, 0), wp(98, 839, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_KNIGHT, at = { wp(94, 840, 0), wp(98, 841, 0) } },
}
local TILE_NAMES = { "centaur", "lion", "owl", "rabbit", "unicorn", "icyene", "star", "knight" }

local TILE_LOCS = {}
for _, pair in ipairs(TILE_PAIRS) do
  TILE_LOCS[pair.loc] = true
end

---@param helper Helper
---@return DetailedStep
local function matchTheTiles(helper)
  local s = DetailedStep:new(helper, "Match the eight pairs of tiles round the wand to lower the barrier.", WAND)
  local render = s.render
  s.pair = 1
  function s:faceUp()
    local up = {}
    for _, e in ipairs(LocList.Filter({ func = function(e) return TILE_LOCS[e.configID] == true and not e.isHidden end })) do
      up[e.coordGrid.x .. "," .. e.coordGrid.z] = true
    end
    return up
  end
  ---@return integer?, CoordGrid?
  function s:nextPair()
    local up, bothDown = self:faceUp(), nil
    for n, pair in ipairs(TILE_PAIRS) do
      local down = {}
      for _, tile in ipairs(pair.at) do
        local at = Coords.resolve(tile) or tile
        if not up[at.x .. "," .. at.z] then down[#down + 1] = tile end
      end
      if #down == 1 then return n, down[1] end
      if #down == 2 then bothDown = bothDown or n end
    end
    if bothDown then return bothDown, TILE_PAIRS[bothDown].at[1] end
    return nil
  end
  function s:render(overlay)
    local n, tile = self:nextPair()
    self.pair = n
    self.tileMarkers = n and TILE_PAIRS[n].at or {}
    self.coord = tile or WAND
    render(self, overlay)
  end
  function s:getActiveText()
    if self.pair == nil then return "Every pair is matched. Go to the wand." end
    return "Click the two " .. TILE_NAMES[self.pair] .. " tiles round the wand. Eight wrong guesses reset the puzzle."
  end
  return s
end

local function offerTheChoice(step)
  local render = step.render
  function step:offerTheChoice()
    IfaceWalk.walk(id.Interface.CHOICE_V2, function(comp)
      local text = comp.content
      if type(text) ~= "string" then return end
      local verb, an, option = text:match("^(%a+) (%a+) (%a+)")
      if an == nil or an:lower() ~= "an" or option:lower() ~= "option" then return end
      local your = an == "AN" and "YOUR" or an == "An" and "Your" or "your"
      pcall(function() comp.content = verb .. " <col=990000>" .. your .. "</col>" .. text:sub(#verb + #an + 2) end)
    end)
  end
  function step:render(overlay)
    self:offerTheChoice()
    render(self, overlay)
  end
  return step
end

---@param step LocStep
---@return LocStep
local function nearestCoffin(step)
  local resolve = step.resolve
  function step:resolve()
    local coffins = resolve(self)
    if coffins[1] == nil then return coffins end
    local me = Player.GetEntity().coordGrid
    local nearest, best
    for _, coffin in ipairs(coffins) do
      local c = coffin.coordGrid
      local d = math.max(math.abs(c.x - me.x), math.abs(c.z - me.z))
      if best == nil or d < best then
        nearest, best = coffin, d
      end
    end
    return { nearest }
  end
  return step
end

---@class TheDeathOfChivalry: QuestHelper
local TheDeathOfChivalry = QuestHelper:new("The Death of Chivalry", "OWEN1")

function TheDeathOfChivalry:setupZones()
  self.groundFloor = Zone:new(wp(2994, 3539, 0), wp(3040, 3585, 0))
  self.firstFloor = Zone:new(wp(2994, 3530, 1), wp(3040, 3585, 1))
  self.secondFloor = Zone:new(wp(2994, 3530, 2), wp(3040, 3585, 2))
  self.ritualChamber = Zone:new(wp(2994, 3530, 3), wp(3040, 3585, 3))
  self.crypt = Zone:new(wp(145, 912, 0), wp(172, 948, 0))
end

local function worn(name, item) return ItemRequirement:new(name, item):equipped() end

function TheDeathOfChivalry:setupRequirements()
  self.helm = worn("Black Knight captain's helm", id.Obj.OWEN1_CAPTAIN_BLACK_FULL_HELM)
  self.cuirass = worn("Black Knight captain's cuirass", id.Obj.OWEN1_CAPTAIN_BLACK_PLATEBODY)
  self.gown = worn("Black Knight captain's gown", id.Obj.OWEN1_CAPTAIN_BLACK_PLATELEGS)
  self.gauntlets = worn("Black Knight captain's gauntlets", id.Obj.OWEN1_CAPTAIN_BLACK_GLOVES)
  self.boots = worn("Black Knight captain's boots", id.Obj.OWEN1_CAPTAIN_BLACK_BOOTS)
  self.armourWorn = Logic.AND(self.helm, self.cuirass, self.gown, self.gauntlets, self.boots)
  self.letter = ItemRequirement:new("Letter from Lord Daquarius", id.Obj.OWEN1_LETTER)
  self.candles = ItemRequirement:new("Red candle", id.Obj.OWEN1_CANDLE, 3):setHighlightInInventory(true)
  self.chalk = ItemRequirement:new("Chalk", id.Obj.OWEN1_CHALK):setHighlightInInventory(true)
  self.grimoire = ItemRequirement:new("Grimoire", id.Obj.OWEN1_SPELLBOOK):setHighlightInInventory(true)
  self.cageKey = ItemRequirement:new("Cage door key", id.Obj.OWEN1_CAGEKEY):setHighlightInInventory(true)
  self.shield = ItemRequirement:new("Sir Owen Sonde's shield", id.Obj.OWEN1_SHIELD)

  self.itemReqs = {}

  self.inTheCrypt = ZoneRequirement:new(self.crypt, false, "In the crypt")
  self.onTheGroundFloor = ZoneRequirement:new(self.groundFloor, false, "On the fortress ground floor")
  self.onTheFirstFloor = ZoneRequirement:new(self.firstFloor, false, "On the fortress first floor")
  self.onTheSecondFloor = ZoneRequirement:new(self.secondFloor, false, "On the fortress second floor")
  self.inTheRitualChamber = ZoneRequirement:new(self.ritualChamber, false, "In the ritual chamber")

  self.saradominHasAppeared = VarRequirement:player("OWEN1_MANIFESTED", 1)
  self.armourTaken = VarRequirement:player("OWEN1_ARMOUR", 0)
  self.yorkSatisfied = VarRequirement:player("OWEN1_BKF_AIDE1", 2, ">=")
  self.mariusSatisfied = VarRequirement:player("OWEN1_BKF_AIDE2", 2, ">=")
  self.gravesDealtWith = VarRequirement:player("OWEN1_BKF_AIDE3", 1, ">=")
  self.grimoireTaken = VarRequirement:player("OWEN1_RITUAL_SPELLBOOK", 1)
  self.crateLooted = VarRequirement:player("OWEN1_LOOT_CAMP_CRATE", 1)
  self.bonesInspected = VarRequirement:player("OWEN1_BONEPILE_CHOICE", 1, ">=")
  self.owenBriefed = DialogRequirement:new({ "should be somewhere in this room" }, true, true)
  self.toldWhereWeAre = DialogRequirement:new({ "buried tomb in the frozen north" }, true, true)
  self.toldOfElspeth = DialogRequirement:new({ "singer and musician" }, true, true)
  self.toldOfTheCapture = DialogRequirement:new({ "pilgrimage from the abbey" }, true, true)
  self.toldOfTheWards = DialogRequirement:new({ "blood must be freely given" }, true, true)
  self.ritualAgreed = Logic.OR(self.owenBriefed, self.letter, self.candles, self.chalk, self.grimoireTaken)
  self.grimoireRead = VarRequirement:player("OWEN1_RITUAL_SPELLBOOK_READ", 1)
  self.circleRepaired = VarRequirement:player("OWEN1_RITUAL_CIRCLE", 3, ">=")
  self.candlesReplaced = Logic.NOR(
    VarRequirement:player("OWEN1_RITUAL_CANDLE1", 0),
    VarRequirement:player("OWEN1_RITUAL_CANDLE2", 0),
    VarRequirement:player("OWEN1_RITUAL_CANDLE3", 0)
  )
  self.candlesLit = Logic.AND(
    VarRequirement:player("OWEN1_RITUAL_CANDLE1", 2, ">="),
    VarRequirement:player("OWEN1_RITUAL_CANDLE2", 2, ">="),
    VarRequirement:player("OWEN1_RITUAL_CANDLE3", 2, ">=")
  )
  self.wordsWereWrong = VarRequirement:player("OWEN1_RITUAL_WRONG_WORDS", 1)
  self.northWestChanted = Logic.AND(VarRequirement:player("OWEN1_RITUAL_WORDS1", 2), Logic.NOT(self.wordsWereWrong))
  self.northEastChanted = Logic.AND(VarRequirement:player("OWEN1_RITUAL_WORDS2", 2), Logic.NOT(self.wordsWereWrong))
end

local ORDINALS = { "first", "second", "third" }
local INCANTATION = { "Arom Nahrea Imperium", "Feritas Silenti Sepulchrum", "Igasac Perdimit Ebulam" }

local function readTheGrimoirePage(helper)
  local seen, phrases = {}, {}
  IfaceWalk.walk(id.Interface.OWEN1_SPELLBOOK2, function(comp)
    local text = comp.content
    if type(text) ~= "string" or not text:find("^%u%l+ %u%l+ %u%l+$") or seen[text] then return end
    seen[text] = true
    phrases[#phrases + 1] = text
  end)
  if #phrases == 3 then helper.incantation = phrases end
end

local function chant(helper, text, stand, n)
  local s = LocStep:new(helper, text, CANDLE_STANDS, stand):addCoords(stand)
  local render = s.render
  s.asked = ""
  local askedForAnother = {}
  for i, ordinal in ipairs(ORDINALS) do
    local another = Requirement:new(ordinal .. " word")
    function another:check() return s.asked ~= "" and not s.asked:find(ordinal, 1, true) end
    askedForAnother[i] = another
  end
  function s:speak(phrase)
    if phrase == self.spoken then return end
    self.dialogSteps, self._dialogExclusions, self.spoken = {}, nil, phrase
    local i = 0
    for word in phrase:gmatch("%a+") do
      i = i + 1
      self:addDialogStepWithExclusion(word .. ".", askedForAnother[i])
    end
  end
  function s:readThePage()
    readTheGrimoirePage(helper)
    self:speak(helper.incantation[n])
  end
  function s:render(overlay)
    self:readThePage()
    self.asked = ""
    IfaceWalk.walk(id.Interface.CHOICE_V2, function(comp)
      local title = comp.content
      if type(title) == "string" and title:find("word of power") then self.asked = title:lower() end
    end)
    render(self, overlay)
  end
  s:speak(INCANTATION[n])
  return s
end

function TheDeathOfChivalry:setupSteps()
  self.talkToSirOwen = NpcStep:new(self, "Talk to Sir Owen in the garden north of the Edgeville Monastery.", OWENS, SIR_OWEN)
    :addDialogStep("The who with the what now?")
    :addDialogStep("I guess I have one of those faces.")
    :addDialogStep("Saradomin must have had a good reason...")
  self.talkToSaradomin = offerTheChoice(
    NpcStep:new(self, "Talk to Saradomin. Kneel or stay standing, whichever you like, it changes nothing.", SARADOMINS, SARADOMIN)
      :addDialogStep("(Kneel before Saradomin.)")
      :addDialogStep("(Remain standing.)")
      :addDialogStep("How can I help?")
      :addDialogStep("Accept Quest")
  )
  self.startTheQuest = ConditionalStep:new(self, self.talkToSirOwen)
  self.startTheQuest:addStep(self.saradominHasAppeared, self.talkToSaradomin)

  self.takeTheArmour = LocStep:new(
    self,
    "Take the suit of armour from the stand south-west of Saradomin. It needs five free backpack slots.",
    ARMOUR_STANDS,
    ARMOUR_STAND
  )
  self.wearTheArmour = DetailedStep:new(
    self,
    "Wear all five pieces of the Black Knight captain's armour. Take any overrides off first, they stop the quest going on.",
    nil,
    self.helm,
    self.cuirass,
    self.gown,
    self.gauntlets,
    self.boots
  )
  self.askForTheTeleport = NpcStep:new(
    self,
    "Talk to Saradomin for the teleport to the Black Knights' Fortress. Dismiss any pet or familiar first.",
    SARADOMINS,
    SARADOMIN
  ):addDialogStep("Yes, teleport us to the Black Knights' Fortress.")
  self.prepare = ConditionalStep:new(self, self.takeTheArmour)
  self.prepare:addStep(self.armourWorn, self.askForTheTeleport)
  self.prepare:addStep(self.armourTaken, self.wearTheArmour)

  self.openThePortcullis =
    LocStep:new(self, "Open the portcullis and talk your way past the guard.", id.Loc.OWEN1_BKF_2013_LVL0_PORTCULLIS, PORTCULLIS)
      :addDialogStep("Who?")
      :addDialogStep("He is my prisoner.")
      :addDialogStep("No, I have something...special planned for him.")
  self.talkToYork = NpcStep:new(self, "Talk to Lieutenant York in the middle of the ground floor.", YORKS, YORK)
    :addDialogStep("Are you suggesting I cannot handle a mere knight of Saradomin?")
  self.climbTheNorthWestStairs =
    LocStep
      :new(self, "Climb the north-west staircase and talk your way past the guard.", id.Loc.OWEN1_BKF_2013_LVL0_TOWER_UP, NORTH_WEST_STAIRS)
      :addDialogStep("What do you want, maggot?")
      :addDialogStep("This prisoner is to be sacrificed.")
  self.talkToMarius = NpcStep:new(self, "Talk to Hierophant Marius in the south of the first floor.", MARIUSES, MARIUS)
    :addDialogStep("Yes.")
    :addDialogStep("I shall return after I deal with this Temple Knight.")
  self.climbTheSouthEastStairs =
    LocStep
      :new(self, "Climb the south-east staircase and talk your way past the guard.", id.Loc.OWEN1_BKF_2013_LVL1_TOWER_UP, SOUTH_EAST_STAIRS)
      :addDialogStep("I am bringing him to the tallest tower.")
      :addDialogStep("We need him to recover the weapon of power, as you know.")
  self.talkToGraves = NpcStep:new(self, "Talk to Lieutenant Graves in the hallway to the north.", GRAVESES, GRAVES)
    :addDialogStep("Stand aside. I will handle this.")
    :addDialogStep("The prisoner stays with me.")
  self.searchGraves = NpcStep
    :new(self, "Search Lieutenant Graves. Killing him or tying him up makes no difference.", GRAVES_OUT_COLD, GRAVES)
    :addDialogStep("You're right. We can't jeopardise the mission.")
  self.climbToTheRitualChamber = LocStep:new(
    self,
    "Climb the ladder in the north-east of Captain Dulcin's quarters to the ritual chamber.",
    id.Loc.OWEN1_BKF_2013_LVL2_LADDER_UP,
    ATTIC_LADDER
  )

  self.talkToOwenAboutTheCircle = NpcStep:new(self, "Talk to Sir Owen about the ritual circle.", OWENS, CIRCLE)
    :addDialogStep("What should we do now?")
    :addDialogStep("We must trust that Saradomin leads us into darkness to test our faith.")
  self.searchTheWardrobe = LocStep:new(self, "Search the wardrobe for the letter from Lord Daquarius.", WARDROBES, WARDROBE)
  self.searchTheCandleBox =
    LocStep:new(self, "Search the box of candles for three red candles.", id.Loc.OWEN1_BKF_2013_RITUAL_CANDLEBOX, CANDLE_BOX)
  self.searchTheShelf = LocStep:new(self, "Search the shelf for chalk.", id.Loc.OWEN1_BKF_2013_RITUAL_CHALKBOX, CHALK_SHELF)
  self.takeTheGrimoire = LocStep:new(self, "Take the Grimoire from the lectern.", LECTERNS, LECTERN):addDialogStep("Pick up the grimoire.")
  self.readTheGrimoire = DetailedStep:new(self, "Read the Grimoire.", nil, self.grimoire):addDialogStep("Read the grimoire.")
  local renderTheGrimoire = self.readTheGrimoire.render
  function self.readTheGrimoire:readThePage() readTheGrimoirePage(self.helper) end
  function self.readTheGrimoire:render(overlay)
    self:readThePage()
    renderTheGrimoire(self, overlay)
  end
  self.repairTheCircle = LocStep:new(self, "Use the chalk to repair the ritual circle on the floor.", CIRCLES, CIRCLE, self.chalk)
    :addDialogStep("Use the chalk to repair the magic circle.")
    :addDialogStep("Confirm")
  self.replaceTheCandles = LocStep:new(
    self,
    "Use a red candle on each of the three melted candles round the circle.",
    { id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_MELTED, id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_MELTED_OFFSET },
    NORTH_WEST_CANDLE,
    self.candles
  ):addDialogStep("Replace the candle.")
  self.lightTheCandles = LocStep:new(
    self,
    "Light the three candles.",
    { id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_UNLIT, id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_UNLIT_OFFSET },
    NORTH_WEST_CANDLE
  )
  self.incantation = INCANTATION
  self.chantNorthWest = chant(self, "Chant over the north-west candle.", NORTH_WEST_CANDLE, 1)
  self.chantNorthEast = chant(self, "Chant over the north-east candle.", NORTH_EAST_CANDLE, 2)
  self.chantSouthEast = chant(self, "Chant over the south-east candle.", SOUTH_EAST_CANDLE, 3)
  self.gather = ConditionalStep:new(self, self.searchTheWardrobe)
  self.gather:addStep(self.grimoireRead, self.repairTheCircle)
  self.gather:addStep(self.grimoireTaken, self.readTheGrimoire)
  self.gather:addStep(Logic.AND(self.letter, self.candles, self.chalk), self.takeTheGrimoire)
  self.gather:addStep(Logic.AND(self.letter, self.candles), self.searchTheShelf)
  self.gather:addStep(self.letter, self.searchTheCandleBox)
  self.ritual = ConditionalStep:new(self, self.gather)
  self.ritual:addStep(self.northEastChanted, self.chantSouthEast)
  self.ritual:addStep(self.northWestChanted, self.chantNorthEast)
  self.ritual:addStep(Logic.AND(self.circleRepaired, self.candlesLit), self.chantNorthWest)
  self.ritual:addStep(Logic.AND(self.circleRepaired, self.candlesReplaced), self.lightTheCandles)
  self.ritual:addStep(self.circleRepaired, self.replaceTheCandles)

  self.ritualChamberSteps = ConditionalStep:new(self, self.talkToOwenAboutTheCircle)
  self.ritualChamberSteps:addStep(self.ritualAgreed, self.ritual)

  self.infiltrate = ConditionalStep:new(self, self.openThePortcullis)
  self.infiltrate:addStep(self.inTheRitualChamber, self.ritualChamberSteps)
  self.infiltrate:addStep(Logic.AND(self.onTheSecondFloor, self.gravesDealtWith), self.climbToTheRitualChamber)
  self.infiltrate:addStep(self.onTheSecondFloor, self.talkToGraves)
  self.infiltrate:addStep(Logic.AND(self.onTheFirstFloor, self.mariusSatisfied), self.climbTheSouthEastStairs)
  self.infiltrate:addStep(self.onTheFirstFloor, self.talkToMarius)
  self.infiltrate:addStep(Logic.AND(self.onTheGroundFloor, self.yorkSatisfied), self.climbTheNorthWestStairs)
  self.infiltrate:addStep(self.onTheGroundFloor, self.talkToYork)

  self.enterThePortal = LocStep
    :new(
      self,
      "Bank at the chest and gear up for three fights scaled to your level, then enter the portal. The captain's armour has to come off first.",
      PORTALS,
      PORTAL
    )
    :addDialogStep("Yes, enter the portal.")

  self.fightTheKnights = NpcStep:new(
    self,
    "Kill the three Black Knights torturing the damsel. Do not kill all three at once or a body never appears.",
    KNIGHTS,
    CAMPSITE
  )
  self.throughThePortal = ConditionalStep:new(self, self.fightTheKnights)
  self.throughThePortal:addStep(self.inTheRitualChamber, self.enterThePortal)
  self.searchTheKnights = NpcStep:new(self, "Search the Black Knights' bodies for the cage door key.", KNIGHT_CORPSES, CAMPSITE)
  self.unlockTheCage =
    LocStep:new(self, "Unlock the hanging cage to the north and free the damsel.", id.Loc.OWEN1_TOMB_CAMPSITE_CAGE, CAGE, self.cageKey)
  self.freeTheDamsel = ConditionalStep:new(self, self.searchTheKnights)
  self.freeTheDamsel:addStep(self.cageKey, self.unlockTheCage)
  self.talkToDawn = NpcStep:new(self, "Talk to Dawn and hear her out.", DAMSEL, BESIDE_THE_CAGE)
    :addDialogStepWithExclusion("Where are we?", self.toldWhereWeAre)
    :addDialogStepWithExclusion("Who's Saint Elspeth?", self.toldOfElspeth)
    :addDialogStepWithExclusion("How did the Kinshra capture you?", self.toldOfTheCapture)
    :addDialogStepWithExclusion("Continue.", self.toldOfTheWards)
    :addDialogStep("Let's take her with us.")
  self.searchTheCrate =
    LocStep:new(self, "Search the supply crate south of the portal for runes.", id.Loc.OWEN1_TOMB_CAMPSITE_CRATE, SUPPLY_CRATE)
  self.enterTheCrypt = LocStep:new(self, "Go through the doorway to the east into the crypt.", id.Loc.OWEN1_TOMB_CRYPT_ENTER, CRYPT_DOORWAY)
  self.lootTheCampsite = ConditionalStep:new(self, self.searchTheCrate)
  self.lootTheCampsite:addStep(self.crateLooted, self.enterTheCrypt)
  self.inspectTheBones = offerTheChoice(
    LocStep:new(
      self,
      "Inspect a heap of bones in the crypt. What you make of them is your own view.",
      { id.Loc.OWEN1_TOMB_BONE_PILE_ACTIVE, id.Loc.OWEN1_TOMB_BONE_PILE },
      BONE_PILE
    )
      :addDialogStep("Saradomin clearly cares nothing for his followers.")
      :addDialogStep("The war was necessary for Saradomin to achieve peace.")
      :addDialogStep("This is why the gods must be stopped.")
  )
  self.openTheCryptPortcullis =
    LocStep:new(self, "Open the portcullis at the south end of the crypt.", CRYPT_PORTCULLISES, CRYPT_PORTCULLIS)
  self.exploreTheCrypt = ConditionalStep:new(self, self.inspectTheBones)
  self.exploreTheCrypt:addStep(self.bonesInspected, self.openTheCryptPortcullis)
  self.enterTheWardRoom = NpcStep:new(
    self,
    "Go through the portcullis and search a Black Knight's body in the room beyond. Fern appears once you are inside.",
    KNIGHT_CORPSES,
    FERN
  )
  self.fightFern = NpcStep:new(
    self,
    "Talk to Fern in the middle of the room and fight her. She uses ranged and is weak to crush. Run from her charge, then go back in.",
    FERNS,
    FERN
  )
    :addDialogStep("I am ready to be judged.")
    :addDialogStep("I fight to protect the innocent.")
    :addDialogStep("I'm ready.")
  self.approachTheWand = LocStep:new(self, "Go south to the wand and try to take it.", WANDS, WAND)
  self.matchTheTiles = matchTheTiles(self)
  self.takeTheWand = LocStep:new(self, "Try to take the wand, then offer your own blood to the ward.", WANDS, WAND)
    :addDialogStep("I shall sacrifice my own blood.")
    :addDialogStep("Yes.")
  self.boardSolved = Requirement:new("Every pair of tiles matched")
  local board = self.matchTheTiles
  function self.boardSolved.check() return board:nextPair() == nil end
  self.solveTheTiles = ConditionalStep:new(self, self.matchTheTiles):addStep(self.boardSolved, self.takeTheWand)
  self.watchDawnTakeTheWand = NpcStep:new(self, "Finish the conversation as Dawn takes the wand.", DAWN_WITH_THE_WAND, WAND)
  self.confrontDawn = NpcStep:new(self, "Go back north to where you fought Fern and talk to Dawn.", DAWN_WITH_THE_WAND, FERN)
    :addDialogStep("Give me the wand or you won't live to regret it.")
    :addDialogStep("Don't you know what will happen if you use the wand?")
    :addDialogStep("Continue.")
  self.fightTheZombies = NpcStep:new(
    self,
    "Kill the zombie Black Knights and zombie Sir Owen. They cannot climb stairs, so ranged or magic from the steps is safe.",
    ZOMBIES,
    FERN
  )
  self.searchSirOwen = NpcStep:new(self, "Search Sir Owen's body and take his shield.", OWENS_BODY, FERN)
    :addDialogStep("(Loot Sir Owen's corpse.)")
    :addDialogStep("Yes.")
  self.openTheArenaPortcullis =
    LocStep:new(self, "Go north and open the portcullis into the main tomb.", CRYPT_PORTCULLISES, CRYPT_PORTCULLIS)
  self.takeTheShield = ConditionalStep:new(self, self.searchSirOwen):addStep(self.shield, self.openTheArenaPortcullis)
  self.attackDawn = NpcStep:new(
    self,
    "Kill Dawn. Run off the white circles before her purple cloud lands, and use the altar on the east side for prayer.",
    DAWN_WITH_THE_WAND,
    DAWNS_ARENA
  )
  self.skeletonsUp = NpcRequirement:new(SKELETONS, nil, "Skeletons up")
  self.hideBehindACoffin = nearestCoffin(
    LocStep:new(
      self,
      "Skeletons are up. Get behind the nearest coffin, where Dawn cannot reach you, and kill them from there.",
      COFFINS,
      DAWNS_ARENA
    )
  )
  self.fightDawn = ConditionalStep:new(self, self.attackDawn):addStep(self.skeletonsUp, self.hideBehindACoffin)
  self.approachDawn = NpcStep:new(
    self,
    "Go up to Dawn on the platform in the middle of the crypt. Approaching her starts the fight.",
    DAWN_WITH_THE_WAND,
    DAWNS_ARENA
  )
  self.enterTheArena = ConditionalStep:new(self, self.openTheArenaPortcullis):addStep(self.inTheCrypt, self.approachDawn)
  self.searchDawn = NpcStep:new(self, "Search Dawn's body for the wand, her key and the Skull of Remembrance.", DAWNS_BODY, DAWNS_ARENA)
  self.goBackSouth = LocStep:new(self, "Go back south through the portcullis to Saradomin.", CRYPT_PORTCULLISES, CRYPT_PORTCULLIS)
  self.talkToSaradominInTheTomb = offerTheChoice(
    NpcStep:new(self, "Talk to Saradomin.", SARADOMINS, FERN)
      :addDialogStep("I've made my decision.")
      :addDialogStep("I will give you the wand.")
      :addDialogStep("Were we too late?")
      :addDialogStep("If I had raised him, this would not have happened.")
      :addDialogStep("I should be immune to god magic!")
      :addDialogStep("What has happened to Sir Owen?")
      :addDialogStep("I stand by you, Saradomin.")
      :addDialogStep("You're a monster, Saradomin.")
      :addDialogStep("How can a god be invirtuous?")
      :addDialogStep("Guthix wanted me to protect the world from gods like you.")
      :addDialogStep("Why would you help us?")
  )
  self.returnToSaradomin = ConditionalStep:new(self, self.talkToSaradominInTheTomb):addStep(self.inTheCrypt, self.goBackSouth)
  self.questComplete = DetailedStep:new(self, "Quest complete! Stay in the tomb for the coffins that want 40, 60 and 80 Strength.")
end

function TheDeathOfChivalry:loadSteps()
  local steps = {}
  steps[0] = self.startTheQuest
  steps[5] = self.prepare
  steps[10] = self.infiltrate
  steps[15] = self.infiltrate
  steps[20] = self.infiltrate
  steps[25] = self.infiltrate
  steps[30] = self.infiltrate
  steps[35] = self.enterThePortal
  steps[40] = self.throughThePortal
  steps[45] = self.fightTheKnights
  steps[50] = self.freeTheDamsel
  steps[55] = self.freeTheDamsel
  steps[60] = self.talkToDawn
  steps[65] = self.lootTheCampsite
  steps[70] = self.exploreTheCrypt
  steps[75] = self.exploreTheCrypt
  steps[80] = self.enterTheWardRoom
  steps[85] = self.fightFern
  steps[90] = self.fightFern
  steps[95] = self.approachTheWand
  steps[100] = self.solveTheTiles
  steps[105] = self.watchDawnTakeTheWand
  steps[110] = self.watchDawnTakeTheWand
  steps[115] = self.confrontDawn
  steps[120] = self.fightTheZombies
  steps[125] = self.takeTheShield
  steps[130] = self.enterTheArena
  steps[135] = self.approachDawn
  steps[140] = self.fightDawn
  steps[145] = self.searchDawn
  steps[150] = self.returnToSaradomin
  steps[155] = self.talkToSaradominInTheTomb
  steps[160] = self.talkToSaradominInTheTomb
  steps[165] = self.talkToSaradominInTheTomb
  steps[170] = self.questComplete

  return steps
end

function TheDeathOfChivalry:getRequiredItems() return self.itemReqs end
function TheDeathOfChivalry:getRecommendedItems() return {} end
function TheDeathOfChivalry:getSkillRequirements() return {} end
function TheDeathOfChivalry:getCombatRequirements() return {} end
function TheDeathOfChivalry:getGeneralRequirements() return {} end

function TheDeathOfChivalry:getSections()
  return {
    Section:new(
      "Meeting Saradomin",
      { self.talkToSirOwen, self.talkToSaradomin, self.takeTheArmour, self.wearTheArmour, self.askForTheTeleport }
    ),
    Section:new("Infiltrating the fortress", {
      self.openThePortcullis,
      self.talkToYork,
      self.climbTheNorthWestStairs,
      self.talkToMarius,
      self.climbTheSouthEastStairs,
      self.talkToGraves,
      self.searchGraves,
      self.climbToTheRitualChamber,
    }),
    Section:new("The ritual", {
      self.talkToOwenAboutTheCircle,
      self.searchTheWardrobe,
      self.searchTheCandleBox,
      self.searchTheShelf,
      self.takeTheGrimoire,
      self.readTheGrimoire,
      self.repairTheCircle,
      self.replaceTheCandles,
      self.lightTheCandles,
      self.chantNorthWest,
      self.chantNorthEast,
      self.chantSouthEast,
      self.enterThePortal,
    }),
    Section:new("The Saradominist crypt", {
      self.fightTheKnights,
      self.searchTheKnights,
      self.unlockTheCage,
      self.talkToDawn,
      self.searchTheCrate,
      self.enterTheCrypt,
      self.inspectTheBones,
      self.openTheCryptPortcullis,
    }),
    Section:new("Fern and the wand", { self.enterTheWardRoom, self.fightFern, self.approachTheWand, self.matchTheTiles, self.takeTheWand }),
    Section:new(
      "The death of Sir Owen",
      { self.watchDawnTakeTheWand, self.confrontDawn, self.fightTheZombies, self.searchSirOwen, self.openTheArenaPortcullis }
    ),
    Section:new("Dawn", { self.approachDawn, self.attackDawn, self.hideBehindACoffin, self.searchDawn }),
    Section:new("Saradomin and the wand", { self.goBackSouth, self.talkToSaradominInTheTomb, self.questComplete }),
  }
end

function TheDeathOfChivalry:getRewards()
  return {
    Rewards.questPoints(3),
    Rewards.experience("Magic", 250),
    Rewards.experience("Strength", 250),
    Rewards.item("Combat XP lamp", 1, id.Obj.OWEN1_REWARD_COMBAT_LAMP),
    Rewards.item("Prayer XP lamp", 1, id.Obj.OWEN1_REWARD_PRAYER_LAMP),
    Rewards.item("Black Knight captain's armour", 1, id.Obj.OWEN1_CAPTAIN_BLACK_DUMMY),
    Rewards.unlock("Sir Owen Sonde's shield, the Skull of Remembrance, 2,500 coins and runes from the tomb"),
    Rewards.unlock("Four knight titles"),
  }
end

return TheDeathOfChivalry
