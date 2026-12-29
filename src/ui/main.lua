--- Main orchestrates all the UI windows
local Detail = require("src/ui/detail")
local Gear = require("src/core/gear_preferences")
local Layout = require("src/ui/layout")
local List = require("src/ui/list")
local OverviewUI = require("src/ui/overview/overview")
local Settings = require("src/core/settings")
local SettingsUI = require("src/ui/settings")

-- prettyui is injected as a global by the plugin host (see plugin.json dependencies).

local HUB_EVENT = "questhelper:hub"
local SETTINGS_EVENT = "questhelper:settings-refresh"
local REFRESH_EVENT = "questhelper:ui-refresh"
local MOUNT_EVENT = "questhelper:ui-mount"
local RELAYOUT_EVENT = "questhelper:ui-relayout"
local REMOUNT_EVENT = "questhelper:ui-remount"
-- Event.Logic fires 50x/sec, so pages re-layout and window positions save about 100ms after a drag stops.
local RELAYOUT_SETTLE_TICKS = 5
local VIS_KEY = "ui-visible"
local MAIN_POS_DEFAULT = { x = 1500, y = 0, w = 400, h = 600 }
local DETAIL_POS_DEFAULT = { x = 1500, y = 640, w = 250, h = 200, minHeight = 90 }
-- prettyui's title bar and bottom border around a window's content
local WINDOW_CHROME_H = 40
local FIT_PAD = 8

---@class UI
---@field main ui.Layer content layer of the main prettyui window
---@field detail ui.Layer content layer of the detail prettyui window
---@field mainWindow table prettyui.Window
---@field detailWindow table prettyui.Window
---@field hubSettings SettingsUI?
---@field hubSettingsRoot ui.Layer?
---@field helpers table<string, HelperInfo[]>
---@field mainVisible boolean
---@field detailVisible boolean
---@field private _cutsceneHidden boolean?
---@field mounted boolean
---@field onSelectHelper fun(type: string, name: string)
---@field overview OverviewUI?
---@field private _pendingHelper Helper?
---@field private _detailDirty boolean
---@field private _overviewDirty boolean? requirements changed while the main window was closed
---@field private _mountTries integer
---@field private _relayoutWait integer?
---@field private _onRelayoutTick fun()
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
    resizable = true,
    minWidth = default.minWidth or 220,
    minHeight = default.minHeight or 160,
    onClose = onClose,
  })
  win._saveKey = saveKey
  win._lastX, win._lastY = win.root.x, win.root.y
  win._lastW, win._lastH = win.root.width, win.root.height
  win._userH = win.root.height
  return win
end

---@param win table?
local function saveWindowPos(win)
  if not win or not win.root then return end
  win._lastX, win._lastY = win.root.x, win.root.y
  win._lastW, win._lastH = win.root.width, win.root.height
  PersistentDB:SetStructuredData(win._saveKey, {
    x = win._lastX,
    y = win._lastY,
    w = win._lastW,
    h = win._userH or win._lastH,
  })
end

---@param win table?
---@return boolean resized
local function hasResized(win)
  if not win or not win.root then return false end
  return win.root.width ~= win._lastW or win.root.height ~= win._lastH
end

---@param win table?
---@return boolean moved
local function hasMoved(win)
  if not win or not win.root then return false end
  return win.root.x ~= win._lastX or win.root.y ~= win._lastY or hasResized(win)
end

---@param win table?
local function persistIfMoved(win)
  if hasMoved(win) then saveWindowPos(win) end
end

---@param win table
---@param parent ui.Layer
local function clampWindow(win, parent)
  if not win or not win.root or not parent then return end
  local pw, ph = parent.width or 0, parent.height or 0
  if pw <= 0 or ph <= 0 then return end
  local w, h = win.root.width or 0, win.root.height or 0
  local x, y = win.root.x or 0, win.root.y or 0
  local cx = math.max(0, math.min(x, math.max(0, pw - w)))
  local cy = math.max(0, math.min(y, math.max(0, ph - h)))
  if cx ~= x or cy ~= y then
    win.root:SetPos(cx, cy)
    if win.titleDrag then win.titleDrag:SetPos(cx, cy) end
    if win == UI.mainWindow then List:closeFilterMenu() end
  end
end

