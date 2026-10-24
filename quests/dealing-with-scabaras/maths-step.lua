-- The archaeologists' comparison question: the options are generated per player, so the answer
-- is worked out from the options on screen rather than authored.
local IfaceWalk = require("src/render/ifacewalk")
local NpcStep = require("src/steps/npc")

---@class DWSMathsStep: NpcStep
---@field private _baseDialog string[] Dialog options that always apply, kept when no answer is known
---@field private _baseText string The authored text, before any answer is appended
---@field private _labelUnwritable boolean? Set when the client refuses the prompt rewrite
---@field private _answerIdx integer? Which typed answer comes next
local DWSMathsStep = setmetatable({}, { __index = NpcStep })
DWSMathsStep.__index = DWSMathsStep

local ANSWER_COLOUR = "990000"

local function strip(s) return tostring(s or ""):gsub("<[^>]*>", " "):gsub("%s+", " ") end

-- the option ends in a full stop, which would otherwise land inside the number
local function num(s) return tonumber((tostring(s):gsub("%.+$", ""))) end

---Evaluate one option, rounding down after a multiply or divide as the quest does.
---@param text string
---@return number?
local function valueOf(text)
  local t = strip(text):lower()

  local a, b = t:match("([%d%.]+)%s+added to%s+([%d%.]+)")
  if a then
    a, b = num(a), num(b)
    if a and b then return a + b end
  end

  a, b = t:match("([%d%.]+)%s+multiplied by%s+([%d%.]+)")
  if a then
    a, b = num(a), num(b)
    if a and b then return math.floor(a * b) end
  end

  a, b = t:match("([%d%.]+)%s+divided by%s+([%d%.]+)")
  if a then
    a, b = num(a), num(b)
    if a and b and b ~= 0 then return math.floor(a / b) end
  end

  a, b = t:match("([%d%.]+)%s+subtracted from%s+([%d%.]+)")
  if a then
    a, b = num(a), num(b)
    if a and b then return b - a end
  end

  return nil
end

