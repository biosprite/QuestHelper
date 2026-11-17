-- The spellbook the player has on.
local Spells = require("src/data/spells")
local VarRequirement = require("src/requirements/var")

---@class SpellbookRequirement
local SpellbookRequirement = {}

-- 0 normal, 1 Ancient, 2 Lunar
local CURRENT_BOOK = "ZAROS_SPELLBOOK"

---@param book integer one of Spells.Book
---@param text string? defaults to "Lunar spellbook" and the like
---@return VarRequirement
function SpellbookRequirement:new(book, text)
  local name = Spells.BookName[book] or tostring(book)
  return VarRequirement:new(CURRENT_BOOK, book, "==", "VarPlayer", text or (name .. " spellbook"))
end

---The spell's book; nil when every book has it
---@param spell Spell
---@return VarRequirement?
function SpellbookRequirement.forSpell(spell)
  if spell.book == Spells.Book.ANY or spell.book == Spells.Book.DUNGEONEERING then return nil end
  return SpellbookRequirement:new(spell.book)
end

---@return integer? the book the player has on, nil before the game says
function SpellbookRequirement.current()
  local v = var.VarPlayer[CURRENT_BOOK]
  return v and type(v.value) == "number" and v.value or nil
end

return SpellbookRequirement