-- Hide without going through Window:Close so we don't re-enter onClose.
local function setHidden(win, hidden)
  if not win or not win.root then return end
  hidden = hidden or UI._cutsceneHidden
  if hidden then
    if win == UI.mainWindow then List:closeFilterMenu() end
    win.root.hidden = true
    if win.titleDrag then win.titleDrag.hidden = true end
    win:_SyncOverlays(true)
  else
    win:Show()
  end
end

-- Temporary suppression must not overwrite the user's saved window visibility.
---@param hidden boolean
function UI:setCutsceneHidden(hidden)
  if self._cutsceneHidden == hidden then return end
  self._cutsceneHidden = hidden
  if self.settingsPage then
    if hidden then
      self.settingsPage:closePopups()
    elseif self.mainVisible then
      self:watchSettings()
    end
  end
  setHidden(self.mainWindow, not self.mainVisible)
  setHidden(self.detailWindow, not self.detailVisible)
end

---@return ui.Layer?
local function resolveParent()
  -- top draws over the game's windows
  local layer = Settings.get("windowsOnTop") and id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP
    or id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_BOTTOM
  local builtin = ui.Interfaces:GetComponent(layer) --[[@as ui.Layer?]]
  if not builtin then error("error: could not find plugin UI layer") end

  return builtin
end

---@param helpers table<string, HelperInfo[]>
---@param onSelectHelper fun(type: string, name: string)
---@param onUnloadHelper fun()
function UI:init(helpers, onSelectHelper, onUnloadHelper)
  self.helpers = helpers
  self.onSelectHelper = onSelectHelper
  self.onUnloadHelper = function()
    self:drawList(List:getQuery())
    onUnloadHelper()
  end
  self.mounted = false
  self._pendingHelper = nil
  self._detailDirty = false
  self._onRelayoutTick = function() self:_relayoutTick() end
  Settings.subscribe("ui", function() self:queueRefresh(false) end)
  Settings.subscribe("ui-fit", function() self:_onFitToggled() end, { "fitCurrentStep" })
  -- next tick, out of the toggle's click
  Settings.subscribe("ui-layer", function()
    Event.Logic.Subscribe(REMOUNT_EVENT, function()
      Event.Logic.Unsubscribe(REMOUNT_EVENT)
      self:_remount()
    end)
  end, { "windowsOnTop" })
  Gear.subscribe("ui", function() self:queueRefresh(false) end)
  Layout:onChange("ui", function() self:queueRefresh(true) end)
  Event.ContentLayerReady.Subscribe(HUB_EVENT, function(event) self:populateHub(event.component) end)
  Event.SettingsLayerReady.Subscribe(HUB_EVENT, function(event) self:populateHubSettings(event.component) end)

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

---@param quiet boolean? a remount, logged once already
---@return boolean mounted
function UI:_mount(quiet)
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

  Detail.onContentHeight = function(height) self:_fitDetail(height) end
  Detail:init(self.detail)

  self:watchWindow(self.mainWindow)
  self:watchWindow(self.detailWindow)
  parent:Subscribe(ui.Hook.ONRESIZE, HUB_EVENT, function()
    self:windowMoved(self.mainWindow)
    self:windowMoved(self.detailWindow)
  end)

  local vis = PersistentDB:GetStructuredData(VIS_KEY)
  self.mainVisible = vis ~= nil and vis.main == true
  self.detailVisible = vis ~= nil and vis.detail == true
  setHidden(self.mainWindow, not self.mainVisible)
  setHidden(self.detailWindow, not self.detailVisible)
  self.mounted = true
  if not quiet then log(formatStr("[ui] mounted quest helper (parent {}x{})", tostring(parent.width), tostring(parent.height))) end

  -- Reflect whatever the manager selected while we were still waiting to mount.
  if self._pendingHelper then
    self:selectHelper(self._pendingHelper)
  else
    self:drawList()
  end

  return true
end

---Rebuilds both windows on the layer windowsOnTop picks
---@return nil
function UI:_remount()
  if not self.mounted then return end
  local settingsOpen = self.settingsPage ~= nil
  self:clearMain()
  self.parent:Unsubscribe(ui.Hook.ONRESIZE, HUB_EVENT)
  for _, win in ipairs({ self.mainWindow, self.detailWindow }) do
    saveWindowPos(win)
    self:unwatchWindow(win)
  end
  self.settingsButton:Destroy()
  self.settingsIndicator:Destroy()
  self.mainWindow:Destroy()
  self.detailWindow:Destroy()
  self.mounted = false
  self._pendingHelper = Detail.helper
  self:_mount(true)
  if settingsOpen then self:showSettings() end
