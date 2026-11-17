-- Boxes the Magic tab, book tab, then spell.
local ComponentBox = require("src/render/componentbox")
local Settings = require("src/core/settings")
local SpellbookRequirement = require("src/requirements/spellbook")
local Spells = require("src/data/spells")
local WidgetHighlight = require("src/render/widgethighlight")

local get, showing, boxOn = ComponentBox.get, ComponentBox.showing, ComponentBox.on

---@class MagicBook
---@field slots integer the layer each spell's slot is built in, its dynamicID the spell's id
---@field tabs integer? the layer of tab buttons

---@class SpellHighlight
---@field books MagicBook[]?
---@field buttonsIn integer[]? the panels' tab rows, where a Magic tab can sit
---@field private _buttonIcons table<integer, boolean>?
---@field private _rowsWithTab integer[]? the tab rows the Magic tab was last found in
---@field private _sinceReread number seconds since every tab row was read
---@field private _boxes WidgetHighlight
---@field private _time number
local SpellHighlight = {}
SpellHighlight.__index = SpellHighlight

-- apart from dialogue's 224 and Make-X's 225
local BOX_CATEGORY = 226
-- each tab button's icon
local TAB_ICONS = {
  [Spells.Tab.ABILITY] = id.Sprite.COMBATV2_ABILITY_TAB_ICONS_3,
  [Spells.Tab.COMBAT] = id.Sprite.AIF_MAGIC_STANDARD_ICONS_35,
  [Spells.Tab.TELEPORT] = id.Sprite.AIF_MAGIC_STANDARD_ICONS_1,
  [Spells.Tab.SKILLING] = id.Sprite.AIF_MAGIC_STANDARD_ICONS_47,
}
-- window and panel, whole or single tab
local BOOK_NAMES = {
  "TOPLEVEL_V2_WINDOW_ABILITY_BOOK_MAGIC",
  "TOPLEVEL_V2_PARENT_SUBOVERLAY_ABILITY_BOOK_MAGIC",
  "TOPLEVEL_V2_WINDOW_ABILITY_BOOK_MAGIC_ABILITY",
  "TOPLEVEL_V2_WINDOW_ABILITY_BOOK_MAGIC_COMBAT",
  "TOPLEVEL_V2_WINDOW_ABILITY_BOOK_MAGIC_SKILLING",
  "TOPLEVEL_V2_WINDOW_ABILITY_BOOK_MAGIC_TELEPORT",
  "TOPLEVEL_V2_PARENT_SUBOVERLAY_ABILITY_BOOK_MAGIC_ABILITY",
  "TOPLEVEL_V2_PARENT_SUBOVERLAY_ABILITY_BOOK_MAGIC_COMBAT",
  "TOPLEVEL_V2_PARENT_SUBOVERLAY_ABILITY_BOOK_MAGIC_SKILLING",
  "TOPLEVEL_V2_PARENT_SUBOVERLAY_ABILITY_BOOK_MAGIC_TELEPORT",
}

