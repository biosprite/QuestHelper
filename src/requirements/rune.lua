-- Runes for a spell, counted as the game counts them for a cast.
local ItemRequirement = require("src/requirements/item")

---@class RuneRequirement: ItemRequirement
---@field rune string AIR, WATER, COSMIC and so on
local RuneRequirement = setmetatable({}, ItemRequirement)
RuneRequirement.__index = RuneRequirement

-- each rune's item
local ITEMS = {
  AIR = "AIRRUNE",
  WATER = "WATERRUNE",
  EARTH = "EARTHRUNE",
  FIRE = "FIRERUNE",
  MIND = "MINDRUNE",
  BODY = "BODYRUNE",
  CHAOS = "CHAOSRUNE",
  DEATH = "DEATHRUNE",
  BLOOD = "BLOODRUNE",
  SOUL = "SOULRUNE",
  ASTRAL = "ASTRALRUNE",
  NATURE = "NATURERUNE",
  COSMIC = "COSMICRUNE",
  LAW = "LAWRUNE",
  ARMADYL = "MAH5_ARMADYL_RUNE",
  TIME = "TIMERUNE",
}
-- what an equipped staff's element counts as
local ENDLESS = 10000000

---@generic T: RuneRequirement
---@param self T
---@param rune string AIR, WATER, COSMIC and so on
---@param count integer
---@return T
function RuneRequirement:new(rune, count)
  local name = rune:sub(1, 1) .. rune:sub(2):lower() .. (count == 1 and " rune" or " runes")
  local r = ItemRequirement.new(self, name, id.Obj[ITEMS[rune]], count)
  r.rune, r.countOfOne = rune, true
  return r
end

---A spell's rune requirements
---@param spell { runes: table<string, integer>? } a Spell, or just a cost
---@param times integer?
---@return RuneRequirement[]
function RuneRequirement.forSpell(spell, times)
  local out = {}
  for rune, count in pairs(spell.runes or {}) do
    if ITEMS[rune] then out[#out + 1] = RuneRequirement:new(rune, count * (times or 1)) end
  end
  table.sort(out, function(a, b) return a.rune < b.rune end)
  return out
end

---Counts as the client does
---@param includeInventory boolean?
---@param sources table?
---@return integer?
---@return boolean toolbelt
function RuneRequirement:totalCount(includeInventory, sources)
  local own, toolbelt = ItemRequirement.totalCount(self, includeInventory, sources)
  local v = var.VarClient["COMBATV2_RUNECOUNT_" .. self.rune]
  local usable = v and v.value
  if type(usable) ~= "number" then return own, toolbelt end
  -- staff: show as enough
  if usable >= ENDLESS then return math.max(own or 0, self.qty), toolbelt end
  return math.max(own or 0, usable), toolbelt
end

return RuneRequirement
