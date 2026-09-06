local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local ODD_OLD_MAN = wp(3361, 3505, 0)
local POT_BOILER = wp(3360, 3505, 0)
local FORTUNATO = wp(3085, 3251, 0)
local LUMBRIDGE_GENERAL_STORE = wp(3211, 3247, 0)
local VARROCK_SOUTH_EAST_MINE = wp(3285, 3357, 0)
local RAT_PEN = wp(3289, 3373, 0)
local GOBLIN_HOUSE = wp(3248, 3245, 0)
local FREDS_PEN = wp(3202, 3268, 0)
local SWAMP_CAVE_HOLE = wp(3169, 3172, 0)
local BIG_FROGS = wp(3225, 9548, 0)
local MUSA_POINT = wp(2886, 3167, 0)
local TAVERLEY_DUNGEON_STEPS = wp(2884, 3396, 0)
local GIANT_BATS = wp(2910, 9830, 0)
local LEGENDS_GUILD_MINE = wp(2700, 3330, 0)

local ODD_OLD_MEN = { id.NPC.RAG2_ODD_OLD_MAN_MULTI, id.NPC.RAG2_ODD_OLD_MAN, id.NPC.RAG2_ODD_OLD_MAN_FURS }
local POT_BOILERS = {
  id.Loc.RAG_MULTI_POTBOILER,
  id.Loc.RAG_POTBOILER_NOLOGS,
  id.Loc.RAG_POTBOILER_NOPOT,
  id.Loc.RAG_POTBOILER_WITH_POT,
  id.Loc.RAG_POTBOILER_ONFIRE,
  id.Loc.RAG_POTBOILER_WITH_POT_BOILED,
}
local LOGS = {
  id.Obj.LOGS,
  id.Obj.OAK_LOGS,
  id.Obj.WILLOW_LOGS,
  id.Obj.TEAK_LOGS,
  id.Obj.MAPLE_LOGS,
  id.Obj.MAHOGANY_LOGS,
  id.Obj.EUCALYPTUS_LOGS,
  id.Obj.YEW_LOGS,
  id.Obj.MAGIC_LOGS,
  id.Obj.ELDER_LOGS,
  id.Obj.ACHEY_TREE_LOGS,
}

local LIGHT_SOURCES = {
  id.Obj.TORCH_LIT,
  id.Obj.LIT_CANDLE,
  id.Obj.LIT_BLACK_CANDLE,
  id.Obj.OIL_LAMP_LIT,
  id.Obj.CANDLE_LANTERN_LIT,
  id.Obj.CANDLE_LANTERN_BLACK_LIT,
  id.Obj.OIL_LANTERN_LIT,
  id.Obj.BULLSEYE_LANTERN_LIT,
  id.Obj.TOG_SAPPHIRE_LANTERN_LIT,
  id.Obj.BULLSEYE_LANTERN_LIT_LUNAR_QUEST,
  id.Obj.CAVE_GOBLIN_MINING_HELMET_LIT,
  id.Obj.ATSEER_SEERS_HEADBAND,
  id.Obj.ATSEER_SEERS_HEADBAND2,
  id.Obj.ATSEER_SEERS_HEADBAND3,
  id.Obj.ATSEER_SEERS_HEADBAND4,
  id.Obj.TRH46_FLAMING_HEAD,
  id.Obj.INVENT_LIGHTBULB_HAT,
  id.Obj.SKILLCAPE_FIREMAKING,
  id.Obj.SKILLCAPE_FIREMAKING_TRIMMED,
  id.Obj.SKILLCAPE_FIREMAKING_HOODED,
  id.Obj.SKILLCAPE_FIREMAKING_TRIMMED_HOODED,
  id.Obj.SKILLCAPE_120_FIREMAKING,
  id.Obj.SKILLCAPE_INVERTED_120_FIREMAKING,
  id.Obj.SKILLCAPE_INVERTED_FIREMAKING_HOODED,
  id.Obj.SKILLCAPE_INVERTED_FIREMAKING_TRIMMED_HOODED,
  id.Obj.SKILLCAPE_MAX,
  id.Obj.SKILLCAPE_COMPLETIONIST,
  id.Obj.SKILLCAPE_COMPLETIONIST_INSANE,
}

