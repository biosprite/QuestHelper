--- Main orchestrates all the UI windows

local Detail = require("src/ui/detail")
local List = require("src/ui/list")
local OverviewUI = require("src/ui/overview/overview")
local Settings = require("src/core/settings")
local Gear = require("src/core/gear_preferences")
local SettingsUI = require("src/ui/settings")

-- prettyui is injected as a global by the plugin host (see plugin.json dependencies).

local RIBBON_ID = "quest-helper"
local MOUNT_EVENT = "questhelper:ui-mount"
local PERSIST_EVENT = "questhelper:ui-persist"
local VIS_KEY = "ui-visible"
local MAIN_POS_DEFAULT = { x = 1500, y = 0, w = 400, h = 600 }
local DETAIL_POS_DEFAULT = { x = 1500, y = 640, w = 250, h = 200 }

---@class UI
---@field main ui.Layer content layer of the main prettyui window
---@field detail ui.Layer content layer of the detail prettyui window
---@field mainWindow table prettyui.Window
---@field detailWindow table prettyui.Window
---@field ribbon table? prettyui.RibbonBar handle
---@field dropdown table? prettyui.Window used as the ribbon dropdown
---@field visCheck table? prettyui checkbox control inside the dropdown
---@field helpers HelperInfo[]
---@field mainVisible boolean
---@field detailVisible boolean
---@field dropdownOpen boolean
---@field mounted boolean
---@field onSelectHelper fun(type: string, name: string)
---@field overview OverviewUI?
---@field private _pendingHelper Helper?
---@field private _detailDirty boolean
---@field private _mountTries integer
local UI = {}

---@param window table
---@return ui.Layer
local function pageLayer(window)
  local layer = ui.Layer.new(window.content)
  layer:SetSize(0, 0, 1, 1)
  layer.clickthrough = false
  local context = prettyui.Tooltip.getContext(window.content)
  prettyui.Tooltip.registerContext(layer, context.parent, function(target)
    local x, y = context.position(layer)
    return x + (target.x or 0), y + (target.y or 0)
  end, context)
  return layer
end

---@param parent ui.Layer
---@param title string
---@param saveKey string
---@param default table
---@param onClose fun()
local function makeWindow(parent, title, saveKey, default, onClose)
  local pos = PersistentDB:GetStructuredData(saveKey) or default
  local x, y = pos.x or default.x, pos.y or default.y
  local w, h = pos.w or default.w, pos.h or default.h
  -- Guard against a stale/off-screen saved position by keeping the window on the visible layer.
  local pw, ph = parent.width or 0, parent.height or 0
  if pw > 0 then x = math.max(0, math.min(x, pw - 80)) end
  if ph > 0 then y = math.max(0, math.min(y, ph - 40)) end
  local win = prettyui.Window.new(parent, {
    title = title,
    x = x,
    y = y,
    width = w,
    height = h,
    minWidth = default.minWidth or 220,
    minHeight = default.minHeight or 160,
    onClose = onClose,
  })
  win._saveKey = saveKey
  win._lastX, win._lastY = win.root.x, win.root.y
  win._lastW, win._lastH = win.root.width, win.root.height
  return win
end

local function saveWindowPos(win)
  if not win or not win.root then return end
  win._lastX, win._lastY = win.root.x, win.root.y
  win._lastW, win._lastH = win.root.width, win.root.height
  PersistentDB:SetStructuredData(win._saveKey, {
    x = win._lastX,
    y = win._lastY,
    w = win._lastW,
    h = win._lastH,
  })
end

-- prettyui.Window drags itself with no drag-complete callback, so we poll each logic tick
-- and persist only when the geometry actually changed (keeps drag-time saving without spam).
local function persistIfMoved(win)
  if not win or not win.root then return end
  if win.root.x == win._lastX and win.root.y == win._lastY and win.root.width == win._lastW and win.root.height == win._lastH then
    return
  end
  saveWindowPos(win)
  return true
end

-- Keep the window fully within the parent (screen) bounds. If a drag pushes it past an edge,
-- it sticks to that edge. Runs each logic tick, so it also corrects live during a drag.
local function clampWindow(win, parent)
  if not win or not win.root or not parent then return end
  local pw, ph = parent.width or 0, parent.height or 0
  if pw <= 0 or ph <= 0 then return end
  local w, h = win.root.width or 0, win.root.height or 0
  local x, y = win.root.x or 0, win.root.y or 0
  local cx = math.max(0, math.min(x, math.max(0, pw - w)))
  local cy = math.max(0, math.min(y, math.max(0, ph - h)))
  if cx ~= x or cy ~= y then win.root:SetPos(cx, cy) end
end