end

function UI:initSettingsButton()
  local window = self.mainWindow
  local close, size = window.closeButton, window.closeButton.width
  -- inside the window, right-anchored like close
  local x = close.x - window.root.width - size - 6
  self.settingsButton = prettyui.SpriteButton.new(window.root, "SETTINGS", function()
    self.settingsButton.tooltip:Hide()
    if self.settingsPage then
      self:hideSettings()
    else
      self:showSettings()
    end
  end, { size = size, x = x, y = close.y, xAnchor = 1, tooltip = "Quest Helper settings" })

  self.settingsIndicator = ui.Rectangle.new(window.root)
  self.settingsIndicator:SetSize(size, 2)
  self.settingsIndicator:SetPos(x, close.y + size + 2, 1)
  self.settingsIndicator.colour = Vector4.new(0.96, 0.82, 0.46, 1)
  self.settingsIndicator.fill = true
  self.settingsIndicator.clickthrough = true
  self.settingsIndicator.hidden = true
  window.titleText:SetWidth(-80, 1)
  self:layoutSettingsButton()
end

---Stops the title drag area short of the cog
function UI:layoutSettingsButton()
  local window = self.mainWindow
  -- mid-drag it covers the screen
  if window.dragFeedback then return end
  window.titleDrag:SetWidth(self.settingsButton.root.x - 2)
end

---@param window table
function UI:watchWindow(window)
  -- PrettyUI synchronises overlays when a drag ends, a window opens or its size changes.
  local anchor = ui.Layer.new(window.root)
  anchor:SetSize(0, 0)
  window._movementAnchor = anchor
  window:_RegisterOverlay(anchor, function() return false end, function() self:windowMoved(window) end)
  window.root:Subscribe(ui.Hook.ONRESIZE, HUB_EVENT, function() self:windowMoved(window) end)
end

---@param window table?
---@return nil
function UI:unwatchWindow(window)
  if not window then return end
  window.root:Unsubscribe(ui.Hook.ONRESIZE, HUB_EVENT)
  if window._movementAnchor then
    window:_UnregisterOverlay(window._movementAnchor)
    window._movementAnchor:Destroy()
    window._movementAnchor = nil
  end
end

---@param window table
function UI:windowMoved(window)
  clampWindow(window, self.parent)
  if hasMoved(window) then self:queueRelayout() end
  if window == self.mainWindow then self:layoutSettingsButton() end
end

function UI:queueRelayout()
  local queued = self._relayoutWait ~= nil
  self._relayoutWait = RELAYOUT_SETTLE_TICKS
  if not queued then Event.Logic.Subscribe(RELAYOUT_EVENT, self._onRelayoutTick) end
end

function UI:_relayoutTick()
  self._relayoutWait = self._relayoutWait - 1
  if self._relayoutWait > 0 then return end
  Event.Logic.Unsubscribe(RELAYOUT_EVENT)
  self._relayoutWait = nil
  local mainResized, detailResized = hasResized(self.mainWindow), hasResized(self.detailWindow)
  -- only a drag gets here as a resize; a fit records its own size
  if mainResized then self.mainWindow._userH = self.mainWindow.root.height end
  if detailResized then self.detailWindow._userH = self.detailWindow.root.height end
  persistIfMoved(self.mainWindow)
  persistIfMoved(self.detailWindow)
  self:relayout(mainResized, detailResized)
end

---@param mainResized boolean
---@param detailResized boolean
function UI:relayout(mainResized, detailResized)
  -- The settings page refits itself.
  if mainResized then
    if self.overview then
      self.overview:relayout()
    else
      List:relayout()
    end
  end
  if detailResized then Detail:relayout() end
end

