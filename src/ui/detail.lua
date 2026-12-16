local Coords = require("src/coords")
local Distance = require("src/game/distance")
local Layout = require("src/ui/layout")
local Lodestones = require("src/data/lodestones")
local RegionMap = require("src/game/regionmap")
local RequirementsData = require("src/ui/overview/requirements_data")
local Settings = require("src/core/settings")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")
local Util = require("src/util")

local MARGIN_X = 12
-- tiles before a teleport is worth it
local FAR = 64
-- tiles a lodestone must save
local SAVES = 32

---Lodestone to suggest for a step.
---@param leaf Step | DetailedStep
---@return Lodestone?
local function lodestoneFor(leaf)
  local tele = leaf.tele
  if not tele or not Settings.get("teleports") then return nil end
  ---@cast leaf DetailedStep
  local chosen = tele ~= true and tele or nil
  local target = leaf.coord or chosen
  if target == nil or Coords.isRegionPoint(target) then return nil end
  ---@cast target -RegionRelativePoint
  local player = Player.IsAvailable() and Player.GetEntity()
  if not player then return nil end
  -- an instance counts as far from everything
  local walk = RegionMap.isRegion() and math.huge or Distance.chebyshev(player.coordGrid, target)
  if walk <= FAR then return nil end

  local lodestone, fromLodestone
  if chosen then
    if not Lodestones.unlocked(chosen) then return nil end
    lodestone, fromLodestone = chosen, Distance.chebyshev(chosen, target)
  else
    lodestone, fromLodestone = Lodestones.nearestTo(target, true)
  end
  if not lodestone or fromLodestone > walk - SAVES then return nil end
  return lodestone
end

---An item requirement's icon; the width used.
---@param parent ui.ComponentCollection
---@param req Requirement
---@param x number
---@param y number line top
---@return number
local function itemIcon(parent, req, x, y)
  local objectID = req:getDisplayItemId()
  if not Settings.get("requirementIcons") or not objectID then return 0 end
  local icon = ui.Sprite.new(parent)
  icon:SetSize(Style.SPRITE_SIZE, Style.SPRITE_SIZE)
  icon:SetPos(x, y + Style.LINE_H / 2 - Style.SPRITE_SIZE / 2)
  icon:SetAssociatedObject(objectID)
  -- quantity sets the stack's look
  icon.associatedObjectQuantity = (req--[[@as ItemRequirement]]).qty or 1
  icon.associatedObjectQuantityMode = ui.ObjectQuantityDisplayMode.NEVER
  return Style.SPRITE_SIZE + 2
end

-- native icon slot, top left first
local SLOT_PIECES = {
  id.Sprite.RS3_ICON_SLOT_0,
  id.Sprite.RS3_ICON_SLOT_1,
  id.Sprite.RS3_ICON_SLOT_2,
  id.Sprite.RS3_ICON_SLOT_3,
  id.Sprite.RS3_ICON_SLOT_4,
  id.Sprite.RS3_ICON_SLOT_5,
  id.Sprite.RS3_ICON_SLOT_6,
  id.Sprite.RS3_ICON_SLOT_7,
  id.Sprite.RS3_ICON_SLOT_8,
}
local SLOT_CORNER = 10
-- gap between the slot edge and the crest
local SLOT_INSET = 2

---Slot piece offset and length.
---@param i integer 0, 1 or 2
---@param size number
---@return number, number
local function slotBand(i, size)
  if i == 0 then return 0, SLOT_CORNER end
  if i == 1 then return SLOT_CORNER, size - SLOT_CORNER * 2 end
  return size - SLOT_CORNER, SLOT_CORNER
end

