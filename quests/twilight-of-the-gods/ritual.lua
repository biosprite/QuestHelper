--The three rituals in the Lost Grove: build the stone circles, weave the runes, then spell three words per ritual.
--The game picks the order of the words; RITUAL_WORD_CHOSEN keeps every word picked so far, one bit per word.

local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local Progress = require("src/core/progress")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetStep = require("src/steps/widget")

local wp = Coords.worldPoint

local npc = {
  energySpring = { id = id.NPC.QUEST_ZAMORAK_ACT3_ENERGY_FOUNTAIN },
}

local loc = {
  materialCart = { id = id.Loc.ZAMORAK_QUEST_EDICT_PUZZLE_SUPPLIES, loc = wp(1260, 5663, 0) },
  emptyCircle = { id = id.Loc.ZAMORAK_QUEST_EDICT_PUZZLE_HOTSPOT },
  stoneCircle = { id = id.Loc.ZAMORAK_QUEST_EDICT_PUZZLE_PAD },
  offeringCradle = { id = id.Loc.ZAMORAK_QUEST_EDICT_PUZZLE_CENTREPIECE, loc = wp(1247, 5669, 0) },
  middleCircle = { id = id.Loc.ZAMORAK_QUEST_EDICT_EFFIGY_PAD, loc = wp(1246, 5665, 0) },
  middleCircleReady = { id = id.Loc.ZAMORAK_QUEST_EDICT_EFFIGY_PAD_START, loc = wp(1246, 5665, 0) },
}

--west to east; a placed rune floats above the circle
local circles = {
  { name = "first", pad = wp(1233, 5667, 0), rune = wp(1235, 5669, 0) },
  { name = "second", pad = wp(1235, 5674, 0), rune = wp(1236, 5676, 0) },
  { name = "third", pad = wp(1240, 5680, 0), rune = wp(1242, 5682, 0) },
  { name = "fourth", pad = wp(1251, 5680, 0), rune = wp(1253, 5682, 0) },
  { name = "fifth", pad = wp(1256, 5674, 0), rune = wp(1258, 5676, 0) },
  { name = "sixth", pad = wp(1258, 5667, 0), rune = wp(1260, 5669, 0) },
}

--words keyed by their bit in RITUAL_WORD_CHOSEN
local rituals = {
  { circles = 4, words = { [4] = "WARD", [2] = "GODS", [1] = "HALT" } },
  { circles = 5, words = { [4] = "AEGIS", [2] = "ANIMA", [1] = "LEAVE" } },
  { circles = 6, words = { [4] = "SHIELD", [2] = "DIVINE", [1] = "BANISH" } },
}
--all letters used for English version of puzzle in reverse alphabetical order for easier crafting menu ordering
local runeLetters = { "W", "V", "T", "S", "R", "O", "N", "M", "L", "I", "H", "G", "E", "D", "B", "A" }
--blue:places, green:correct, yellow:wrong spot, grey: not in word, red:colorblind mode correct, purple: colorblind mode wrong spot
local runeColours = { "BLUE", "GREEN", "YELLOW", "GREY", "RED", "PURPLE" }

local lastChosen, newestBit = 0, 0

--True while this word's bit is the one added last, so the word wanted now. Saved per character, so a relog or restart keeps it.
---@class WordWanted: Requirement
---@field bit integer
local WordWanted = setmetatable({}, { __index = Requirement })
WordWanted.__index = WordWanted

---@param bit integer
function WordWanted:new(bit)
  local r = Requirement.new(self, "Word wanted")
  r.bit = bit
  return r
end

function WordWanted:_check()
  local chosen = var.VarPlayer.QUEST_ZAMORAK_ACT3_RITUAL_WORD_CHOSEN.value
  if chosen ~= lastChosen then
    if chosen < lastChosen then lastChosen = 0 end --they use a single var for all the puzzle stages, so this checks whether there was a reset inbetween calls
    local added = chosen & ~lastChosen
    if added ~= 0 and (added & (added - 1)) == 0 then
      newestBit = added
      Progress.save("ZAMORAK", "ritualWord", added)
    end
    lastChosen = chosen
  end
  if newestBit == 0 then newestBit = Progress.get("ZAMORAK", "ritualWord") or 0 end
  return newestBit == self.bit
end

--dynamically calculates how many more energy is needed. Basically here so I don't keep sending players on constant '2 more' trips if they make mistakes.
---@class AllRunesWoven: Requirement
---@field energy ItemRequirement
local AllRunesWoven = setmetatable({}, { __index = Requirement })
AllRunesWoven.__index = AllRunesWoven

---@param energy ItemRequirement
function AllRunesWoven:new(energy)
  local r = Requirement.new(self, "All runes woven")
  r.energy = energy
  return r
end

function AllRunesWoven:_check()
  local woven = var.VarPlayer.QUEST_ZAMORAK_ACT3_EDICTS_CREATED.value
  local runesLeft = 0
  for _, letter in ipairs(runeLetters) do
    if (woven & (1 << (letter:byte() - 65))) == 0 then runesLeft = runesLeft + 1 end
  end
  self.energy:setQuantity(2 * runesLeft)
  return runesLeft == 0