---@alias Bone { name: string, given: string, bone: integer, soaked: integer, polished: integer, npcs: integer[], at: CoordGrid, text: string }
---@type Bone[]
local BONES = {
  {
    name = "Unicorn bone",
    given = "RAG_UNICORN_GIVEN",
    bone = id.Obj.RAG_UNICORN_BONE,
    soaked = id.Obj.RAG_POT_UNICORN_BONE,
    polished = id.Obj.RAG_POLISHED_UNICORN_BONE,
    npcs = { id.NPC.UNICORN },
    at = VARROCK_SOUTH_EAST_MINE,
    text = "Kill a unicorn by the Varrock south-east mine for its bone.",
  },
  {
    name = "Giant rat bone",
    given = "RAG_GIANT_RAT_GIVEN",
    bone = id.Obj.RAG_GIANT_RAT_BONE,
    soaked = id.Obj.RAG_POT_GIANT_RAT_BONE,
    polished = id.Obj.RAG_POLISHED_GIANT_RAT_BONE,
    npcs = { id.NPC.GIANTRAT, id.NPC.GIANTRAT1 },
    at = RAT_PEN,
    text = "Kill a giant rat in the pen south of Varrock for its bone.",
  },
  {
    name = "Goblin skull",
    given = "RAG_GOBLIN_GIVEN",
    bone = id.Obj.RAG_GOBLIN_BONE,
    soaked = id.Obj.RAG_POT_GOBLIN_BONE,
    polished = id.Obj.RAG_POLISHED_GOBLIN_BONE,
    npcs = { id.NPC.GOBLIN_ARMED, id.NPC.GOBLIN_RED_SOLDIER_1, id.NPC.GOBLIN_GREEN_SOLDIER_1 },
    at = GOBLIN_HOUSE,
    text = "Kill a goblin at the goblin house east of Lumbridge for its skull.",
  },
  {
    name = "Ram skull",
    given = "RAG_RAM_GIVEN",
    bone = id.Obj.RAG_RAM_BONE,
    soaked = id.Obj.RAG_POT_RAM_BONE,
    polished = id.Obj.RAG_POLISHED_RAM_BONE,
    npcs = { id.NPC.RAM, id.NPC.CRITTER_SHEEP_RAM_WHITE, id.NPC.CRITTER_SHEEP_RAM_BLACK },
    at = FREDS_PEN,
    text = "Kill a ram in Fred the Farmer's pen north of Lumbridge for its skull.",
  },
  {
    name = "Big frog leg",
    given = "RAG_GIANT_FROG_GIVEN",
    bone = id.Obj.RAG_MEDIUM_FROG_BONE,
    soaked = id.Obj.RAG_POT_MEDIUM_FROG_BONE,
    polished = id.Obj.RAG_POLISHED_MEDIUM_FROG_BONE,
    npcs = { id.NPC.MEDIUM_FROG },
    at = BIG_FROGS,
    text = "Kill a big frog in the south-east of the swamp caves for its leg. Giant frogs do not count.",
  },
  {
    name = "Monkey paw",
    given = "RAG_MONKEY_GIVEN",
    bone = id.Obj.RAG_MONKEY_BONE,
    soaked = id.Obj.RAG_POT_MONKEY_BONE,
    polished = id.Obj.RAG_POLISHED_MONKEY_BONE,
    npcs = { id.NPC.MONKEY },
    at = MUSA_POINT,
    text = "Kill a monkey on Musa Point, Karamja, for its paw.",
  },
  {
    name = "Giant bat wing",
    given = "RAG_GIANT_BAT_GIVEN",
    bone = id.Obj.RAG_GIANT_BAT_BONE,
    soaked = id.Obj.RAG_POT_GIANT_BAT_BONE,
    polished = id.Obj.RAG_POLISHED_GIANT_BAT_BONE,
    npcs = { id.NPC.BAT },
    at = GIANT_BATS,
    text = "Kill a giant bat near the entrance of Taverley Dungeon for its wing.",
  },
  {
    name = "Bear ribs",
    given = "RAG_BEAR_GIVEN",
    bone = id.Obj.RAG_BEAR_BONE,
    soaked = id.Obj.RAG_POT_BEAR_BONE,
    polished = id.Obj.RAG_POLISHED_BEAR_BONE,
    npcs = { id.NPC.BROWNBEAR, id.NPC.DARKBEAR },
    at = LEGENDS_GUILD_MINE,
    text = "Kill a bear at the mine south-west of the Legends' Guild for its ribs. Fairy ring BLR lands beside it.",
  },
}

