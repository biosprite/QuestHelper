--- A scrolling list drawn with a screenful of reused rows, which keeps it under the component id limit
local Layout = require("src/ui/layout")
local TextLayout = require("src/ui/text_layout")

local PAD_X = 6
local WHEEL_ROWS = 3
local HEADER_PAD_BOTTOM = 6
local HOVER = Vector4.new(1, 1, 1, 0.2)
local HEADER_FONT = {
  [16] = id.Font.CINZEL_15PT_BOLD,
  [17] = id.Font.CINZEL_18PT_BOLD,
  [20] = id.Font.CINZEL_18PT_BOLD,
  [23] = id.Font.CINZEL_18PT_BOLD,
  [25] = id.Font.CINZEL_18PT_BOLD,
}

---@class QuestRow
---@field text string
---@field colour Vector4
---@field header boolean?
---@field spacer boolean?
---@field indent number?

---@class RowSlot
---@field layer ui.Layer
---@field bg ui.Rectangle
---@field text ui.Text
---@field index integer? the row it shows
---@field version integer? which set of rows that row came from
---@field width number? the width its text was cut to

---@class QuestRows
---@field view table prettyui.SimpleView
---@field rows QuestRow[]
---@field private _version integer goes up with every set
---@field private _rowH integer
---@field private _y integer[]
---@field private _slots RowSlot[]
---@field private _onClick fun(index: integer)
local QuestRows = {}
QuestRows.__index = QuestRows

---@param parent ui.Layer
---@param opts table prettyui.SimpleView options
---@param onClick fun(index: integer)
---@return QuestRows
function QuestRows.new(parent, opts, onClick)
  local self = setmetatable({ rows = {}, _version = 0, _rowH = Layout.txtHeight, _y = {}, _slots = {}, _onClick = onClick }, QuestRows)
  opts.scrollStep = self._rowH * WHEEL_ROWS
  self.view = prettyui.SimpleView.new(parent, opts)
  self.view.isVisible = function() return not parent.hidden end
  -- the scroll calls this on every move
  self.view.onLayout = function() self:_place() end
  return self
end

---Shows these rows, from the top unless keepScroll
---@param rows QuestRow[]
---@param keepScroll boolean?
function QuestRows:set(rows, keepScroll)
  self.rows, self._version = rows, self._version + 1
  local ys, y = {}, 0
  for i, row in ipairs(rows) do
    ys[i] = y
    y = y + (row.header and (self._rowH + HEADER_PAD_BOTTOM) or self._rowH)
  end
  ys[#rows + 1] = y
  self._y = ys
  -- scroll first: one placement pass
  if not keepScroll then self.view:SetScrollPosition(0) end
  self.view:SetContentHeight(y)
end

function QuestRows:refresh() self.view:Refresh() end

function QuestRows:destroy() self.view:Destroy() end

---@private
---@return RowSlot
function QuestRows:_newSlot()
  local layer = ui.Layer.new(self.view.content)
  layer:SetSize(0, self._rowH, 1)
  layer.clickthrough = false

  local bg = ui.Rectangle.new(layer)
  bg:SetSize(0, 0, 1, 1)
  bg.fill = true
  bg.colour = HOVER
  bg.hidden = true
  bg.clickthrough = true

  local text = ui.Text.new(layer)
  text:SetConfig(Layout.detailCfg)
  text:SetPos(PAD_X, 0)
  text:SetSize(-PAD_X * 2, 0, 1, 1)
  text.maxLines = 1
  text.clickthrough = true

  local slot = { layer = layer, bg = bg, text = text }
  layer:Subscribe(ui.Hook.ONMOUSEOVER, function()
    local row = slot.index and self.rows[slot.index]
    if row and not row.header and not row.spacer then bg.hidden = false end
  end)
  layer:Subscribe(ui.Hook.ONMOUSELEAVE, function() bg.hidden = true end)
  layer:Subscribe(ui.Hook.ONCLICK, function()
    local row = slot.index and self.rows[slot.index]
    if row and not row.header and not row.spacer then self._onClick(slot.index) end
    return false
  end)
  layer:Subscribe(ui.Hook.ONSCROLLWHEEL, function(_, delta)
    self.view:ScrollBy(delta * self.view.scrollStep)
    return false
  end)
  return slot
end

---@private
---@param scrollY number
---@return integer
function QuestRows:_firstRow(scrollY)
  local ys = self._y
  local lo, hi = 1, #self.rows
  while lo < hi do
    local mid = (lo + hi) // 2
    if ys[mid + 1] <= scrollY then
      lo = mid + 1
    else
      hi = mid
    end
  end
  return lo
end

---Fills the slots in view, skipping unchanged ones
function QuestRows:_place()
  local view, slots = self.view, self._slots
  for _ = #slots + 1, math.ceil(view.height / self._rowH) + 1 do
    slots[#slots + 1] = self:_newSlot()
  end

  -- slot n stays at row n, else wheel notches double
  local first = self:_firstRow(view.scrollY)
  local width = view.contentWidth - PAD_X * 2
  for n, slot in ipairs(slots) do
    local i = first + n - 1
    if slot.index ~= i or slot.version ~= self._version or slot.width ~= width then self:_fill(slot, i, width) end
  end
end

---@private
---@param slot RowSlot
---@param i integer
---@param width number
function QuestRows:_fill(slot, i, width)
  local row = self.rows[i]
  slot.index, slot.version, slot.width = i, self._version, width
  slot.layer.hidden = row == nil
  if not row then
    slot.bg.hidden = true
    return
  end
  local y = self._y[i] or 0
  local h = (self._y[i + 1] or (y + self._rowH)) - y
  slot.layer:SetPos(0, y)
  slot.layer:SetSize(0, h, 1)
  if row.spacer then
    slot.bg.hidden = true
    slot.text.content = ""
    return
  end
  if row.header then
    local font = HEADER_FONT[self._rowH] or id.Font.CINZEL_18PT_BOLD
    slot.bg.hidden = true
    slot.text.font = font
    slot.text.colour = row.colour or Layout.goldAccent
    slot.text.alignVertical = ui.AlignMode.TOPLEFT
    slot.text:SetPos(PAD_X, 0)
    slot.text:SetSize(-PAD_X * 2, 0, 1, 1)
    slot.text.content = TextLayout.truncate(font, row.text, width)
    return
  end
  local indent = row.indent or 0
  slot.text.font = Layout.detailCfg.font
  slot.text.colour = row.colour
  slot.text.alignVertical = ui.AlignMode.CENTRE
  slot.text:SetPos(PAD_X + indent, 0)
  slot.text:SetSize(-(PAD_X + indent) - PAD_X, 0, 1, 1)
  slot.text.content = TextLayout.truncate(Layout.detailCfg.font, row.text, math.max(1, width - indent))
end

return QuestRows
