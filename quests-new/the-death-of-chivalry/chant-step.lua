local GrimoireStep = require("quests-new/the-death-of-chivalry/grimoire-step")
local IfaceWalk = require("src/render/ifacewalk")
local LocStep = require("src/steps/loc")
local Requirement = require("src/requirements/requirement")

local CANDLE_STANDS = {
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_MELTED,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_UNLIT,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_LIT,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_MELTED_OFFSET,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_UNLIT_OFFSET,
  id.Loc.OWEN1_BKF_2013_RITUAL_CANDLE_LIT_OFFSET,
}
local ORDINALS = { "first", "second", "third" }

---@class WordAsked: Requirement
---@field private _fn fun(): boolean
local WordAsked = setmetatable({}, Requirement)
WordAsked.__index = WordAsked

---@generic T
---@param self T
---@param text string
---@param fn fun(): boolean
---@return T
function WordAsked:new(text, fn)
  local r = Requirement.new(self, text)
  r._fn = fn
  return r
end

function WordAsked:_check() return self._fn() end

---One candle of the ritual. The incantation is per player, so the step lights the default wording
---until the grimoire has been read. Which word to light comes off the option box's own title.
---@class ChantStep: LocStep
---@field private _asked string the option box title, lowercased, or "" while none is open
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
  s._asked = ""
  s._candle = n
  s._askedForAnother = {}
  for i, ordinal in ipairs(ORDINALS) do
    s._askedForAnother[i] = WordAsked:new(ordinal .. " word", function() return s._asked ~= "" and not s._asked:find(ordinal, 1, true) end)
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

function ChantStep:render(overlay)
  self:readThePage()
  self._asked = ""
  IfaceWalk.walk(id.Interface.CHOICE_V2, function(comp)
    local title = comp.content
    if type(title) == "string" and title:find("word of power") then self._asked = title:lower() end
  end)
  LocStep.render(self, overlay)
end

return ChantStep
