-- Boxes production window products, then Make.
local ComponentBox = require("src/render/componentbox")
local Settings = require("src/core/settings")
local WidgetHighlight = require("src/render/widgethighlight")

local get, showing, boxOver = ComponentBox.get, ComponentBox.showing, ComponentBox.over

---@class MakeGrid
---@field list integer the container the slots are made in
---@field header integer? the section header that opens it, when it can be shut

---@class MakeWindow
---@field grids MakeGrid[] where the products are
---@field materials MakeGrid[]? where the bars are, in windows that pick one
---@field picked integer? the icon of the product that's picked, where it carries the item
---@field make integer
---@field slider integer? where the minus and plus buttons are built
---@field requested string? the VarPlayer holding the amount chosen
---@field most string? the VarPlayer holding the most the materials make
---@field amount integer? the amount wanted when the step names none
---@field choose integer[] boxed when nothing wanted is listed, the first one showing wins
---@field station string? the VarPlayer holding the station's categories, in Make-X
---@field entries integer? where the open dropdown lists those categories, in the same order
---@field qualities table<integer|"burial", integer>? the + 1 to + 5 buttons, 0 for the base

---@class MakeHighlight
---@field windows MakeWindow[]?
---@field private _boxes WidgetHighlight
---@field private _time number
local MakeHighlight = {}
MakeHighlight.__index = MakeHighlight

-- apart from dialogue's 224 and spells' 226
local BOX_CATEGORY = 225
local SLOT_MAX = 64
-- where the slider builds its parts
local SLIDER_BAR, SLIDER_KNOB = 18, 19
-- the frame behind the picked product
local PICKED = { [id.Sprite.AIF_MAKE_X_UNAVAILABLE_2] = true, [id.Sprite.AIF_MAKE_X_AVAILABLE_2] = true }