-- Hide without going through Window:Close so we don't re-enter onClose.
local function setHidden(win, hidden)
  if not win or not win.root then return end
  if hidden then
    win.root.hidden = true
    if win.titleDrag then win.titleDrag.hidden = true end
    win:_SyncOverlays(true)
  else
    win:Show()
  end
end

-- Numeric fallbacks for the top-level interface if the named component isn't resolvable yet.
-- TODO: will this forever be an issue or will we always be able to use id.Component.XYZ?
local PARENT_INTERFACES = { 1477, 1448, 1432, 1483 }

-- Return a REGISTERED root layer to parent all our UI under.
-- TODO: same as above; will this still be a problem afterwards?
local function resolveParent()
  local builtin
  pcall(function() builtin = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP) end)
  if builtin then return builtin end

  if not builtin then pcall(function() builtin = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__GAME_AREA) end) end
  if builtin then return builtin end

  if not builtin then
    for _, iid in ipairs(PARENT_INTERFACES) do
      local ok, comp = pcall(function() return ui.Interfaces:GetComponent(iid, 0) end)
      if ok and comp ~= nil then return comp end
    end
  end

  return nil
end

---@param helpers table<string, HelperInfo[]>
---@param onSelectHelper fun(type: string, name: string)
---@param onUnloadHelper fun()
function UI:init(helpers, onSelectHelper, onUnloadHelper)
  self.helpers = helpers
  self.onSelectHelper = onSelectHelper
  self.onUnloadHelper = function()
    self:drawList()
    onUnloadHelper()
  end
  self.mounted = false
  self._pendingHelper = nil
  self._detailDirty = false
  Settings.subscribe("ui", function() self._settingsDirty = true end)
  Gear.subscribe("ui", function() self._settingsDirty = true end)

  if not self:_mount() then
    log("[ui] waiting for game interface to mount quest helper...")
    self._mountTries = 0
    Event.Logic.Subscribe(MOUNT_EVENT, function()
      if self:_mount() then
        Event.Logic.Unsubscribe(MOUNT_EVENT)
        return
      end
      self._mountTries = self._mountTries + 1
      -- Rare heartbeat only (Event.Logic fires 50x/sec, so keep this sparse).
      if self._mountTries % 1000 == 0 then log(formatStr("[ui] still waiting (tries={})", self._mountTries)) end
    end)
  end
end

---@return boolean mounted
function UI:_mount()
  if self.mounted then return true end
  local parent = resolveParent()
  if not parent then return false end
  self.parent = parent

  self.mainWindow = makeWindow(parent, "Quest Helper", "ui-main-pos", MAIN_POS_DEFAULT, function() self:onWindowClosed("main") end)
  self.detailWindow = makeWindow(parent, "Current Step", "ui-detail-pos", DETAIL_POS_DEFAULT, function() self:onWindowClosed("detail") end)
  self.main = pageLayer(self.mainWindow)
  self.settingsRoot = pageLayer(self.mainWindow)
  self.settingsRoot.hidden = true
  self.detail = self.detailWindow.content
  self:initSettingsButton()

  Detail:init(self.detail)

  Event.Logic.Subscribe(PERSIST_EVENT, function()
    clampWindow(self.mainWindow, self.parent)
    clampWindow(self.detailWindow, self.parent)
    if persistIfMoved(self.mainWindow) then self:layoutSettingsButton() end
    persistIfMoved(self.detailWindow)
    if self.settingsPage and self.mainVisible then self.settingsPage:refresh() end
    if self._settingsDirty then
      self._settingsDirty = false
      if self.overview then self.overview:onSettingsChanged() end
      self:refreshDetail()
    end
  end)

  self:initRibbon()
  self.mounted = true
  log(formatStr("[ui] mounted quest helper (parent {}x{})", tostring(parent.width), tostring(parent.height)))

  -- Reflect whatever the manager selected while we were still waiting to mount.
  if self._pendingHelper then
    self:selectHelper(self._pendingHelper)
  else
    self:drawList()
  end

  return true
end

local DROPDOWN_W, DROPDOWN_H = 190, 126

---@return nil
function UI:initSettingsButton()
  local window = self.mainWindow
  self.settingsButton = prettyui.SpriteButton.new(self.parent, "SETTINGS", function()
    self.settingsButton.tooltip:Hide()
    if self.settingsPage then self:hideSettings() else self:showSettings() end
  end, { size = window.closeButton.width, tooltip = "Quest Helper settings" })
  self.settingsIndicator = ui.Rectangle.new(window.root)
  self.settingsIndicator:SetSize(self.settingsButton.root.width, 2)
  self.settingsIndicator.colour = Vector4.new(0.96, 0.82, 0.46, 1)
  self.settingsIndicator.fill = true
  self.settingsIndicator.clickthrough = true
  self.settingsIndicator.hidden = true
  window.titleText:SetWidth(-80, 1)
  -- The title drag target lives above the window, so its buttons must also be overlays.
  window:_RegisterOverlay(self.settingsButton.root, nil, function() self:layoutSettingsButton() end)
  self:layoutSettingsButton()