---@param parent ui.Layer
function UI:populateHub(parent)
  local actions = {
    { "Show Quest Helper", function() self:setWindowVisible("main", true) end },
    { "Show current step", function() self:setWindowVisible("detail", true) end },
    { "Hide current step", function() self:setWindowVisible("detail", false) end },
    { "Open settings", function() self:showSettings() end },
    { "Reset window positions", function() self:resetWindows() end },
  }
  for i, action in ipairs(actions) do
    local button = ui.Button.new(parent)
    button:SetPos(12, 12 + (i - 1) * 38)
    button:SetSize(-24, 30, 1)
    button.stylesheetID, button.label = id.StyleSheet.BUTTON_DEFAULT, action[1]
    button:Subscribe(ui.Hook.ONBUTTONPRESSED, function()
      if self:_mount() then action[2]() end
    end)
  end
end

---@param parent ui.Layer
function UI:populateHubSettings(parent)
  if self.hubSettings then self.hubSettings:destroy() end
  if self.hubSettingsRoot then
    prettyui.Tooltip.unregisterContext(self.hubSettingsRoot)
    self.hubSettingsRoot:Destroy()
  end
  local root = ui.Layer.new(parent)
  root:SetSize(0, 0, 1, 1)
  prettyui.Tooltip.registerContext(root, root, function(target) return target.x, target.y end)
  self.hubSettingsRoot = root
  self.hubSettings = SettingsUI.new(root, nil, self.parent or resolveParent(), function(which)
    if self:_mount() then self:setWindowVisible(which, true) end
  end, function(level) self:onAssistanceSelected(level) end)
  self:watchSettings()
end