local BOIL_SECONDS = 12
local TICKS_PER_SECOND = 50
local BOIL_CLOCK = "ragandboneman:boil"

---@param step LocStep
---@return LocStep
local function countTheBoil(step)
  local startUp, shutDown = step.startUp, step.shutDown
  function step:startUp()
    self.lit, self.now = nil, nil
    Event.Logic.Unsubscribe(BOIL_CLOCK)
    Event.Logic.Subscribe(BOIL_CLOCK, function(e)
      self.lit = self.lit or e.logicTick
      self.now = e.logicTick
    end)
    startUp(self)
  end
  function step:shutDown()
    Event.Logic.Unsubscribe(BOIL_CLOCK)
    shutDown(self)
  end
  function step:getActiveText()
    local left = BOIL_SECONDS
    if self.lit ~= nil then left = BOIL_SECONDS - (self.now - self.lit) // TICKS_PER_SECOND end
    if left <= 0 then return "The vinegar should have boiled away by now. Hopping worlds forces it." end
    return string.format("Wait for the vinegar to boil away, about %d seconds. Hopping worlds skips the wait.", left)
  end
  return step
end

---@param field "bone" | "soaked" | "polished"
---@return integer[]
local function everyBone(field)
  local ids = {}
  for _, b in ipairs(BONES) do
    ids[#ids + 1] = b[field]
  end
  return ids
end

---@class RagAndBoneMan: QuestHelper
local RagAndBoneMan = QuestHelper:new("Rag and Bone Man", "RAG_AND_BONE_MAN")

function RagAndBoneMan:setupZones()
  self.swampCaves = Zone:new(wp(3140, 9530, 0), wp(3260, 9600, 0))
  self.taverleyDungeon = Zone:new(wp(2816, 9664, 0), wp(2944, 9856, 0))
end

function RagAndBoneMan:setupRequirements()
  self.pots = ItemRequirement:new("Empty pot", id.Obj.POT_EMPTY, 8)
  self.logs = ItemRequirement:new("Logs, any core type", LOGS, 8)
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 8)
  self.holeRoped = VarRequirement:player("SWAMP_CAVES_ROPED_ENTRANCE", 1)
  self.rope = ItemRequirement:new("Rope, to tie at the swamp cave hole", id.Obj.ROPE):setConditionToHide(self.holeRoped)
  self.lightSource = ItemRequirement:new("A lit light source, or a cape or headband that acts as one", LIGHT_SOURCES):includeWorn()
  self.jugs = ItemRequirement:new("Jug of vinegar", id.Obj.RAG_VINEGAR):setHighlightInInventory(true)
  self.eightJugs = ItemRequirement:new("Jug of vinegar, one per bone", id.Obj.RAG_VINEGAR, 8)
  self.potOfVinegar = ItemRequirement:new("Pot of vinegar", id.Obj.RAG_POT_VINEGAR):setHighlightInInventory(true)
  self.aPot = ItemRequirement:new("Empty pot", id.Obj.POT_EMPTY):setHighlightInInventory(true)
  self.someLogs = ItemRequirement:new("Logs", LOGS):setHighlightInInventory(true)
  self.bones = ItemRequirement:new("A bone", everyBone("bone")):setHighlightInInventory(true)
  self.soakedBones = ItemRequirement:new("Bone in vinegar", everyBone("soaked")):setHighlightInInventory(true)
  self.polishedBones = ItemRequirement:new("Polished bone", everyBone("polished"))

  self.itemReqs = { self.pots, self.logs, self.coins, self.rope, self.lightSource }

  self.have = {}
  for i, b in ipairs(BONES) do
    self.have[i] = Logic.OR(VarRequirement:player(b.given, 1), ItemRequirement:new(b.name, { b.bone, b.soaked, b.polished }))
  end

  self.inTheSwampCaves = ZoneRequirement:new(self.swampCaves, false, "In the Lumbridge Swamp caves")
  self.inTaverleyDungeon = ZoneRequirement:new(self.taverleyDungeon, false, "In Taverley Dungeon")
  self.fortunatoAsked = VarRequirement:player("RAG_WINE", 1)
  self.boilerEmpty = VarRequirement:player("RAG_BOILER", 0)
  self.boilerHasLogs = VarRequirement:player("RAG_BOILER", 1)
  self.boilerHasThePot = VarRequirement:player("RAG_BOILER", 2)
  self.boilerLit = VarRequirement:player("RAG_BOILER", 3)
  self.boilerLoaded = VarRequirement:player("RAG_BOILER", 2, ">=")