---Keeps the ids the client knows
---@param ... integer?
---@return integer[]
local function known(...)
  local out = {}
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    if type(v) == "number" then out[#out + 1] = v end
  end
  return out
end

---Builds smithing's accordion sections
---@param first integer
---@param last integer
---@return MakeGrid[]
local function sections(first, last)
  local C, out = id.Component, {}
  for n = first, last do
    local suffix = n == 0 and "" or "_" .. n
    out[#out + 1] = {
      list = C["MS_SMITHING_MAKEX__ACCORDION_CONTENT_LAYER" .. suffix],
      header = C["MS_SMITHING_MAKEX__ACCORDION_BUTTON_LAYER" .. suffix],
    }
  end
  return out
end

---Window component ids, read on first use
---@return MakeWindow[]
local function knownWindows()
  local C = id.Component
  return {
    {
      grids = { { list = C.MAKEX2012_CONTROLS__ITEMS_LIST } },
      picked = C.MAKEX2012__INFO_ICON,
      make = C.MAKEX2012__MAKE_BUTTON,
      slider = C.MAKEX2012_CONTROLS__SLIDER_BUILD,
      requested = "MAKEX2012_REQUESTEDNUMBER",
      most = "MAKEX2012_MAX",
      amount = 1,
      choose = known(C.MAKEX2012_CONTROLS__STATIC_DROPDOWN, C.MAKEX2012_CONTROLS__DROPDOWN_LAYER_MASTER),
      station = "MAKEX2012_AVAILABLE_RECIPE_LISTS",
      entries = C.TOPLEVEL_V2__DROPDOWN_LIST,
    },
    {
      grids = sections(5, 9),
      materials = sections(0, 4),
      make = C.MS_SMITHING_MAKEX__INFO_MAKE_BUTTON,
      slider = C.MS_SMITHING_MAKEX__SLIDER_BUILD,
      requested = "SMITHING_QUANTITY_SELECTED",
      choose = known(C.MS_SMITHING_MAKEX__INGREDIENT_SELECTION_LAYER),
      qualities = {
        [0] = C.MS_SMITHING_MAKEX__INFO_UPGRADE_BASE_BUTTON,
        [1] = C.MS_SMITHING_MAKEX__INFO_UPGRADE_1_BUTTON,
        [2] = C.MS_SMITHING_MAKEX__INFO_UPGRADE_2_BUTTON,
        [3] = C.MS_SMITHING_MAKEX__INFO_UPGRADE_3_BUTTON,
        [4] = C.MS_SMITHING_MAKEX__INFO_UPGRADE_4_BUTTON,
        [5] = C.MS_SMITHING_MAKEX__INFO_UPGRADE_5_BUTTON,
        burial = C.MS_SMITHING_MAKEX__INFO_UPGRADE_BURIAL_BUTTON,
      },
    },
  }
end

---@generic T
---@param self T
---@param opts {windows: MakeWindow[]?}?
---@return T
function MakeHighlight:new(opts)
  return setmetatable({
    windows = opts and opts.windows,
    _boxes = WidgetHighlight:new({ category = BOX_CATEGORY }),
    _time = 0,
  }, self)
end

---Collects the step's required item ids
---@param step Step
---@return table<integer, boolean>
function MakeHighlight.materialsOf(step)
  local out = {}
  for _, r in ipairs(step.requirements or {}) do
    ---@cast r ItemRequirement
    for _, oid in ipairs(r.ids or {}) do
      out[oid] = true
    end
  end
  if step.bar then out[step.bar] = true end
  return out
end

---Finds the slots holding wanted items
---@param list ui.ComponentCollection
---@param wanted table<integer, boolean>
---@param pickedObj integer? the item the window's picked icon shows
---@return {slot: ui.Component, picked: boolean}[]
local function findSlots(list, wanted, pickedObj)
  local icons, kids = {}, {}
  list:IterateDynamicComponents(function(c)
    if c.categoryID == BOX_CATEGORY then return false end
    kids[#kids + 1] = c
    if c.type == ui.ComponentType.SPRITE then
      ---@cast c ui.Sprite
      if c.associatedObjectID > 0 and wanted[c.associatedObjectID] then icons[#icons + 1] = c end
    end
    return false
  end)

  local found = {}
  for _, icon in ipairs(icons) do
    local slot, picked = icon, icon.associatedObjectID == pickedObj
    for _, c in ipairs(kids) do
      local covers = c.x <= icon.x and c.y <= icon.y and c.x + c.width >= icon.x + icon.width and c.y + c.height >= icon.y + icon.height
      if c ~= icon and covers and c.width <= SLOT_MAX and c.height <= SLOT_MAX then
        if c.width * c.height > slot.width * slot.height then slot = c end
        if c.type == ui.ComponentType.SPRITE then
          ---@cast c ui.Sprite
          picked = picked or PICKED[c.spriteID] == true
        end
      end
    end
    found[#found + 1] = { slot = slot, picked = picked }
  end
  return found
end

---Boxes wanted slots, or shut section headers
---@param grids MakeGrid[]
---@param wanted table<integer, boolean>
---@param pickedObj integer?
---@param out table[]
---@return boolean listed a wanted item is there
---@return boolean picked a wanted item is picked
local function boxSlots(grids, wanted, pickedObj, out)
  local listed, picked = false, false
  for _, grid in ipairs(grids) do
    local list = get(grid.list) --[[@as ui.ComponentCollection?]]
    local slots = list and findSlots(list, wanted, pickedObj) or {}
    if #slots > 0 then
      ---@cast list ui.ComponentCollection
      listed = true
      if showing(list) then
        for _, s in ipairs(slots) do
          if s.picked then
            picked = true
          else
            out[#out + 1] = ComponentBox.on(list, s.slot)
          end
        end
      else
        -- section shut, box its header
        local header = get(grid.header)
        if showing(header) then
          ---@cast header ui.Component
          out[#out + 1] = boxOver(header)
        end
      end
    end
  end
  return listed, picked
end

-- smithed items by id, read once
local smithed = {} ---@type table<integer, {forms: table<integer, boolean>, quality: integer|"burial"}>

---An item's quality, and all its forms
---@param oid integer
---@return table<integer, boolean> forms
---@return integer|"burial" quality
local function smithedAs(oid)
  local as = smithed[oid]
  if not as then
    local obj = config.Obj.FromID(oid)
    local burial = obj:GetParamValue(config.Param.SMITHING_CREATION_TYPE) == 1
    as = { forms = {}, quality = burial and "burial" or obj:GetParamValue(config.Param.SMITHING_UPGRADE_VERSION) }
    -- a missing param reads as item -1
    local base, better = config.Param.SMITHING_BASE_VERSION, config.Param.SMITHING_NEXT_UPGRADE
    local form = obj:HasParam(base) and obj:GetParamValue(base) or obj
    while form do
      as.forms[form.id] = true
      form = form:HasParam(better) and form:GetParamValue(better) or nil
    end
    smithed[oid] = as
  end
  return as.forms, as.quality
end

---Slots show the picked quality only
---@param window MakeWindow
---@param products table<integer, boolean>
---@param out table[]
---@return boolean listed a wanted item is there at another quality
local function boxQuality(window, products, out)
  for oid in pairs(products) do
    local forms, quality = smithedAs(oid)
    local listed, picked = boxSlots(window.grids, forms, nil, out)
    local button = picked and get(window.qualities[quality]) or nil
    if showing(button) then
      ---@cast button ui.Component
      out[#out + 1] = boxOver(button)
    end
    if listed then return true end
  end
  return false
end

---Finds the product's category position
---@param station string an enum VarPlayer: the station's categories
---@param products table<integer, boolean>
---@return integer|false|nil position false when nothing here makes it, nil with no station open
local function categoryOf(station, products)
  local value = var.VarPlayer[station].value
  -- an empty enum var reads as -1
  if type(value) == "number" then return nil end
  local lists = value --[[@as config.EnumType]]

  for _, pair in ipairs(lists.values) do
    local list = pair[2] --[[@as config.EnumType]]
    for _, item in ipairs(list.values) do
      local obj = item[2] --[[@as config.ObjType]]
      if products[obj.id] then return pair[1] end
    end
  end
  return false
end

---Boxes the open dropdown's option at a position
---@param window MakeWindow
---@param position integer
---@param out table[]
local function boxEntry(window, position, out)
  local list = get(window.entries) --[[@as ui.ComponentCollection?]]
  if not showing(list) then return end
  ---@cast list ui.ComponentCollection
  list:IterateDynamicComponents(function(c)
    if c.dynamicID == position and showing(c) then out[#out + 1] = ComponentBox.on(list, c) end
    return false
  end)
end

---@param window MakeWindow
---@param out table[]
local function boxChoose(window, out)
  for _, choose in ipairs(window.choose) do
    local c = get(choose)
    if showing(c) then
      ---@cast c ui.Component
      out[#out + 1] = boxOver(c)
      return
    end
  end
end

---Amount chosen is the one wanted.
---@param window MakeWindow
---@param wanted integer?
---@return integer off chosen minus wanted, 0 when right
local function amountOff(window, wanted)
  wanted = wanted or window.amount
  if not wanted or not window.requested then return 0 end
  local most = window.most and var.VarPlayer[window.most].value
  if type(most) == "number" and most > 0 and most < wanted then wanted = most end
  local chosen = var.VarPlayer[window.requested].value
  if type(chosen) ~= "number" then return 0 end
  return chosen - wanted
end

---The slider's button with a sprite.
---@param slider integer?
---@param sprite integer
---@return ui.Component?
local function buttonIn(slider, sprite)
  local list = get(slider) --[[@as ui.ComponentCollection?]]
  if not showing(list) then return nil end
  ---@cast list ui.ComponentCollection
  local found = nil
  list:IterateDynamicComponents(function(c)
    ---@cast c ui.Sprite
    if c.spriteID == sprite and showing(c) then found = c end
    return found ~= nil
  end)
  return found
end

---The knob is at the end of its bar, the materials make no more.
---@param slider integer?
---@return boolean
local function atMost(slider)
  if not slider then return false end
  local iface, static = slider >> 16, slider & 0xFFFF
  local bar = ui.Interfaces:GetComponent(iface, static, 0, SLIDER_BAR)
  local knob = ui.Interfaces:GetComponent(iface, static, 0, SLIDER_KNOB)
  return bar ~= nil and knob ~= nil and knob.x + knob.width >= bar.x + bar.width
end

---Minus when too many, plus when too few.
---@param window MakeWindow
---@param off integer
---@return ui.Component?
local function amountButton(window, off)
  local sprite = off > 0 and id.Sprite.RS3_BTN_DECREASE_ACTIVE_SMALL or id.Sprite.RS3_BTN_INCREASE_ACTIVE_SMALL
  return buttonIn(window.slider, sprite)
end

---@param window MakeWindow
---@param products table<integer, boolean>
---@param materials table<integer, boolean>
---@param out table[]
---@param amount integer? how many to make, the window's own when nil
function MakeHighlight:_targetsIn(window, products, materials, out, amount)
  local make = get(window.make)
  if not showing(make) then return end
  ---@cast make ui.Component

  local icon = get(window.picked) --[[@as ui.Sprite?]]
  local pickedObj = icon and icon.associatedObjectID
  local listed, picked = boxSlots(window.grids, products, pickedObj, out)
  if picked or (pickedObj and pickedObj > 0 and products[pickedObj]) then
    local off = amountOff(window, amount)
    if off == 0 or (off < 0 and atMost(window.slider)) then
      out[#out + 1] = boxOver(make)
      return
    end
    local button = amountButton(window, off)
    if button then out[#out + 1] = boxOver(button) end
    return
  end
  if listed then return end
  if window.qualities and boxQuality(window, products, out) then return end

  -- not listed, box the bar it needs
  if window.materials and next(materials) then
    local barListed = boxSlots(window.materials, materials, nil, out)
    if barListed then return end
  end

  local position = window.station and categoryOf(window.station, products)
  -- wrong station, nothing here makes it
  if position == false then return end
  boxChoose(window, out)
  if position then boxEntry(window, position, out) end
end

---Boxes the wanted products in whichever production window is open
---@param products table<integer, boolean>?
---@param materials table<integer, boolean>? the bars to pick when the product isn't listed
---@param dt number?
---@param amount integer? how many to make, the window's own when nil
---@return boolean shown a window is open and something in it is boxed
function MakeHighlight:highlight(products, materials, dt, amount)
  if not products or not next(products) or not Settings.get("widgets") then
    self:hideAll()
    return false
  end
  self.windows = self.windows or knownWindows()

  local targets = {}
  for _, window in ipairs(self.windows) do
    self:_targetsIn(window, products, materials or {}, targets, amount)
  end

  self._time = self._time + (dt or 0.016)
  return ComponentBox.showOnly(self._boxes, targets, self._time)
end

---@return nil
function MakeHighlight:hideAll() self._boxes:resetCache() end

return MakeHighlight