---Centres both windows
---@return nil
function UI:resetWindows()
  local main, detail = MAIN_POS_DEFAULT, DETAIL_POS_DEFAULT
  local x = math.max(0, (self.parent.width - main.w - 8 - detail.w) // 2)
  for _, pair in ipairs({ { self.mainWindow, main, x }, { self.detailWindow, detail, x + main.w + 8 } }) do
    local win, default, wx = pair[1], pair[2], pair[3]
    local wy = math.max(0, (self.parent.height - default.h) // 2)
    win:SetSize(default.w, default.h)
    win._userH = default.h
    win.root:SetPos(wx, wy)
    if win.titleDrag then win.titleDrag:SetPos(wx, wy) end
    clampWindow(win, self.parent)
    saveWindowPos(win)
  end
  self:setWindowVisible("main", true)
  self:setWindowVisible("detail", true)
  self:queueRelayout()
end

---@param level string
---@return nil
function UI:onAssistanceSelected(level)
  if level == "minimum" then
    self:setWindowVisible("detail", false)
  elseif Detail.helper and not Detail.helper:isComplete() then
    self:setWindowVisible("detail", true)
  end
end

---@return nil
function UI:watchSettings()
  local wasFloating = self.settingsPage ~= nil and self.mainVisible and not self._cutsceneHidden
  local wasHub = self.hubSettings ~= nil and self.hubSettingsRoot.visibleGlobal
  Event.Logic.Subscribe(SETTINGS_EVENT, function()
    local floating = self.settingsPage ~= nil and self.mainVisible and not self._cutsceneHidden
    local hub = self.hubSettings ~= nil and self.hubSettingsRoot.visibleGlobal
    if floating then
      self.settingsPage:refresh()
    elseif wasFloating and self.settingsPage then
      self.settingsPage:closePopups()
    end
    if hub then
      self.hubSettings:refresh()
    elseif wasHub and self.hubSettings then
      self.hubSettings:closePopups()
    end
    wasFloating, wasHub = floating, hub
    if not floating and not hub then Event.Logic.Unsubscribe(SETTINGS_EVENT) end
  end)
end

function UI:onSettingsChanged()
  if self.overview then
    self.overview:onSettingsChanged()
  else
    List:populateHelperList()
  end
  self:refreshDetail()
end

---@param full boolean? true = rebuild everything, false = light settings update
function UI:queueRefresh(full)
  self._fullRefresh = self._fullRefresh or full == true
  if self._refreshQueued then return end
  self._refreshQueued = true

  Event.Logic.Subscribe(REFRESH_EVENT, function()
    Event.Logic.Unsubscribe(REFRESH_EVENT)
    self._refreshQueued = false
    local isFull = self._fullRefresh
    self._fullRefresh = false
    if not self.mounted then return end
    if isFull then
      self:refresh()
    else
      self:onSettingsChanged()
    end
  end)
end

function UI:showSettings()
  if not self.mounted then return end
  List:closeFilterMenu()
  if not self.settingsPage then
    self.settingsPage = SettingsUI.new(
      self.settingsRoot,
      function() self:hideSettings() end,
      nil,
      nil,
      function(level) self:onAssistanceSelected(level) end
    )
  end
  self.main.hidden = true
  self.settingsRoot.hidden = false
  self.settingsIndicator.hidden = false
  self.settingsButton:SetTooltip(self.overview and "Back to quest" or "Back to quest list")
  self.mainWindow:SetTitle("Quest Helper Settings")
  self:setWindowVisible("main", true)
  self:watchSettings()
end

function UI:hideSettings()
  if not self.settingsPage then return end
  self.settingsPage:destroy()
  self.settingsPage = nil
  self.settingsRoot.hidden = true
  self.settingsIndicator.hidden = true
  self.settingsButton:SetTooltip("Quest Helper settings")
  self.main.hidden = false
  self.mainWindow:SetTitle("Quest Helper")
  self.mainWindow:_SyncOverlays(self._cutsceneHidden or not self.mainVisible)
end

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

function UI:setWindowVisible(which, visible)
  local win = (which == "detail") and self.detailWindow or self.mainWindow
  if not win then return end
  if which == "detail" then
    self.detailVisible = visible
    if visible and self._detailDirty then self:refreshDetail() end
  else
    self.mainVisible = visible
    self:_catchUpOverview()
  end
  setHidden(win, not visible)
  if which == "main" and self.settingsPage then
    if visible then
      self:watchSettings()
    else
      self.settingsPage:closePopups()
    end
  end
  PersistentDB:SetStructuredData(VIS_KEY, { main = self.mainVisible, detail = self.detailVisible })
end

---Apply auto-open preferences to an explicitly started helper.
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
  self:_catchUpOverview()
  setHidden(self.mainWindow, not self.mainVisible)
  setHidden(self.detailWindow, not self.detailVisible)
  if self.detailVisible and self._detailDirty then self:refreshDetail() end
  PersistentDB:SetStructuredData(VIS_KEY, { main = self.mainVisible, detail = self.detailVisible })
end

function UI:onWindowClosed(which)
  if which == "detail" then
    self.detailVisible = false
  else
    self.mainVisible = false
    List:closeFilterMenu()
    if self.settingsPage then self.settingsPage:closePopups() end
  end
  PersistentDB:SetStructuredData(VIS_KEY, { main = self.mainVisible, detail = self.detailVisible })
end

function UI:refreshDetail()
  self._detailDirty = not self.detailVisible
  if self.detailVisible then Detail:refresh() end
end

---Fits the current step window's height to its text, keeping its width and staying on screen
---@param contentHeight integer
function UI:_fitDetail(contentHeight)
  local win = self.detailWindow
  if not (win and win.root) or not Settings.get("fitCurrentStep") then return end

  local height = math.ceil(contentHeight) + WINDOW_CHROME_H + FIT_PAD
  local screen = self.parent and self.parent.height or 0
  if screen > 0 then height = math.min(height, screen - (win.root.y or 0)) end
  height = math.max(height, DETAIL_POS_DEFAULT.minHeight)
  if height == win.root.height then return end

  win:SetSize(win.root.width, height)
  -- ours, not the player's: keep it out of the saved size
  win._lastW, win._lastH = win.root.width, win.root.height
  Detail:relayout()
end

---Unticked, the window goes back to the height the player gave it; ticked, the queued refresh fits it
function UI:_onFitToggled()
  local win = self.detailWindow
  if not (self.mounted and win and win.root) or Settings.get("fitCurrentStep") then return end

  local height = win._userH or win.root.height
  if height == win.root.height then return end
  win:SetSize(win.root.width, height)
  win._lastW, win._lastH = win.root.width, win.root.height
  Detail:relayout()
end

function UI:refreshLodestone()
  if self.mounted and self.detailVisible then Detail:refreshLodestone() end
end

---The step moved on, shown with the next drawn frame
function UI:onStepChanged() self._stepChanged = true end

---Redraws the windows once, however often the step moved on
function UI:redrawStep()
  if not self._stepChanged then return end
  self._stepChanged = false
  if not self.mounted then return end
  if Detail.helper and Detail.helper:isComplete() then self:setWindowVisible("detail", false) end
  if self.overview then self.overview:onStepChanged() end
  if self.detailVisible then
    Detail:onRequirementsChanged()
  else
    self._detailDirty = true
  end
end

function UI:onRequirementsChanged()
  if not self.mounted then return end
  if self.mainVisible and self.overview then
    self.overview:onRequirementsChanged()
  else
    self._overviewDirty = true
  end
  if self.detailVisible then
    Detail:onRequirementsChanged()
  else
    self._detailDirty = true
  end
end

---A sidebar row came or went; the current step is untouched
function UI:onRowsChanged()
  if not self.mounted or not self.overview then return end
  if self.mainVisible then
    self.overview:onRowsChanged()
  else
    self._overviewDirty = true
  end
end

---Redraws what changed while it was closed
---@private
function UI:_catchUpOverview()
  if not (self.mainVisible and self.overview and self._overviewDirty) then return end
  self._overviewDirty = false
  self.overview:onRequirementsChanged(true)
end

function UI:onQuestStatesChanged()
  if self.mounted and not self.overview then List:populateHelperList() end
end

---@param helper Helper
function UI:selectHelper(helper)
  if not self.mounted then
    self._pendingHelper = helper
    return
  end
  self._pendingHelper = nil
  self:clearMain()
  self.overview = OverviewUI.new(
    self.main,
    helper,
    self.onUnloadHelper,
    function(n) self.onSelectHelper("quest", n) end,
    function() self:setWindowVisible("detail", true) end
  )
  self.overview.scroll.isVisible = function() return not self.main.hidden end
  self._overviewDirty = false
  Detail:activateHelper(helper)
  self._detailDirty = false
  if helper:isComplete() then self:setWindowVisible("detail", false) end
  if Settings.needsAssistanceChoice() then self:showSettings() end
end

---@param query string?
function UI:drawList(query)
  if Detail.helper or self._pendingHelper then self:setWindowVisible("detail", false) end
  if not self.mounted then
    self._pendingHelper = nil
    return
  end
  self:clearMain()
  List:init(self.main, self.helpers, self.onSelectHelper, query)
  Detail:deactivateHelper()
  self._detailDirty = false
  if Settings.needsAssistanceChoice() then self:showSettings() end
end

---Rebuild all UI content from current state
function UI:refresh()
  if not self.mounted then return end

  local settingsOpen = self.settingsPage ~= nil
  local helper = Detail.helper

  if helper then
    self:selectHelper(helper)
  else
    self:drawList(List:getQuery())
  end

  if settingsOpen then self:showSettings() end

  if self.detailVisible then Detail:refresh() end
  if self.hubSettings then self.hubSettings:build() end
end

function UI:destroy()
  Settings.subscribe("ui", nil)
  Settings.subscribe("ui-fit", nil)
  Settings.subscribe("ui-layer", nil)
  Gear.subscribe("ui", nil)
  Layout:onChange("ui", nil)
  if self.main then self:clearMain() end
  Event.Logic.Unsubscribe(MOUNT_EVENT)
  Event.Logic.Unsubscribe(SETTINGS_EVENT)
  Event.Logic.Unsubscribe(REFRESH_EVENT)
  Event.Logic.Unsubscribe(RELAYOUT_EVENT)
  Event.Logic.Unsubscribe(REMOUNT_EVENT)
  self._relayoutWait = nil
  Event.ContentLayerReady.Unsubscribe(HUB_EVENT)
  Event.SettingsLayerReady.Unsubscribe(HUB_EVENT)
  if self.parent then self.parent:Unsubscribe(ui.Hook.ONRESIZE, HUB_EVENT) end
  saveWindowPos(self.mainWindow)
  saveWindowPos(self.detailWindow)
  self:unwatchWindow(self.mainWindow)
  self:unwatchWindow(self.detailWindow)
  if self.hubSettings then
    self.hubSettings:destroy()
    self.hubSettings = nil
  end
  if self.hubSettingsRoot then
    prettyui.Tooltip.unregisterContext(self.hubSettingsRoot)
    self.hubSettingsRoot:Destroy()
    self.hubSettingsRoot = nil
  end
  self.overview = nil
  if self.settingsButton then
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