end

---@return nil
function UI:layoutSettingsButton()
  local window, button = self.mainWindow, self.settingsButton.root
  local x = window.root.x + window.closeButton.x - button.width - 6
  local y = window.root.y + window.closeButton.y
  if button.x ~= x or button.y ~= y then
    button:SetPos(x, y)
    self.settingsIndicator:SetPos(x - window.root.x, window.closeButton.y + button.height + 2)
  end
end

function UI:initRibbon()
  local vis = PersistentDB:GetStructuredData(VIS_KEY)
  self.mainVisible = vis ~= nil and vis.main == true
  self.detailVisible = vis ~= nil and vis.detail == true
  setHidden(self.mainWindow, not self.mainVisible)
  setHidden(self.detailWindow, not self.detailVisible)

  self.dropdownOpen = false
  self.ribbon = prettyui.RibbonBar.Register({
    id = RIBBON_ID,
    icon = id.Sprite.ICON_RIBBON_QUESTS_INACTIVE,
    tooltip = "Quest Helper",
    active = false,
    onClick = function(_, active)
      if active then
        self:openDropdown()
      else
        self:closeDropdown()
      end
    end,
  })
end

-- Build the dropdown lazily, positioned next to the ribbon based on which edge it sits on.
function UI:buildDropdown()
  local pos = (prettyui.RibbonBar.GetPosition and prettyui.RibbonBar.GetPosition()) or "left"
  local w, h, gap = DROPDOWN_W, DROPDOWN_H, 50
  local opts = { width = w, height = h, minWidth = w, minHeight = h, onClose = function() self:closeDropdown() end }
  if pos == "right" then
    opts.x, opts.xAnchor = -(gap + w), 1.0
    opts.y, opts.yAnchor = -math.floor(h / 2), 0.5
  elseif pos == "top" then
    opts.x, opts.xAnchor = -math.floor(w / 2), 0.5
    opts.y, opts.yAnchor = gap, 0.0
  else
    opts.x, opts.xAnchor = gap, 0.0
    opts.y, opts.yAnchor = -math.floor(h / 2), 0.5
  end
  self.dropdown = prettyui.Window.new(self.parent, opts)

  if self.dropdown.closeButton then pcall(function() self.dropdown.closeButton.hidden = true end) end
  self.visCheck = self.dropdown:AddCheckboxButton({
    { text = "Quest List", value = "main", selected = self.mainVisible },
    { text = "Current Step", value = "detail", selected = self.detailVisible },
  }, {
    onChange = function(_, _, value, selected) self:setWindowVisible(value, selected) end,
  })
  self.dropdown:AddSimpleButton("Settings", function() self:showSettings() end)
end

---@return nil
function UI:showSettings()
  self:closeDropdown()
  if not self.mounted then return end
  if not self.settingsPage then
    self.settingsPage = SettingsUI.new(self.settingsRoot, function() self:hideSettings() end)
  end
  self.main.hidden = true
  self.settingsRoot.hidden = false
  self.settingsIndicator.hidden = false
  self.settingsButton:SetTooltip(self.overview and "Back to quest" or "Back to quest list")
  self.mainWindow:SetTitle("Quest Helper Settings")
  self:setWindowVisible("main", true)
end

---@return nil
function UI:hideSettings()
  if not self.settingsPage then return end
  self.settingsPage:destroy()
  self.settingsPage = nil
  self.settingsRoot.hidden = true
  self.settingsIndicator.hidden = true
  self.settingsButton:SetTooltip("Quest Helper settings")
  self.main.hidden = false
  self.mainWindow:SetTitle("Quest Helper")
  self.mainWindow:_SyncOverlays(not self.mainVisible)
end

---@return nil
function UI:clearMain()
  self:hideSettings()
  if self.overview then
    self.overview:destroy()
    self.overview = nil
  else
    List:destroy()
  end
  self.main:DeleteAll()
end

function UI:openDropdown()
  self.dropdownOpen = true
  if not self.dropdown then self:buildDropdown() end
  -- Reflect the current window states in case one was closed via its own X button.
  if self.visCheck then
    self.visCheck:SetSelected("main", self.mainVisible, false)
    self.visCheck:SetSelected("detail", self.detailVisible, false)
  end
  self.dropdown:Show()
  if self.ribbon then self.ribbon:SetActive(true) end
end

function UI:closeDropdown()
  self.dropdownOpen = false
  if self.dropdown then self.dropdown.root.hidden = true end
  if self.ribbon then self.ribbon:SetActive(false) end
