local Gear = require("src/core/gear_preferences")
local GearEditor = require("src/ui/bank_gear_editor")
local Layout = require("src/ui/layout")
local NativeFilter = require("src/game/bankfilter/native_filter")
local Requirements = require("src/game/bankfilter/requirements")
local Settings = require("src/core/settings")
local TextLayout = require("src/ui/text_layout")

local BankReq = require("src/requirements/bank")

---@class BankFilter
---@field started boolean
---@field enabled boolean
---@field getHelper fun(): Helper
---@field selected integer
---@field wanted table<integer, boolean>
---@field status string
local BankFilter = {}
BankFilter.__index = BankFilter

---@param getHelper fun(): Helper?
---@return table
function BankFilter.new(getHelper)
  return setmetatable({ started = false, enabled = false, getHelper = getHelper, selected = 0, wanted = {}, status = "" }, BankFilter)
end

local EVENT_ID = "questhelper:bank-filter"
local MAIN_BANK_TAB = 1
local MAIN_TAB_HINT = "Go to the main bank tab to filter for the quest."
local DECORATIONS = { "TAB_HIGHLIGHTS", "TAB_SEPARATORS", "TAB_DIVIDERS", "TAB_SPACER_BELOW", "TAB_SPACER_ENDROW" }

---@param name string
---@return ui.Component?
local function component(name)
  local componentID = id.Component[name]
  if componentID == nil or componentID < 0 then return nil end
  return ui.Interfaces:GetComponent(componentID)
end

---@return ui.Interface?
local function bankInterface()
  local interfaceID = id.Interface.BANK
  if interfaceID == nil or interfaceID < 0 then return nil end
  return ui.Interfaces:GetInterface(interfaceID)
end