---Lodestone crest in a slot, named on hover.
---@param parent ui.ComponentCollection
---@param lodestone Lodestone
---@param y number slot top
---@return number size
local function crest(parent, lodestone, y)
  local size = Style.SPRITE_SIZE + SLOT_INSET * 2
  local slot = ui.Layer.new(parent)
  slot:SetPos(MARGIN_X, y)
  slot:SetSize(size, size)
  for i, spriteID in ipairs(SLOT_PIECES) do
    local x, w = slotBand((i - 1) % 3, size)
    local top, h = slotBand((i - 1) // 3, size)
    local piece = ui.Sprite.new(slot)
    piece:SetPos(x, top)
    piece:SetSize(w, h)
    piece.spriteID = spriteID
    piece.clickthrough = true
  end
  local icon = ui.Sprite.new(slot)
  icon:SetPos(SLOT_INSET, SLOT_INSET)
  icon:SetSize(Style.SPRITE_SIZE, Style.SPRITE_SIZE)
  icon.spriteID = lodestone.sprite
  icon.clickthrough = true
  prettyui.Tooltip.attach(slot, parent, lodestone.name .. " lodestone")
  return size
end

---DetailUI is the UI containing the detailed current step, if active
---@class DetailUI
---@field root ui.GroupBox
---@field scroll table prettyui.Scroll
---@field helper Helper?
---@field private _currSig string?
---@field private _y integer
---@field private _lodestone Lodestone? the one the panel names
---@field private _shown any[]? what the built step reads, from describe
---@field onContentHeight fun(height: integer)? told how tall a built step is
local DetailUI = {}

function DetailUI:init(root, helper)
  -- the old view died with its window
  if root ~= self.root then self.scroll = nil end
  self.root = root

  self.helper = helper
  self.y = 0

  self:refresh()
end

function DetailUI:activateHelper(helper)
  self.helper = helper
  self:refresh()
end

function DetailUI:deactivateHelper()
  self.helper = nil
  self:refresh()
end

function DetailUI:refresh()
  -- Destroy the view first so the window unregisters its scrollbar overlay.
  if self.scroll then self.scroll:Destroy() end
  self.root:DeleteAll()
  self:buildBody()
end

function DetailUI:relayout()
  if self.root.width == self.scroll.width then
    self.scroll.root:SetHeight(self.root.height)
    self.scroll:SetContentHeight(self.y > 0 and self.y or self.root.height)
    return
  end

  local position = self.scroll.scrollY
  self:refresh()
  self.scroll:SetScrollPosition(position)
end

---Redraws when the step changed or reads differently
function DetailUI:onRequirementsChanged()
  local shown = self:_describe()
  if shown and Util.same(shown, self._shown) then return end
  self:refresh()
end

---Redraws when moving changed the lodestone hint.
function DetailUI:refreshLodestone()
  local leaf = self.helper and self.helper:getCurrentLeaf()
  local lodestone = leaf and lodestoneFor(leaf) or nil
  if lodestone == self._lodestone then return end

  local position = self.scroll.scrollY
  self:refresh()
  self.scroll:SetScrollPosition(position)
end

---@private
---@return string?
function DetailUI:getText()
  if not self.helper then return nil end

  if self.helper:isComplete() then return "Quest Complete!" end

  local leaf = self.helper:getCurrentLeaf()
  if not leaf then return nil end

  return leaf:getActiveText()
end

---@param list Requirement[]?
---@return Requirement[]
local function visibleOnly(list)
  local out = {}
  for _, r in ipairs(list or {}) do
    if r:shouldDisplay() then out[#out + 1] = r end
  end
  return out
end

---@param req Requirement
---@return string
local function requirementText(req)
  local text = req:getDisplayText()
  local quantity = RequirementsData.countText(req)

  if quantity then text = formatStr("{} {}", text, quantity) end
  local _, label = RequirementsData.bankState(req)
  return label and text .. " (" .. label .. ")" or text
end

---Adds what each requirement's row shows, then its dropdown's
---@param reqs Requirement[]
---@param out any[]
local function describe(reqs, out)
  for _, req in ipairs(reqs) do
    local n = #out
    out[n + 1], out[n + 2], out[n + 3] = req, requirementText(req), req:check() or false
    out[n + 4], out[n + 5] = RequirementsData.bankState(req), req:getNote() or false
    out[n + 6] = req:getDisplayItemId() or false
    describe(RequirementsData.dropdownParts(req) or {}, out)
  end
end

---Everything the step shows, nil without one
---@return any[]?
---@private
function DetailUI:_describe()
  local leaf = self.helper and self.helper:getCurrentLeaf()
  if not leaf then return nil end
  local reqs, recommended = self.helper:getActiveRequirements()
  local out = { leaf, leaf:getActiveText() or false, self.helper:getWarning() or false }
  describe(visibleOnly(reqs), out)
  out[#out + 1] = "recommended"
  describe(visibleOnly(recommended), out)
  return out
end

---A requirement's row, and its note while unmet
---@param req Requirement
---@param x number
---@param prefix string?
---@param open boolean? an open dropdown, whose rows say its note
---@return number height
---@private
function DetailUI:_reqRow(req, x, prefix, open)
  local met = req:check()
  local col = RequirementsData.bankState(req) and Style.NOTE or Style.metColour(met)
  local swatch = ui.Rectangle.new(self.scroll.content)
  swatch.fill = true
  swatch:SetSize(Style.SWATCH, Style.SWATCH)
  swatch:SetPos(x, self.y + Style.LINE_H / 2 - Style.SWATCH / 2)
  swatch.colour = col
  local iconW = itemIcon(self.scroll.content, req, x + 12, self.y)

  local height = TextLayout.drawWrapped(
    self.scroll.content,
    Layout.txtCfg,
    x + 12 + iconW,
    self.y,
    self.scroll.width - MARGIN_X * 2 - x - iconW,
    (prefix or "") .. requirementText(req),
    col,
    Style.LINE_H
  )
  local note = not (met or open) and req:getNote()
  if note then
    height = height
      + TextLayout.drawWrapped(
        self.scroll.content,
        Layout.txtCfg,
        x + 24,
        self.y + height,
        self.scroll.width - MARGIN_X * 2 - x - 12,
        "- " .. note,
        Style.NOTE,
        Style.LINE_H
      )
  end
  return height
end

---A composite as a dropdown of its parts
---@param req Requirement
---@param parts Requirement[]
---@param nested boolean? a spell inside another dropdown
---@private
function DetailUI:_dropdown(req, parts, nested)
  self._opened = self._opened or setmetatable({}, { __mode = "k" })
  local top, x = self.y, nested and 28 or 12
  local open = self._opened[req]
  -- a nested spell starts closed
  if open == nil then open = not nested and not req:check() end

  local height = self:_reqRow(req, x, open and "- " or "+ ", open)
  local hover = ui.Rectangle.new(self.scroll.content)
  hover:SetPos(0, top)
  hover:SetSize(0, height, 1)
  hover.fill, hover.colour, hover.hidden = true, Vector4.new(1, 1, 1, 0.1), true
  local hit = ui.Layer.new(self.scroll.content)
  hit:SetPos(0, top)
  hit:SetSize(0, height, 1)
  hit:Subscribe(ui.Hook.ONMOUSEOVER, function() hover.hidden = false end)
  hit:Subscribe(ui.Hook.ONMOUSELEAVE, function() hover.hidden = true end)
  hit:Subscribe(ui.Hook.ONCLICK, function()
    self._opened[req] = not open
    local position = self.scroll.scrollY
    self:refresh()
    self.scroll:SetScrollPosition(position)
  end)
  self.y = top + height

  if not open then return end
  for _, part in ipairs(parts) do
    local inner = not nested and (part --[[@as SpellRequirement]]).spell and RequirementsData.dropdownParts(part)
    if inner then
      self:_dropdown(part, inner, true)
    else
      self.y = self.y + self:_reqRow(part, x + 16)
    end
  end
end

---@param reqs Requirement[]
---@param title string
---@private
function DetailUI:_reqList(reqs, title)
  if #reqs == 0 then return end
  self.y = self.y
    + TextLayout.drawWrapped(
      self.scroll.content,
      Layout.txtCfg,
      12,
      self.y,
      self.scroll.width - MARGIN_X * 2,
      title,
      Style.StepPalette[Style.StepStatus.TODO].text,
      Style.LINE_H
    )

  for _, req in ipairs(reqs) do
    local parts = RequirementsData.dropdownParts(req)
    if parts then
      self:_dropdown(req, parts)
    else
      self.y = self.y + self:_reqRow(req, 12)
    end
  end
end

---@param reqs Requirement[]
---@param recommended Requirement[]
---@private
function DetailUI:buildReqs(reqs, recommended)
  self:_reqList(visibleOnly(reqs), "Required:")
  self:_reqList(visibleOnly(recommended), "Recommended:")

  local divider = ui.Line.new(self.scroll.content)
  divider:SetSize(0, 0, 1)
  divider:SetPos(0, self.y + 1)
  divider.width = 1
  divider.colour = Style.Col.divider

  self.y = self.y + 2
end

---@param leaf Step
---@private
function DetailUI:buildText(leaf)
  local warning = self.helper and self.helper:getWarning()
  if warning and warning ~= "" then
    local height = TextLayout.drawWrapped(
      self.scroll.content,
      Layout.txtCfg,
      12,
      self.y,
      self.scroll.width - MARGIN_X * 2,
      warning,
      Style.NOTE,
      Style.LINE_H
    )
    self.y = self.y + height + Style.LINE_H
  end
  local txt = leaf:getActiveText()
  if not txt then
    TextLayout.drawWrapped(
      self.scroll.content,
      Layout.txtCfg,
      12,
      self.y,
      self.scroll.width - MARGIN_X * 2,
      "No guidance is available.",
      Style.StepPalette[Style.StepStatus.TODO].text,
      Style.LINE_H
    )
    self._currSig = nil
    return
  end

  local x, top, bottom = MARGIN_X, self.y, self.y
  if self._lodestone then
    local size = crest(self.scroll.content, self._lodestone, self.y + 2)
    x = x + size + 4
    -- first line level with the slot
    top = self.y + 2 + (size - Style.LINE_H) // 2
    bottom = self.y + size + 4
  end
  local y = TextLayout.drawWrapped(
    self.scroll.content,
    Layout.txtCfg,
    x,
    top,
    self.scroll.width - x - MARGIN_X,
    txt or "No guidance is available.",
    Style.StepPalette[Style.StepStatus.TODO].text,
    Style.LINE_H
  )

  self._currSig = txt or ""
  self.y = math.max(top + y, bottom)
end

function DetailUI:buildBody()
  self.scroll = prettyui.SimpleView.new(self.root, {
    x = 0,
    y = 0,
    width = self.root.width,
    height = self.root.height,
    contentHeight = self.root.height,
    scrollStep = 40,
  })

  self.y = 0
  self._lodestone = nil
  self._shown = self:_describe()
  if not self.helper then
    TextLayout.drawWrapped(
      self.scroll.content,
      Layout.txtCfg,
      12,
      self.y,
      self.scroll.width - MARGIN_X * 2,
      "No helper is active, select one to get started.",
      Style.StepPalette[Style.StepStatus.TODO].text,
      Style.LINE_H
    )
    return
  end

  local leaf = self.helper:getCurrentLeaf()
  if not leaf then
    local text = self.helper:isComplete() and "Quest Complete!"
      or "No step is active. This shouldn't happen, please report this to the development team."
    local txt = ui.Text.new(self.scroll.content)
    txt:SetSize(0, 0, 1, 1)
    txt:SetConfig(Layout.txtCfg)
    txt:AlignTo(ui.AlignMode.CENTRE)
    txt.content = text
    txt.colour = Style.Col.title
    return
  end

  self:buildReqs(self.helper:getActiveRequirements())

  self._lodestone = lodestoneFor(leaf)
  self:buildText(leaf)

  self.scroll:SetContentHeight(self.y)
  if self.onContentHeight then self.onContentHeight(self.y) end
end

function DetailUI:getHeight() return self.y end

return DetailUI
