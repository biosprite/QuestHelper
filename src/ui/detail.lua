local Coords = require("src/coords")
local Distance = require("src/game/distance")
local Layout = require("src/ui/layout")
local Lodestones = require("src/data/lodestones")
local RegionMap = require("src/game/regionmap")
local RequirementsData = require("src/ui/overview/requirements_data")
local Settings = require("src/core/settings")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

local MARGIN_X = 12
-- tiles before a teleport is worth it
local FAR = 64
-- tiles a lodestone must save
local SAVES = 32

---Lodestone to suggest for a step.
---@param leaf Step
---@return Lodestone?
local function lodestoneFor(leaf)
  local tele = rawget(leaf, "tele")
  if not tele or not Settings.get("teleports") or RegionMap.isRegion() then return nil end
  local chosen = tele ~= true and tele or nil
  local target = rawget(leaf, "coord") or chosen
  if target == nil or Coords.isRegionPoint(target) then return nil end
  local player = Player.IsAvailable() and Player.GetEntity()
  if not player then return nil end
  local walk = Distance.chebyshev(player.coordGrid, target)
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
  local ids = (req--[[@as ItemRequirement]]).ids
  if not Settings.get("requirementIcons") or type(ids) ~= "table" or not ids[1] then return 0 end
  local icon = ui.Sprite.new(parent)
  icon:SetSize(Style.SPRITE_SIZE, Style.SPRITE_SIZE)
  icon:SetPos(x, y + Style.LINE_H / 2 - Style.SPRITE_SIZE / 2)
  icon:SetAssociatedObject(ids[1])
  -- quantity sets the stack's look
  icon.associatedObjectQuantity = (req--[[@as ItemRequirement]]).qty or 1
  icon.associatedObjectQuantityMode = ui.ObjectQuantityDisplayMode.NEVER
  return Style.SPRITE_SIZE + 2
end

---DetailUI is the UI containing the detailed current step, if active
---@class DetailUI
---@field root ui.GroupBox
---@field scroll table prettyui.Scroll
---@field helper Helper?
---@field private _currSig string?
---@field private _y integer
---@field private _lodestone Lodestone? the one the panel names
local DetailUI = {}

function DetailUI:init(root, helper)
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
  local quantity = (req--[[@as ItemRequirement]]).getQuantityText and (req--[[@as ItemRequirement]]):getQuantityText()

  if quantity then text = formatStr("{} {}", text, quantity) end
  local _, label = RequirementsData.bankState(req)
  return label and text .. " (" .. label .. ")" or text
end

---@param reqs Requirement[]
---@param recommended Requirement[]
---@private
function DetailUI:buildReqs(reqs, recommended)
  reqs, recommended = visibleOnly(reqs), visibleOnly(recommended)
  if #reqs > 0 then
    local y = TextLayout.drawWrapped(
      self.scroll.content,
      Layout.txtCfg,
      12,
      self.y,
      self.scroll.width - MARGIN_X * 2,
      "Required:",
      Style.StepPalette[Style.StepStatus.TODO].text,
      Style.LINE_H
    )
    self.y = self.y + y
  end

  for _, req in ipairs(reqs) do
    local met = req:check()
    local col = RequirementsData.bankState(req) and Style.NOTE or Style.metColour(met)
    local swatch = ui.Rectangle.new(self.scroll.content)
    swatch.fill = true
    swatch:SetSize(Style.SWATCH, Style.SWATCH)
    swatch:SetPos(12, self.y + Style.LINE_H / 2 - Style.SWATCH / 2)
    swatch.colour = col
    local iconW = itemIcon(self.scroll.content, req, 24, self.y)

    local y = TextLayout.drawWrapped(
      self.scroll.content,
      Layout.txtCfg,
      24 + iconW,
      self.y,
      self.scroll.width - MARGIN_X * 2 - 12 - iconW,
      requirementText(req),
      col,
      Style.LINE_H
    )
    self.y = self.y + y

    local note = not met and req.getNote and req:getNote() or nil
    if note then
      self.y = self.y
        + TextLayout.drawWrapped(
          self.scroll.content,
          Layout.txtCfg,
          36,
          self.y,
          self.scroll.width - MARGIN_X * 2 - 24,
          "- " .. note,
          Style.NOTE,
          Style.LINE_H
        )
    end
  end

  if #recommended > 0 then
    local y = TextLayout.drawWrapped(
      self.scroll.content,
      Layout.txtCfg,
      12,
      self.y,
      self.scroll.width - MARGIN_X * 2,
      "Recommended:",
      Style.StepPalette[Style.StepStatus.TODO].text,
      Style.LINE_H
    )
    self.y = self.y + y
  end

  for _, req in ipairs(recommended) do
    local met = req:check()
    local col = RequirementsData.bankState(req) and Style.NOTE or Style.metColour(met)
    local swatch = ui.Rectangle.new(self.scroll.content)
    swatch.fill = true
    swatch:SetSize(Style.SWATCH, Style.SWATCH)
    swatch:SetPos(12, self.y + Style.LINE_H / 2 - Style.SWATCH / 2)
    swatch.colour = col
    local iconW = itemIcon(self.scroll.content, req, 24, self.y)

    local y = TextLayout.drawWrapped(
      self.scroll.content,
      Layout.txtCfg,
      24 + iconW,
      self.y,
      self.scroll.width - MARGIN_X * 2 - 12 - iconW,
      requirementText(req),
      col,
      Style.LINE_H
    )
    self.y = self.y + y
  end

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

  local y = TextLayout.drawWrapped(
    self.scroll.content,
    Layout.txtCfg,
    12,
    self.y,
    self.scroll.width - MARGIN_X * 2,
    txt or "No guidance is available.",
    Style.StepPalette[Style.StepStatus.TODO].text,
    Style.LINE_H
  )

  self._currSig = txt or ""
  self.y = self.y + y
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

  self:buildReqs(leaf:getRequirements(), leaf:getRecommended())

  self:buildText(leaf)

  self._lodestone = lodestoneFor(leaf)
  if self._lodestone then
    self.y = self.y
      + TextLayout.drawWrapped(
        self.scroll.content,
        Layout.txtCfg,
        12,
        self.y + Style.LINE_H / 2,
        self.scroll.width - MARGIN_X * 2,
        "Teleport to the " .. self._lodestone.name .. " lodestone",
        Style.NOTE,
        Style.LINE_H
      )
      + Style.LINE_H / 2
  end

  self.scroll:SetContentHeight(self.y)
end

function DetailUI:getHeight() return self.y end

return DetailUI