---The three answers, worked out from your own levels the way the trial does: the largest of the
---combat pairings, that plus Defence and Constitution, then a quarter of it rounded down.
---@return string? pick
---@return integer[]?
function DWSMathsStep.answersFromStats()
  if not Player.IsAvailable() then return nil, nil end

  -- the enum is spelled inconsistently in the docs and health has two names, so try each and
  -- give up quietly rather than hand GetLevelUncapped a nil
  local function levelOf(...)
    for _, name in ipairs({ ... }) do
      local skill = SkillType[name]
      if skill ~= nil then
        local v = Player.GetLevelUncapped(skill)
        if type(v) == "number" then return v end
      end
    end
    return nil
  end

  local att = levelOf("ATTACK", "Attack")
  local str = levelOf("STRENGTH", "Strength")
  local mag = levelOf("MAGIC", "Magic")
  local rng = levelOf("RANGED", "Ranged", "RANGE", "Range")
  local def = levelOf("DEFENCE", "Defence", "DEFENSE", "Defense")
  local con = levelOf("CONSTITUTION", "Constitution", "HITPOINTS", "Hitpoints")
  local pray = levelOf("PRAYER", "Prayer")
  if not (att and str and mag and rng and def and con and pray) then return nil end

  local melee, magic, ranged = att + str, math.floor(mag * 1.5), math.floor(rng * 2.5)
  local largest = math.max(melee, magic, ranged)
  local pick
  if largest == melee then
    pick = formatStr("{} added to {}", tostring(str), tostring(att))
  elseif largest == magic then
    pick = formatStr("{} multiplied by 1.5", tostring(mag))
  else
    pick = formatStr("{} multiplied by 2.5", tostring(rng))
  end

  -- half a Prayer level of 1 rounds to nothing, so that question is skipped on a fresh account
  local z = largest + def + con
  local half = math.floor(pray / 2)
  local typed = { z }
  if half > 0 then typed[#typed + 1] = z + half end
  typed[#typed + 1] = math.floor((z + half) / 4)

  return pick, typed
end

---The number in a confirmation such as "The answer was indeed 99", i.e. a question just finished.
---@param text string
---@return integer?
function DWSMathsStep.confirmedAnswer(text)
  local n = strip(text):lower():match("answer was[^%d]*(%d+)")
  return n and tonumber(n) or nil
end

---The answer to a typed question such as "What is 72 plus 12 plus 15?", rounding down on a
---divide as the trial asks. Returns nil when the phrasing is not one we can evaluate.
---@param text string
---@return integer?
function DWSMathsStep.answerOf(text)
  local q = strip(text):lower():match("what is ([^?]+)%?")
  if not q then return nil end

  local a, b = q:match("^%s*([%d%.]+)%s+divided by%s+([%d%.]+)%s*$")
  if a and num(b) and num(b) ~= 0 then return math.floor(num(a) / num(b)) end

  a, b = q:match("^%s*([%d%.]+)%s+multiplied by%s+([%d%.]+)%s*$")
  if a and num(b) then return math.floor(num(a) * num(b)) end

  a, b = q:match("^%s*([%d%.]+)%s+minus%s+([%d%.]+)%s*$")
  if a and num(b) then return num(a) - num(b) end

  -- a chain of "plus", which is how the routine question is phrased
  if q:find("plus", 1, true) then
    local total, seen = 0, 0
    for piece in q:gmatch("[%d%.]+") do
      local v = num(piece)
      if not v then return nil end
      total, seen = total + v, seen + 1
    end
    if seen >= 2 then return math.floor(total) end
  end

  return nil
end

---The largest of the options that can be evaluated. The interface also carries titles and names,
---so unreadable entries are ignored; fewer than two readable ones means no confident answer.
---@param texts string[]
---@return string?
function DWSMathsStep.largestOf(texts)
  local best, bestValue, seen = nil, nil, 0
  for _, t in ipairs(texts) do
    local value = valueOf(t)
    if value then
      seen = seen + 1
      if not bestValue or value > bestValue then
        best, bestValue = strip(t), value
      end
    end
  end
  if seen < 2 then return nil end
  return best
end

---Text currently on the given interfaces, with the component it came from.
---@param ifaces integer[]
---@return { comp: any, text: string }[]
local function rowsOf(ifaces)
  local out = {}
  for _, iface in ipairs(ifaces) do
    IfaceWalk.walk(iface, function(comp, parent)
      local c = comp.content
      if type(c) == "string" and c ~= "" then out[#out + 1] = { comp = comp, parent = parent, text = c } end
    end)
  end
  return out
end

---@return string[]
local function optionTexts()
  local out = {}
  for _, r in ipairs(rowsOf({ id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE })) do
    out[#out + 1] = r.text
  end
  return out
end

---@return { comp: any, text: string }[]
local function chatRows()
  return rowsOf({ id.Interface.CHAT_V2_LEFT, id.Interface.CHAT_V2_RIGHT, id.Interface.CHAT_V3, id.Interface.CHAT_V3_OVERLAY })
end

---The "Enter amount:" label, present only while the answer is being typed.
---@return any? component
---@return string? its current text
local function entryLabel()
  for _, r in ipairs(rowsOf({ id.Interface.MESLAYER })) do
    if strip(r.text):lower():find("enter amount", 1, true) then return r.comp, r.text end
  end
  return nil
end

---@param helper Helper
---@param text string
---@param npcIds integer|integer[]
---@param coord CoordGrid?
---@return DWSMathsStep
function DWSMathsStep:new(helper, text, npcIds, coord)
  local s = NpcStep.new(self, helper, text, npcIds, coord)
  s._baseDialog = {}
  s._baseText = text
  return s
end

---Dialog options to keep when the question is not on screen.
---@param ... string
---@return DWSMathsStep
function DWSMathsStep:setBaseDialog(...)
  self._baseDialog = { ... }
  for _, d in ipairs(self._baseDialog) do
    self:addDialogStep(d)
  end
  return self
end

---Highlight the largest option while the question is up, otherwise the authored ones.
---Highlight the largest option while that question is up, and spell out the answer to a typed
---question in the step text, since those have to be entered by hand.
function DWSMathsStep:startUp()
  NpcStep.startUp(self)
  self._answerIdx = 1
end

function DWSMathsStep:refresh()
  NpcStep.refresh(self)

  local pick, typed = DWSMathsStep.answersFromStats()

  local texts = optionTexts()
  local asked = false
  for _, t in ipairs(texts) do
    if strip(t):lower():find("largest number", 1, true) then asked = true end
  end

  if asked then
    -- the multiple-choice question opens every attempt, so seeing it means starting over
    self._answerIdx = 1
    local best = pick or DWSMathsStep.largestOf(texts)
    self.dialogSteps = best and { best } or {}
  else
    self.dialogSteps = self._baseDialog
  end

  local answer
  for _, r in ipairs(chatRows()) do
    answer = answer or DWSMathsStep.answerOf(r.text)
  end
  -- the box stays open across both typed questions, so the confirmation of the first is what
  -- says we have moved on to the second
  local idx = self._answerIdx or 1
  for _, r in ipairs(chatRows()) do
    local done = DWSMathsStep.confirmedAnswer(r.text)
    if done and typed then
      for i, a in ipairs(typed) do
        if a == done and i >= idx then idx = i + 1 end
      end
    end
  end
  self._answerIdx = idx

  local label, labelText = entryLabel()
  if label and not answer and typed then answer = typed[idx] end

  if label and answer and labelText and not labelText:find(tostring(answer), 1, true) then
    local ok = pcall(function()
      label.content = formatStr("Enter amount <col={}>{}</col>:", ANSWER_COLOUR, tostring(answer))
      label.font = id.Font.MUSEO_SANS_15PT_BOLD
    end)
    if not ok then self._labelUnwritable = true end
  end

  if asked and pick then
    self.text = { formatStr("{} Pick '{}'.", self._baseText, pick) }
  elseif answer then
    self.text = { formatStr("{} Type {}.", self._baseText, tostring(answer)) }
  elseif pick and typed then
    self.text = { formatStr("{} Pick '{}', then type {}.", self._baseText, pick, table.concat(typed, ", then ")) }
  else
    self.text = { self._baseText }
  end
end

DWSMathsStep.valueOf = valueOf

return DWSMathsStep