end

function UI:setWindowVisible(which, visible)
  local win = (which == "detail") and self.detailWindow or self.mainWindow
  if not win then return end
  if which == "detail" then
    self.detailVisible = visible
    if visible and self._detailDirty then self:refreshDetail() end
  else
    self.mainVisible = visible
  end
  setHidden(win, not visible)
  if self.visCheck then self.visCheck:SetSelected(which, visible, false) end
  PersistentDB:SetStructuredData(VIS_KEY, { main = self.mainVisible, detail = self.detailVisible })
end

---Apply auto-open preferences to an explicitly started helper.
---@return nil
function UI:onHelperStarted()
  local saved = PersistentDB:GetStructuredData(VIS_KEY) or {}
  if self.mainVisible == nil then self.mainVisible = saved.main == true end
  if self.detailVisible == nil then self.detailVisible = saved.detail == true end
  if Settings.get("openOverviewOnStart") then self.mainVisible = true end
  local helper = self._pendingHelper or Detail.helper
  if helper == nil or helper:isComplete() then
    self.detailVisible = false
  elseif Settings.get("openCurrentStepOnStart") then
    self.detailVisible = true
  end
  setHidden(self.mainWindow, not self.mainVisible)
  setHidden(self.detailWindow, not self.detailVisible)
  if self.detailVisible and self._detailDirty then self:refreshDetail() end
  if self.visCheck then
    self.visCheck:SetSelected("main", self.mainVisible, false)
    self.visCheck:SetSelected("detail", self.detailVisible, false)
  end
  PersistentDB:SetStructuredData(VIS_KEY, { main = self.mainVisible, detail = self.detailVisible })
end

function UI:onWindowClosed(which)
  if which == "detail" then
    self.detailVisible = false
  else
    self.mainVisible = false
  end
  PersistentDB:SetStructuredData(VIS_KEY, { main = self.mainVisible, detail = self.detailVisible })
  if self.visCheck then self.visCheck:SetSelected(which, false, false) end
end

---@return nil
function UI:refreshDetail()
  self._detailDirty = not self.detailVisible
  if self.detailVisible then Detail:refresh() end
end

function UI:onStepChanged()
  if not self.mounted then return end
  if Detail.helper and Detail.helper:isComplete() then self:setWindowVisible("detail", false) end
  if self.overview then self.overview:onStepChanged() end
  self:refreshDetail()
end

function UI:onRequirementsChanged()
  if not self.mounted then return end
  if self.overview then self.overview:onRequirementsChanged() end
  self:refreshDetail()
end

---@param helper Helper
function UI:selectHelper(helper)
  if not self.mounted then
    self._pendingHelper = helper
    return
  end
  self._pendingHelper = nil
  self:clearMain()
  self.overview = OverviewUI.new(self.main, helper, self.onUnloadHelper,
    function(n) self.onSelectHelper("quest", n) end)
  self.overview.scroll.isVisible = function() return not self.main.hidden end
  Detail:activateHelper(helper)
  self._detailDirty = false
  if helper:isComplete() then self:setWindowVisible("detail", false) end
end

function UI:drawList()
  if Detail.helper or self._pendingHelper then self:setWindowVisible("detail", false) end
  if not self.mounted then
    self._pendingHelper = nil
    return
  end
  self:clearMain()
  List:init(self.main, self.helpers, self.onSelectHelper)
  Detail:deactivateHelper()
  self._detailDirty = false
end

function UI:destroy()
  Settings.subscribe("ui", nil)
  Gear.subscribe("ui", nil)
  if self.main then self:clearMain() end
  Event.Logic.Unsubscribe(MOUNT_EVENT)
  Event.Logic.Unsubscribe(PERSIST_EVENT)
  saveWindowPos(self.mainWindow)
  saveWindowPos(self.detailWindow)
  if self.ribbon then
    self.ribbon:Destroy()
    self.ribbon = nil
  end
  if self.dropdown then
    self.dropdown:Destroy()
    self.dropdown = nil
  end
  self.visCheck = nil
  self.overview = nil
  if self.settingsButton then
    self.mainWindow:_UnregisterOverlay(self.settingsButton.root)
    self.settingsButton:Destroy()
    self.settingsButton = nil
    self.settingsIndicator:Destroy()
    self.settingsIndicator = nil
  end
  if self.mainWindow then
    self.mainWindow:Destroy()
    self.mainWindow = nil
  end
  if self.detailWindow then
    self.detailWindow:Destroy()
    self.detailWindow = nil
  end
  self.parent = nil
  self.main, self.detail, self.settingsRoot = nil, nil, nil
  self.mounted = false
end

return UI