end

local Ritual = {}

--number = which ritual (1-3); replaceEffigy shows while effigyLost is met
function Ritual.build(helper, number, addRuneOpen, effigyLost, replaceEffigy)
  local ritual = rituals[number]

  local kit = ItemRequirement:new("Stone circle building kit", id.Obj.QUEST_ZAMORAK_EDICTS_CRATE)
  local energyForRunesLeft = ItemRequirement:new("Guthixian energy", id.Obj.QUEST_ZAMORAK_GUTHIXIAN_ENERGY, 32)
  local energyForARune = ItemRequirement:new("Guthixian energy", id.Obj.QUEST_ZAMORAK_GUTHIXIAN_ENERGY, 2)
  local runesWoven = {}
  for _, letter in ipairs(runeLetters) do
    runesWoven[#runesWoven + 1] = VarRequirement:new("QUEST_ZAMORAK_ACT3_EDICTS_CREATED", 1 << (letter:byte() - 65), "&")
  end
  local allRunesWoven = AllRunesWoven:new(energyForRunesLeft)
  local oneSlot = FreeInventorySlotRequirement:new(1)
  local effigyPlaced = VarRequirement:new("QUEST_ZAMORAK_ACT3_PLACED_EFFIGY", 1)

  local takeKits = LocStep:new(helper, "Take stone circle building kits from the material cart.", loc.materialCart.id, loc.materialCart.loc)
  local harvestEnergy =
    NpcStep:new(helper, "Harvest Guthixian energy from the energy spring.", npc.energySpring.id, nil, energyForRunesLeft, oneSlot)
  local weaveRunes = ConditionalStep:new(helper, harvestEnergy)
  for i, letter in ipairs(runeLetters) do
    local weaveRune = LocStep:new(
      helper,
      formatStr("Weave the {} rune at the offering cradle.", letter),
      loc.offeringCradle.id,
      loc.offeringCradle.loc,
      energyForARune
    ):makes(id.Obj["QUEST_ZAMORAK_EDICTS_RUNE_" .. letter])
    weaveRunes:addStep(Logic.NOT(runesWoven[i]), weaveRune)
  end
  local placeEffigy = LocStep:new(helper, "Place the effigy on the middle stone circle.", loc.middleCircle.id, loc.middleCircle.loc)
    :addCoords(loc.middleCircle.loc)
  local startRitual = LocStep
    :new(helper, "Start the ritual at the middle stone circle.", loc.middleCircleReady.id, loc.middleCircleReady.loc)
    :addCoords(loc.middleCircleReady.loc)

  local solve = ConditionalStep:new(helper, harvestEnergy)
  for bit, word in pairs(ritual.words) do
    local spell = ConditionalStep:new(helper, placeEffigy)
    for position = 1, #word do
      local letter = word:sub(position, position)
      local runeIds = {}
      for _, colour in ipairs(runeColours) do
        runeIds[#runeIds + 1] = id.Loc["GUTHIXIAN_RUNE_" .. letter .. "_" .. colour]
      end
      local runePlaced = LocRequirement:new(formatStr("{} rune placed", letter), runeIds):addCoords(circles[position].rune)
      local pickRune = WidgetStep:new(
        helper,
        formatStr("Pick the {} rune.", letter),
        { { interfaceId = 597, staticId = 3, categoryId = letter:byte() - 64, dynamicId = 1 } },
        "dynamic"
      )
      local putRune = LocStep:new(
        helper,
        formatStr("Put the {} rune on the {} stone circle, counting clockwise from the west.", letter, circles[position].name),
        loc.stoneCircle.id,
        circles[position].pad
      ):addCoords(circles[position].pad)
      spell:addStep(Logic.AND(addRuneOpen, Logic.NOT(runePlaced)), pickRune):addStep(Logic.NOT(runePlaced), putRune)
    end
    spell:addStep(effigyPlaced, startRitual)
    solve:addStep(Logic.AND(allRunesWoven, WordWanted:new(bit)), spell)
  end
  solve:addStep(energyForRunesLeft, weaveRunes)

  local steps = ConditionalStep:new(
    helper,
    PuzzleWrapperStep:new(
      helper,
      solve,
      "Weave runes from Guthixian energy, spell a word on the stone circles and start the ritual at the middle stone circle."
    )
  ):addStep(effigyLost, replaceEffigy)
  for circle = 1, ritual.circles do
    local circleBuilt = VarRequirement:new(formatStr("QUEST_ZAMORAK_ACT3_PLATFORM_{}_BUILT", circle), 1)
    local buildCircle = LocStep:new(
      helper,
      formatStr("Build the {} stone circle, counting clockwise from the west.", circles[circle].name),
      loc.emptyCircle.id,
      circles[circle].pad,
      kit
    ):addCoords(circles[circle].pad)
    steps:addStep(Logic.AND(kit, Logic.NOT(circleBuilt)), buildCircle):addStep(Logic.NOT(circleBuilt), takeKits)
  end
  return steps
end

return Ritual