---Book component ids, read on first use
---@return MagicBook[]
local function knownBooks()
  local out = {}
  for _, name in ipairs(BOOK_NAMES) do
    local slots = id.Component[name .. "__ABILITIES_LAYER"]
    if type(slots) == "number" then out[#out + 1] = { slots = slots, tabs = id.Component[name .. "__CATEGORY_BUTTONS_LAYER"] } end
  end
  return out
end

---@generic T
---@param self T
---@param opts {books: MagicBook[]?, buttonsIn: integer[]?}?
---@return T
function SpellHighlight:new(opts)
  return setmetatable({
    books = opts and opts.books,
    buttonsIn = opts and opts.buttonsIn,
    _boxes = WidgetHighlight:new({ category = BOX_CATEGORY }),
    _time = 0,
    _sinceReread = 0,
  }, self)
end

---The first showing child that matches
---@param list ui.ComponentCollection
---@param matches fun(c: ui.Component): boolean
---@return ui.Component?
local function childWhere(list, matches)
  local found = nil
  list:IterateDynamicComponents(function(c)
    if c.categoryID ~= BOX_CATEGORY and matches(c) and showing(c) then found = c end
    return found ~= nil
  end)
  return found
end

---Spell slot, else its tab button
---@param book MagicBook
---@param spell Spell
---@param out table[]
---@return boolean open the book is showing
local function targetsIn(book, spell, out)
  local slots = get(book.slots) --[[@as ui.ComponentCollection?]]
  if not showing(slots) then return false end
  ---@cast slots ui.ComponentCollection

  local slot = childWhere(slots, function(c) return c.dynamicID == spell.id end)
  if slot then
    out[#out + 1] = boxOn(slots, slot)
    return true
  end

  local tabs = get(book.tabs) --[[@as ui.ComponentCollection?]]
  local icon = TAB_ICONS[spell.tab]
  if not (icon and showing(tabs)) then return true end
  ---@cast tabs ui.ComponentCollection
  local button = childWhere(tabs, function(c)
    return (c --[[@as ui.Sprite]]).spriteID == icon
  end)
  if button then out[#out + 1] = boxOn(tabs, button) end
  return true
end

-- each panel's tab row
local TAB_ROWS = {
  "INVENTORY_WINDOW_TABS",
  "WORN_WINDOW_TABS",
  "LORE_WINDOW_TABS",
  "PRAYER_WINDOW_TABS",
  "ABILITY_WINDOW_TABS_MELEE",
  "ABILITY_WINDOW_TABS_RANGED",
  "ABILITY_WINDOW_TABS_MAGIC",
  "ABILITY_WINDOW_TABS_MAGIC_ABILITY",
  "ABILITY_WINDOW_TABS_MAGIC_COMBAT",
  "ABILITY_WINDOW_TABS_MAGIC_TELEPORT",
  "ABILITY_WINDOW_TABS_MAGIC_SKILLING",
  "ABILITY_WINDOW_TABS_NECROMANCY",
  "ABILITY_WINDOW_TABS_NECROMANCY_ABILITIES",
  "ABILITY_WINDOW_TABS_NECROMANCY_SPELLS",
  "ABILITY_WINDOW_TABS_DEFCON",
  "ABILITY_WINDOW_TABS_DEFENCE",
  "ABILITY_WINDOW_TABS_CONSTITUTION",
  "MINIGAME_WINDOW_TABS",
  "STATS_WINDOW_TABS",
  "MUSIC_WINDOW_TABS",
  "TWITCH_WINDOW_TABS",
  "TWITCH_CHAT_WINDOW_TABS",
  "TELEMETRY_WINDOW_TABS",
  "DROPLOG_WINDOW_TABS",
  "GRAPH_WINDOW_TABS",
  "QUESTLIST_WINDOW_TABS",
  "CHEEVO_TRACKER_WINDOW_TABS",
  "CHEEVO_PATHS_WINDOW_TABS",
  "EMOTES_WINDOW_TABS",
  "CHAT_WINDOW_TABS",
  "CHAT_WINDOW_TABS_2",
  "CHAT_WINDOW_TABS_3",
  "CHAT_WINDOW_TABS_4",
  "CHAT_WINDOW_TABS_5",
  "CHAT_WINDOW_TABS_6",
  "CHAT_WINDOW_TABS_8",
  "CHAT_WINDOW_TABS_GROUP_IRONMAN",
  "FRIENDS_LIST_WINDOW_TABS",
  "CLAN_LIST_WINDOW_TABS",
  "GROUP_LIST_WINDOW_TABS",
  "GROUP_IRONMAN_LIST_WINDOW_TABS",
  "NOTES_WINDOW_TABS",
  "FRIENDSCHAT_WINDOW_TABS",
  "PLUGIN_CONTENT_WINDOW_TABS",
  "PARENT_WINDOW_TABS",
}

---Tab row component ids, read on first use
---@return integer[]
local function knownTabRows()
  local out = {}
  for _, name in ipairs(TAB_ROWS) do
    local row = id.Component["TOPLEVEL_V2__" .. name]
    if type(row) == "number" then out[#out + 1] = row end
  end
  return out
end

-- seconds between reads of every panel's tab row
local ROW_REREAD = 0.5

---@param packed integer
---@param icons table<integer, boolean>
---@return table? box
local function magicTabIn(packed, icons)
  local row = get(packed) --[[@as ui.ComponentCollection?]]
  if not showing(row) then return nil end
  ---@cast row ui.ComponentCollection
  local tab = childWhere(row, function(c)
    local sprite = (c --[[@as ui.Sprite]]).spriteID
    return icons[sprite] == true
  end)
  return tab and boxOn(row, tab)
end

---Boxes the Magic tab in any panel
---@param out table[]
---@param dt number
function SpellHighlight:_buttonTargets(out, dt)
  local S = id.Sprite
  self._buttonIcons = self._buttonIcons or { [S.ABILITY_ICON_MAGIC_BOOK_24PX] = true, [S.ABILITY_ICON_MAGIC_BOOK_24PX_INACTIVE] = true }
  self._sinceReread = self._sinceReread + dt
  local rows = self._rowsWithTab
  if self._sinceReread >= ROW_REREAD then rows = nil end
  if not rows then
    rows = self.buttonsIn or knownTabRows()
    self.buttonsIn, self._sinceReread = rows, 0
  end

  local found = {}
  for _, packed in ipairs(rows) do
    local box = magicTabIn(packed, self._buttonIcons)
    if box then
      out[#out + 1] = box
      found[#found + 1] = packed
    end
  end
  self._rowsWithTab = found
end

---Whether the player's book has the spell
---@param spell Spell
---@return boolean
local function onRightBook(spell)
  if not SpellbookRequirement.forSpell(spell) then return true end
  local current = SpellbookRequirement.current()
  return current == nil or current == spell.book
end

---Boxes the spell or its tab in any open Magic book
---@param spell Spell?
---@param dt number?
function SpellHighlight:highlight(spell, dt)
  if not spell or not Settings.get("widgets") or not onRightBook(spell) then return self:hideAll() end
  self.books = self.books or knownBooks()
  dt = dt or 0.016

  local targets, open = {}, false
  for _, book in ipairs(self.books) do
    open = targetsIn(book, spell, targets) or open
  end
  if open then
    self._rowsWithTab = nil
  else
    self:_buttonTargets(targets, dt)
  end

  self._time = self._time + dt
  ComponentBox.showOnly(self._boxes, targets, self._time)
end

---@return nil
function SpellHighlight:hideAll()
  self._rowsWithTab = nil
  self._boxes:resetCache()
end

return SpellHighlight