end

function RagAndBoneMan:setupSteps()
  self.talkToTheOddOldMan =
    NpcStep
      :new(self, "Talk to the Odd Old Man in Silvarea, north off the road from Fort Forinthry to Paterdomus.", ODD_OLD_MEN, ODD_OLD_MAN)
      :addDialogStep("Anything I can do to help?")
      :addDialogStep("Accept Quest")

  self.kill = {}
  for i, b in ipairs(BONES) do
    self.kill[i] = NpcStep:new(self, b.text, b.npcs, b.at)
  end
  self.enterTheSwampCaves = LocStep:new(
    self,
    "Go down the hole in Lumbridge Swamp with a light source. A rope is needed the first time.",
    id.Loc.GOBLIN_CAVE_ENTRANCE,
    SWAMP_CAVE_HOLE,
    self.lightSource,
    self.rope
  )
  self.kill[5]:addRequirements(self.lightSource)
  self.getABigFrogLeg = ConditionalStep:new(self, self.enterTheSwampCaves):addStep(self.inTheSwampCaves, self.kill[5])
  self.enterTaverleyDungeon =
    LocStep:new(self, "Go down the steps into Taverley Dungeon.", id.Loc.OMGE_TAVERLY_DUNGEON_ENTRANCE, TAVERLEY_DUNGEON_STEPS)
  self.getAGiantBatWing = ConditionalStep:new(self, self.enterTaverleyDungeon):addStep(self.inTaverleyDungeon, self.kill[7])

  self.talkToFortunato = NpcStep
    :new(self, "Talk to Fortunato in Draynor Village market about the quest.", id.NPC.RAG_WINE_MERCHANT, FORTUNATO)
    :addDialogStep("Talk about Rag and Bone Man.")
  self.buyTheVinegar = NpcStep:new(
    self,
    "Trade with Fortunato and buy eight jugs of vinegar, one per bone.",
    id.NPC.RAG_WINE_MERCHANT,
    FORTUNATO,
    self.coins,
    self.eightJugs
  )
  self.makePotsOfVinegar = DetailedStep:new(self, "Use a jug of vinegar on an empty pot for each bone.", nil, self.jugs, self.aPot)
  self.buyPots = DetailedStep:new(
    self,
    "Buy eight empty pots, one per bone, at the Lumbridge general store north-west of the Lumbridge lodestone.",
    LUMBRIDGE_GENERAL_STORE,
    self.pots
  )
  self.getVinegar = ConditionalStep:new(self, self.talkToFortunato)
    :addStep(Logic.AND(self.jugs, self.aPot), self.makePotsOfVinegar)
    :addStep(self.jugs, self.buyPots)
    :addStep(self.fortunatoAsked, self.buyTheVinegar)
  self.soakTheBones = DetailedStep:new(self, "Use each bone on a pot of vinegar.", nil, self.bones, self.potOfVinegar)

  self.placeTheLogs = LocStep:new(self, "Put logs under the pot boiler beside the Odd Old Man.", POT_BOILERS, POT_BOILER, self.someLogs)
  self.addThePot = LocStep:new(self, "Put a bone in vinegar on the pot boiler.", POT_BOILERS, POT_BOILER, self.soakedBones)
  self.lightTheLogs = LocStep:new(self, "Light the logs under the pot boiler.", POT_BOILERS, POT_BOILER)
  self.waitForTheBoil =
    countTheBoil(LocStep:new(self, "Wait for the vinegar to boil away. Hopping worlds skips the wait.", POT_BOILERS, POT_BOILER))
  self.takeTheBone = LocStep:new(self, "Take the polished bone off the pot boiler.", POT_BOILERS, POT_BOILER)
  self.boilTheBones = ConditionalStep:new(self, self.takeTheBone)
    :addStep(self.boilerEmpty, self.placeTheLogs)
    :addStep(self.boilerHasLogs, self.addThePot)
    :addStep(self.boilerHasThePot, self.lightTheLogs)
    :addStep(self.boilerLit, self.waitForTheBoil)

  self.handInTheBones = NpcStep:new(self, "Give the Odd Old Man the polished bones.", ODD_OLD_MEN, ODD_OLD_MAN)
  self.talkToTheOddOldManToFinish = NpcStep:new(self, "Talk to the Odd Old Man to finish.", ODD_OLD_MEN, ODD_OLD_MAN)

  local hunts = { [5] = self.getABigFrogLeg, [7] = self.getAGiantBatWing }
  self.gatherTheBones = ConditionalStep:new(self, self.talkToTheOddOldManToFinish):addStep(self.boilerLoaded, self.boilTheBones)
  for i in ipairs(BONES) do
    self.gatherTheBones:addStep(Logic.NOT(self.have[i]), hunts[i] or self.kill[i])
  end
  self.gatherTheBones
    :addStep(Logic.AND(self.bones, Logic.NOT(self.potOfVinegar)), self.getVinegar)
    :addStep(self.bones, self.soakTheBones)
    :addStep(self.soakedBones, self.boilTheBones)
    :addStep(self.polishedBones, self.handInTheBones)

  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function RagAndBoneMan:loadSteps()
  local steps = {}
  steps[0] = self.talkToTheOddOldMan
  steps[1] = self.gatherTheBones
  steps[2] = self.gatherTheBones
  steps[3] = self.gatherTheBones
  steps[4] = self.questComplete
  return steps
end

function RagAndBoneMan:getRequiredItems() return self.itemReqs end
function RagAndBoneMan:getRecommendedItems() return {} end

function RagAndBoneMan:getRewards()
  return {
    Rewards.questPoints(2),
    Rewards.experience("Cooking", 500),
    Rewards.experience("Prayer", 500),
  }
end

function RagAndBoneMan:getSections()
  return {
    Section:new("Starting out", { self.talkToTheOddOldMan }),
    Section:new("Collecting the bones", {
      self.kill[1],
      self.kill[2],
      self.kill[3],
      self.kill[4],
      self.enterTheSwampCaves,
      self.kill[5],
      self.kill[6],
      self.enterTaverleyDungeon,
      self.kill[7],
      self.kill[8],
    }),
    Section:new("Vinegar", { self.talkToFortunato, self.buyTheVinegar, self.buyPots, self.makePotsOfVinegar, self.soakTheBones }),
    Section:new("Boiling the bones", { self.placeTheLogs, self.addThePot, self.lightTheLogs, self.waitForTheBoil, self.takeTheBone }),
    Section:new("Handing in", { self.handInTheBones, self.talkToTheOddOldManToFinish, self.questComplete }),
  }
end

return RagAndBoneMan
