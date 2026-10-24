local GrimoireStep = require("quests/the-death-of-chivalry/grimoire-step")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local WidgetTextRequirement = require("src/requirements/widgettext")

local CANDLE_STANDS = {
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_MELTED,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_UNLIT,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_LIT,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_MELTED_OFFSET,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_UNLIT_OFFSET,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_LIT_OFFSET,
}
local ORDINALS = { "first", "second", "third" }

local CHOICE = { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }

---A box is up asking for one of the words. The words are on offer in the same box, so an ordinal
---on its own would match one of them instead of the title.
local ASKED = WidgetTextRequirement:new("interface", CHOICE, { "word of power" }, false, false)

---@param ordinal string
---@return Requirement
local function askedForAnother(ordinal)
  local mine = WidgetTextRequirement:new("interface", CHOICE, { ordinal .. " word" }, false, false)
  return Logic.AND(ASKED, Logic.NOT(mine))
end

---One candle of the ritual. The incantation is per player, so the step lights the default wording
---until the grimoire has been read. Which word to light comes off the option box's own title.
---@class ChantStep: LocStep
---@field private _spoken string? the phrase the dialogue lines were last built from
---@field private _askedForAnother Requirement[] one per ordinal, met once that word has been asked for
---@field private _candle integer which of the three candles this is
local ChantStep = setmetatable({}, LocStep)
ChantStep.__index = ChantStep

ChantStep.INCANTATION = {}

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param stand CoordGrid
---@param n integer which of the three candles this is
---@return T
function ChantStep:new(helper, text, stand, n)
  local s = LocStep.new(self, helper, text, CANDLE_STANDS, stand)
  s:addCoords(stand)
  s._candle = n
  s._askedForAnother = {}
  for i, ordinal in ipairs(ORDINALS) do
    s._askedForAnother[i] = askedForAnother(ordinal)
  end
  s:speak(ChantStep.INCANTATION[n])
  return s
end

---Rebuild the dialogue lines from a phrase, one line per word, each retiring as it is asked for.
---@param phrase string
function ChantStep:speak(phrase)
  if phrase == self._spoken then return end
  self.dialogSteps, self._dialogExclusions, self._spoken = {}, nil, phrase
  local i = 0
  for word in phrase:gmatch("%a+") do
    i = i + 1
    self:addDialogStepWithExclusion(word .. ".", self._askedForAnother[i])
  end
end

function ChantStep:readThePage()
  local helper = self.helper --[[@as TheDeathOfChivalry]]
  GrimoireStep.readPage(helper)
  self:speak(helper.incantation[self._candle])
end

function ChantStep:updateDetection()
  LocStep.updateDetection(self)
  self:readThePage()
end

return ChantStep