---@return string
local function nativeView()
  local parts = {}
  for _, name in ipairs({ "BANK_CURRENT_TAB", "BANK_FILTER" }) do
    local value = var.VarPlayer[name]
    parts[#parts + 1] = value and tostring(value.value) or "unknown"
  end
  for _, name in ipairs({ "BANK_SEARCHMODE_CLIENT", "BANK_LASTSEARCHSTRING" }) do
    local value = var.VarClient[name]
    parts[#parts + 1] = value and tostring(value.value) or "unknown"
  end
  return table.concat(parts, ":")
end

---@param inventoryName string
---@param wanted table<integer, boolean>
---@return table<integer, number>
local function counts(inventoryName, wanted)
  local result = {}
  local invType = config.Inv[inventoryName] --[[@as InvType?]]
  local inventory = invType and Inventory.Find(invType)
  if inventory and inventory.isValid then
    for objectID in pairs(wanted) do
      result[objectID] = inventory:GetTotal(objectID)
    end
  end
  return result
end

---@param choices table[]?
---@return table[]
local function orderedChoices(choices)
  local entries = {}
  for index, choice in ipairs(choices or {}) do
    entries[index] = { id = choice.id, label = choice.label, order = index }
  end
  return entries
end

---@return nil
function BankFilter:start()
  Settings.subscribe("bank-filter-enable", function() self:_sync() end, { "bankFilterEnabled" })
  self:_sync()
end

---@return nil
function BankFilter:stop()
  Settings.subscribe("bank-filter-enable", nil)
  self:_stop()
end

---@return nil
function BankFilter:_sync()
  if Settings.get("bankFilterEnabled") then
    self:_run()
  else
    self:_stop()
  end
end

---@param message string
---@return nil
function BankFilter:_status(message)
  if self.status ~= message and message ~= "" then log("[bank-filter] " .. message) end
  self.status = message
  if self.label and self.window then
    local font = Layout.detailCfg.font
    local controlH = math.max(26, Layout.txtHeight + 9)
    local toggleBottom = 10 + controlH * 2
    self.label.font = font
    self.label.content, self.label.hidden = message, message == ""
    -- Reserve at least one status line so normal toggling never expands or collapses the window.
    local lines = 1
    if message ~= "" then lines = TextLayout.measureWrapped(font, message, 328) end
    local labelH = lines * Layout.txtHeight
    self.label:SetSize(328, labelH)
    self.window:SetSize(360, toggleBottom + 6 + labelH + 44)
  end
end

---@return boolean
function BankFilter:_live()
  return self.interface ~= nil
    and bankInterface() == self.interface
    and component("BANK__BANK_INV") == self.slots
    and component("BANK__ALL") == self.bank
end

---@return boolean
function BankFilter:_updateAvailability()
  local tab = var.VarPlayer.BANK_CURRENT_TAB
  local available = tab ~= nil and tab.value == MAIN_BANK_TAB
  local blocked = not available and not self.enabled
  if self.toggle and self.toggle.disabled ~= blocked then self.toggle:SetDisabled(blocked) end
  local hadHint = self.tabHint
  self.tabHint = blocked
  if blocked then
    if self.status ~= MAIN_TAB_HINT then self:_status(MAIN_TAB_HINT) end
  elseif hadHint and self.status == MAIN_TAB_HINT then
    self:_status("")
  end
  return available
end

---@return nil
function BankFilter:_release()
  if self.filter and self:_live() then self.filter:Restore() end
  self.filter = nil
end

---@param message string?
---@return nil
function BankFilter:Restore(message)
  self.enabled, self.pending = false, nil
  self.pendingEditor = nil
  if self.gearEditor then
    self.gearEditor:Destroy()
    self.gearEditor = nil
  end
  self.settleTicks, self.slotTicks, self.checkSlots = 0, 0, false
  self:_release()
  if self.toggle and self.toggle.content then self.toggle.content.content = "Show quest items" end
  if message then self:_status(message) end
  if self.toggle then self:_updateAvailability() end
end

---@return nil
function BankFilter:_apply()
  if not self:_live() or not self.slots.visibleGlobal or self.slots.width <= 0 or self.slots.height <= 0 then return end
  local scroll = self.slots.parent or self.slots
  while scroll and not scroll.scrollable do
    scroll = scroll.parent
  end
  if not scroll then
    self:_status("No bank scroll container found on this client.")
    return
  end
  local decorations = {}
  for _, name in ipairs(DECORATIONS) do
    local entry = component("BANK__" .. name)
    if entry then decorations[#decorations + 1] = entry end
  end
  local filter = self.filter or NativeFilter.new(self.slots, scroll, decorations)
  filter.decorations = decorations
  filter.onEditGear = function(descriptor) self.pendingEditor = descriptor end
  local ok, message = filter:Apply(self.wanted, counts("BANK", self.wanted), self.model.groups, self.model.title)
  self.filter = filter.active and filter or nil
  self.pending = not ok or nil
  self:_status(message)
end

---@return nil
function BankFilter:Toggle()
  local helper = self.getHelper()
  if not helper then
    self:_tick()
    return
  end

  if self.enabled then
    self:Restore("Normal bank layout restored.")
    return
  end

  if not self:_updateAvailability() then return end
  self:_updateModel()
  if not self.helper then
    self:_status("Start a quest in Quest Helper first.")
    return
  end
  self.enabled, self.view = true, nativeView()
  self.settleTicks = 5
  -- Leave SimpleButton inactive so "Restore bank" keeps its hover highlight; the label conveys active state.
  if self.toggle and self.toggle.content then self.toggle.content.content = "Restore bank" end
  self:_apply()
end

---@return nil
function BankFilter:_queueRefresh()
  self.pending = true
  self.settleTicks = 5
end

---@return nil
function BankFilter:_updateModel()
  self.modelTicks = 0
  local helper = self.getHelper()
  if helper ~= self.helper then self.selected = 0 end
  self.helper = helper

  local inventory = Inventory.Find(config.Inv.BANK)
  local bankSlots = inventory and inventory.isValid and inventory:GetSlots() or {}
  local backpack = Inventory.Find(config.Inv.INV)
  local equipment = config.Inv.WORN and Inventory.Find(config.Inv.WORN)
  local model = Requirements.Build(helper, bankSlots, self.selected, {
    inventory = backpack and backpack.isValid and backpack:GetSlots() or {},
    equipment = equipment and equipment.isValid and equipment:GetSlots() or {},
  })
  if self.model and self.model.signature == model.signature and self.model.title == model.title then return end
  local choices = { tostring(self.selected), model.title }
  for _, choice in ipairs(model.choices) do
    choices[#choices + 1] = choice.label
  end
  local choicesSignature = table.concat(choices, "\n")
  self.model, self.wanted = model, model.wanted
  if self.window then
    if self.choicesSignature ~= choicesSignature then
      self.window:SetTitle(model.title)
      self.updatingChoices = true
      self.sections:SetEntries(orderedChoices(model.choices), self.selected + 1)
      self.updatingChoices = false
      self.choicesSignature = choicesSignature
    end
  end

  if self.enabled then
    if helper then
      self:_queueRefresh()
    else
      self:Restore("Start a quest in Quest Helper first.")
    end
  end
end

---@return nil
function BankFilter:_detach()
  self:Restore()
  if self.toggle then self.toggle:Destroy() end
  if self.sections then self.sections:Destroy() end
  if self.window then self.window:Destroy() end
  self.interface, self.slots, self.bank, self.window, self.toggle, self.label = nil, nil, nil, nil, nil, nil
  self.sections, self.model, self.tabHint = nil, nil, nil
  self.choicesSignature = nil
end

---@return nil
function BankFilter:_buildControls()
  if not self.window then return end
  if self.toggle then self.toggle:Destroy() end
  if self.sections then self.sections:Destroy() end
  if self.label then self.label:Destroy() end

  local font = Layout.detailCfg.font
  local controlH = math.max(26, Layout.txtHeight + 9)
  -- Supply ordered entries at construction so PrettyUI keeps "All quest sections" above numbered sections.
  self.updatingChoices = true
  self.sections = prettyui.ComboBox.new(self.window.content, {
    x = 8,
    y = 4,
    width = 328,
    height = controlH,
    font = font,
    entries = orderedChoices(self.model and self.model.choices),
    selectedID = self.selected + 1,
    onChange = function(_, sectionID)
      if self.updatingChoices then return end
      self.selected = sectionID - 1
      self:_updateModel()
    end,
  })
  self.updatingChoices = false
  self.toggle = prettyui.SimpleButton.new(
    self.window.content,
    self.enabled and "Restore bank" or "Show quest items",
    function() self:Toggle() end,
    { x = 8, y = 10 + controlH, width = 328, height = controlH }
  )
  if self.toggle.content then self.toggle.content.font = font end
  self.label = ui.Text.new(self.window.content)
  self.label:SetPos(8, 16 + controlH * 2)
  self.label:SetSize(328, Layout.txtHeight)
  self.label.font = font
  self.label.content, self.label.clickthrough = "", true

  self:_status(self.status or "")
  self:_updateAvailability()
end

---@param interface ui.Interface
---@param bank ui.Component
---@param slots ui.ComponentCollection
---@return nil
function BankFilter:_attach(interface, bank, slots)
  local host = component("TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP")
  if not host then return end
  self.interface, self.slots, self.bank = interface, slots, bank
  self:_updateModel()
  local point = bank.xyGlobal
  self.window = prettyui.Window.new(host, {
    title = self.model and self.model.title or "Quest Helper",
    width = 360,
    height = 188,
    minHeight = 96,
    x = math.max(0, math.min(point.x + bank.width + 8, host.width - 360)),
    y = math.max(0, math.min(point.y, host.height - 188)),
    onClose = function() self:Restore("Normal bank layout restored.") end,
  })
  self.status = ""
  self:_buildControls()

  -- when we see the bank; we likely saw the bank contents so also update the bankreq
  -- otherwise we have to assume an ItemRequirement is checking the bank to fill the cache

  BankReq.setSeen(config.Inv.BANK)
end

---@return nil
function BankFilter:_tick()
  local helper = self.getHelper()
  if not helper or helper:isComplete() then
    if self.interface then self:_detach() end
    self.helper, self.selected = nil, 0
    return
  end
  local interface, bank, slots = bankInterface(), component("BANK__ALL"), component("BANK__BANK_INV")

  if
    not bank
    or not slots
    or not bank.visibleGlobal
    or not slots.visibleGlobal
    or bank.width <= 0
    or bank.height <= 0
    or slots.width <= 0
    or slots.height <= 0
  then
    if self.interface then self:_detach() end
    return
  end

  if self.interface ~= interface or self.bank ~= bank or self.slots ~= slots then
    self:_detach()
    self:_attach(interface, bank, slots)
  end
  self.slotTicks = (self.slotTicks or 0) + 1
  if self.slotTicks >= 5 then
    self.checkSlots, self.slotTicks = true, 0
  end
  if (self.settleTicks or 0) > 0 then self.settleTicks = self.settleTicks - 1 end
  self.modelTicks = (self.modelTicks or 0) + 1
  if self.modelTicks >= 10 or self.getHelper() ~= self.helper then self:_updateModel() end
  if self.enabled and self.view ~= nativeView() then self:Restore("Bank tab or search changed. Show quest items to return.") end
  self:_updateAvailability()
end

---@return nil
function BankFilter:_draw()
  if not self:_live() then return end
  if
    not self.bank.visibleGlobal
    or not self.slots.visibleGlobal
    or self.bank.width <= 0
    or self.bank.height <= 0
    or self.slots.width <= 0
    or self.slots.height <= 0
  then
    return
  end
  if self.enabled and self.view ~= nativeView() then self:Restore("Bank tab or search changed. Show quest items to return.") end
  self:_updateAvailability()
  if not self.enabled then return end
  if self.gearEditor and (self.gearEditor.closed or self.pendingEditor) then
    self.gearEditor:Destroy()
    self.gearEditor = nil
  end
  if self.pendingEditor then
    self.gearEditor = GearEditor.new(self.window.parent, self.window, self.pendingEditor)
    self.pendingEditor = nil
  end
  if self.gearEditor then self.gearEditor:refresh(self.window) end
  local full = self.checkSlots == true or (self.settleTicks or 0) > 0
  if not self.pending and self.filter and self.filter:HasChanged(full) then self:_queueRefresh() end
  self.checkSlots = false
  if self.pending then
    self:_updateModel()
    if self.enabled then self:_apply() end
  end
end

---@param event table
---@return nil
function BankFilter:_onInventory(event)
  if not self.enabled then return end
  if event.inv == nil then return end
  local invID = event.inv.id
  if
    invID ~= config.Inv.BANK.id
    and invID ~= config.Inv.INV.id
    and (not config.Inv.WORN or invID ~= config.Inv.WORN.id)
    and (not config.Inv.MONEY_POUCH or invID ~= config.Inv.MONEY_POUCH.id)
  then
    return
  end
  self:_queueRefresh()
end

---@param event table
---@return nil
function BankFilter:_onMenu(event)
  if not self.filter then return end
  local entry = event.entry
  local data = entry and entry.componentData
  local slot = data and data.component
  if not slot then return end
  self.settleTicks = 10
end

---@return nil
function BankFilter:_run()
  if self.started then return end
  self.started = true

  Gear.subscribe("bank-filter", function()
    if self.enabled then self:_queueRefresh() end
    if self.gearEditor then self.gearEditor.page.rebuild = true end
  end)

  Layout:onChange("bank-filter", function()
    if self.window then self:_buildControls() end
  end)

  Event.Logic.Subscribe(EVENT_ID, function(event)
    local helper = self.getHelper()
    if helper ~= self._observedHelper then
      self._observedHelper = helper
      self:_tick()
      return
    end
    if not helper then return end
    local interval = self.interface and 5 or 50
    if event.logicTick % interval == 0 then self:_tick() end
  end)

  Event.InventoryUpdated.Subscribe(EVENT_ID, function(event) self:_onInventory(event) end)
  Event.MiniMenuEntrySelected.Subscribe(EVENT_ID, function(event) self:_onMenu(event) end)
  Event.Draw.Subscribe(EVENT_ID, function() self:_draw() end)
end

---@return nil
function BankFilter:_stop()
  Gear.subscribe("bank-filter", nil)
  Layout:onChange("bank-filter", nil)
  if self.started then
    Event.Logic.Unsubscribe(EVENT_ID)
    Event.InventoryUpdated.Unsubscribe(EVENT_ID)
    Event.MiniMenuEntrySelected.Unsubscribe(EVENT_ID)
    Event.Draw.Unsubscribe(EVENT_ID)
  end
  self.started, self._observedHelper = false, nil
  self:_detach()
end

return BankFilter
