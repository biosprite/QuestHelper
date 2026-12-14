-- A spell to cast.
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local RuneRequirement = require("src/requirements/rune")
local SkillRequirement = require("src/requirements/skill")
local SpellbookRequirement = require("src/requirements/spellbook")

---@class SpellRequirement: Composite
---@field spell Spell
---@field times integer how many casts its runes cover
---@field on ItemRequirement? what the spell is cast on
---@field runes table<string, integer>? the runes one cast costs
---@field makes table<integer, ItemRequirement>? each product of a multi-cast, by the piece it comes from
---@field tablet ItemRequirement? tablets that do the casts instead
local SpellRequirement = {}

---Pieces one cast uses
---@param spell Spell
---@param piece integer?
---@return integer
local function piecesPerCast(spell, piece)
  local per = spell.on and spell.on.per
  if not per then return 1 end
  for i, oid in ipairs(spell.on.ids) do
    if oid == piece then return per[i] end
  end
  return 1
end

---Runes for one cast
---@param spell Spell
---@param on ItemRequirement?
---@return table<string, integer>?
local function castCost(spell, on)
  if spell.runes then return spell.runes end
  local costs = spell.on and spell.on.costs
  if not (costs and on and #on.ids == 1) then return nil end
  for i, piece in ipairs(spell.on.ids) do
    if piece == on.ids[1] then return costs[i] end
  end
  return nil
end

---What each piece the cast takes becomes
---@param spell Spell
---@param on ItemRequirement?
---@return table<integer, ItemRequirement>?
local function products(spell, on)
  if not (spell.on and spell.on.makes and on) then return nil end
  local pieces = {}
  for _, oid in ipairs(on.ids) do
    pieces[oid] = true
  end
  local makes = {}
  for i, made in ipairs(spell.on.makes) do
    local piece = spell.on.ids[i]
    if pieces[piece] then makes[made] = ItemRequirement:new("", piece) end
  end
  return next(makes) and makes or nil
end

---Its tablets count as casts
---@param req SpellRequirement
---@param tablet string the id.Obj name
local function acceptTablet(req, tablet)
  local cast = Logic.AND({ table.unpack(req.parts) })
  req.tablet = ItemRequirement:new(("%s tablet"):format(req.spell.name), id.Obj[tablet], req.times)
  -- tablets still need the target item
  local broken = req.on and Logic.AND(req.tablet, req.on) or req.tablet
  local either = Logic.OR(broken, cast)
  req.parts[#req.parts + 1] = req.tablet
  req._check = function() return either:check() end
  req.indeterminate = function() return either:indeterminate() end
end

---@param spell Spell from src/data/spells
---@param times integer? casts, for the runes and targets; 1 when nil
---@param on (integer|ItemRequirement)? the item it is cast on; any the spell takes when nil
---@return SpellRequirement
function SpellRequirement:new(spell, times, on)
  times = times or 1
  local given = type(on) ~= "number" and on or nil
  if type(on) == "number" then
    local obj = config.Obj.FromID(on)
    on = ItemRequirement:new(obj and obj.name or "Item", on, times * piecesPerCast(spell, on))
  elseif not on and spell.on then
    on = ItemRequirement:new(spell.on.name, spell.on.ids, times * piecesPerCast(spell, spell.on.ids[1]))
  end
  ---@cast on ItemRequirement?
  -- worn jewellery cannot be enchanted
  if on and not given then on:includeWorn(false).countOfOne = true end
  local runes = castCost(spell, on)

  local parts = {}
  local book = SpellbookRequirement.forSpell(spell)
  if book then parts[#parts + 1] = book end
  if spell.level > 1 then parts[#parts + 1] = SkillRequirement:new(SkillType.MAGIC, spell.level, false, spell.level .. " Magic") end
  if on then parts[#parts + 1] = on end
  for _, rune in ipairs(RuneRequirement.forSpell({ runes = runes }, times)) do
    parts[#parts + 1] = rune
  end

  -- the count shows the casts
  local req = Logic.AND(parts):setName(spell.name) --[[@as SpellRequirement]]
  req.spell, req.times, req.on, req.runes = spell, times, on, runes
  req.getRunes = SpellRequirement.getRunes
  req.getCasts = SpellRequirement.getCasts
  req.getQuantityText = SpellRequirement.getQuantityText
  if times > 1 then req.makes = products(spell, on) end
  if spell.tablet then acceptTablet(req, spell.tablet) end
  -- no rune icon on a spell's row
  req.getDisplayItemId = function() return nil end
  -- nothing to show for a free spell
  if #parts == 0 then
    req.shouldDisplay = function() return false end
    req.considerForFilter = false
  end
  return req
end

---Runes for that many casts
---@param times integer? casts; its own when nil
---@return RuneRequirement[]
function SpellRequirement:getRunes(times) return RuneRequirement.forSpell({ runes = self.runes }, times or self.times) end

---Casts the runes, target and tablets cover
---@return integer? casts nil when unknown or not limited
function SpellRequirement:getCasts()
  local casts
  for _, part in ipairs(self.parts) do
    local item = part --[[@as RuneRequirement]]
    if item.rune or item == self.on then
      if not item.lastCount then return nil end
      local covers = item.lastCount // (item.qty // self.times)
      casts = math.min(casts or covers, covers)
    end
  end
  if casts and self.tablet then casts = casts + (self.tablet.lastCount or 0) end
  return casts
end

---[casts/needed], as an item shows its count
---@return string?
function SpellRequirement:getQuantityText()
  local casts = self:getCasts()
  if not casts then return nil end
  return formatStr("[{}/{}]", ItemRequirement.abbreviate(casts), self.times)
end

return SpellRequirement
