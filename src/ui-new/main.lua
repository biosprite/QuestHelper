local Detail = require("src/ui-new/detail")
local List = require("src/ui-new/list")
local Overview = require("src/ui-new/overview")

-- prettyui is injected as a global by the plugin host (see plugin.json dependencies).

local RIBBON_ID = "quest-helper"
local MOUNT_EVENT = "questhelper:ui-mount"
local PERSIST_EVENT = "questhelper:ui-persist"
local VIS_KEY = "ui-visible"
local MAIN_DEFAULT = { x = 1500, y = 0, w = 400, h = 600 }
local DETAIL_DEFAULT = { x = 1500, y = 640, w = 250, h = 200 }

---@class UI
---@field main ui.Layer # content layer of the main prettyui window
---@field detail ui.Layer # content layer of the detail prettyui window
---@field mainWindow table # prettyui.Window
---@field detailWindow table # prettyui.Window
---@field ribbon table? # prettyui.RibbonBar handle
---@field dropdown table? # prettyui.Window used as the ribbon dropdown
---@field visCheck table? # prettyui checkbox control inside the dropdown
---@field helpers HelperInfo[]
---@field mainVisible boolean
---@field detailVisible boolean
---@field dropdownOpen boolean
---@field mounted boolean
---@field onSelectHelper fun(type: string, name: string)
---@field private _pendingHelper Helper?
---@field private _mountTries integer
local UI = {}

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
    minWidth = 220,
    minHeight = 160,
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
  else
    win:Show()
  end
end

-- Numeric fallbacks for the top-level interface if the named component isn't resolvable yet.
local PARENT_INTERFACES = { 1477, 1448, 1432, 1483 }
-- Our component-category namespace on the plugin build layer (must be 0-256; keep distinct per plugin).
local UI_CATEGORY = 130

-- Return a REGISTERED root layer to parent all our UI under. On this client build, plugin components
-- only render if the top of their tree was created with a category/dynamic id (0-256) -- a plain
-- ui.X.new(parent) never becomes visible. Everything parented under this one registered layer
-- (including prettyui's own 1-arg components, at any depth) then renders. We attach it to
-- PLUGIN_BUILD_LAYER_TOP so it draws above the HUD (names resolve once the game cache has loaded).
local function resolveParent()
  local builtin = nil
  pcall(function() builtin = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP) end)
  if builtin == nil then pcall(function() builtin = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__GAME_AREA) end) end
  if builtin == nil then
    for _, iid in ipairs(PARENT_INTERFACES) do
      local ok, comp = pcall(function() return ui.Interfaces:GetComponent(iid, 0) end)
      if ok and comp ~= nil then
        builtin = comp
        break
      end
    end
  end
  if builtin == nil then return nil end

  local root = nil
  pcall(function()
    root = ui.Layer.new(builtin, UI_CATEGORY, 1)
    root:SetPos(0, 0)
    root:SetSize(0, 0, 1.0, 1.0)
    -- Transparent to input: only the windows below (clickthrough=false) capture clicks over
    -- their own area; everything else passes through to the game.
    root.clickthrough = true
  end)
  return root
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

  -- The RS3 layer we parent onto often isn't built on the first plugin tick (e.g. the plugin
  -- was reloaded before the game view exists). Mount now if we can, otherwise retry each logic
  -- tick until the layer appears. Any quest the manager selects meanwhile is held as pending.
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

  self.mainWindow = makeWindow(parent, "Quest Helper", "ui-main-pos", MAIN_DEFAULT, function() self:onWindowClosed("main") end)
  self.detailWindow = makeWindow(parent, "Current Step", "ui-detail-pos", DETAIL_DEFAULT, function() self:onWindowClosed("detail") end)
  self.main = self.mainWindow.content
  self.detail = self.detailWindow.content

  Detail:init(self.detail)

  Event.Logic.Subscribe(PERSIST_EVENT, function()
    clampWindow(self.mainWindow, self.parent)
    clampWindow(self.detailWindow, self.parent)
    persistIfMoved(self.mainWindow)
    persistIfMoved(self.detailWindow)
  end)

  self:initRibbon()
  self.mounted = true
  log(formatStr("[ui] mounted quest helper (parent {}x{})", tostring(parent.width), tostring(parent.height)))

  -- Reflect whatever the manager selected while we were still waiting to mount.
  local ok, err = pcall(function()
    if self._pendingHelper then
      self:selectHelper(self._pendingHelper)
    else
      self:drawList()
    end
  end)
  if not ok then log("[ui] content render failed: " .. tostring(err)) end
  return true
end

-- The ribbon button opens a small dropdown that toggles each window independently, instead of
-- showing/hiding both together.
local DROPDOWN_W, DROPDOWN_H = 190, 88

function UI:initRibbon()
  -- Restore each window's visibility (first run: both shown).
  local vis = PersistentDB:GetStructuredData(VIS_KEY)
  self.mainVisible = (vis == nil) or (vis.main ~= false)
  self.detailVisible = (vis == nil) or (vis.detail ~= false)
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
  -- No title bar and no stray close button; the ribbon button toggles it.
  if self.dropdown.closeButton then pcall(function() self.dropdown.closeButton.hidden = true end) end
  self.visCheck = self.dropdown:AddCheckboxButton({
    { text = "Quest List", value = "main", selected = self.mainVisible },
    { text = "Current Step", value = "detail", selected = self.detailVisible },
  }, {
    onChange = function(_, _, value, selected) self:setWindowVisible(value, selected) end,
  })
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

-- Show or hide one window and remember the choice.
function UI:setWindowVisible(which, visible)
  local win = (which == "detail") and self.detailWindow or self.mainWindow
  if not win then return end
  if which == "detail" then
    self.detailVisible = visible
  else
    self.mainVisible = visible
  end
  setHidden(win, not visible)
  PersistentDB:SetStructuredData(VIS_KEY, { main = self.mainVisible, detail = self.detailVisible })
end

-- A window was closed via its own X button: remember it and tick it off in the dropdown.
function UI:onWindowClosed(which)
  if which == "detail" then
    self.detailVisible = false
  else
    self.mainVisible = false
  end
  PersistentDB:SetStructuredData(VIS_KEY, { main = self.mainVisible, detail = self.detailVisible })
  if self.visCheck then self.visCheck:SetSelected(which, false, false) end
end

function UI:refresh()
  if not self.mounted then return end
  Overview:refresh()
  Detail:refresh()
end

function UI:refreshDetail() Detail:refresh() end

---@param helper Helper
function UI:selectHelper(helper)
  if not self.mounted then
    self._pendingHelper = helper
    return
  end
  self._pendingHelper = nil
  self.main:DeleteAll()
  Overview:init(self.main, helper, self.onUnloadHelper, function(n) self.onSelectHelper("quest", n) end)
  Detail:activateHelper(helper)
end

function UI:drawList()
  if not self.mounted then
    self._pendingHelper = nil
    return
  end
  self.main:DeleteAll()
  List:init(self.main, self.helpers, self.onSelectHelper)
  Detail:deactivateHelper()
end

function UI:destroy()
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
  if self.mainWindow then
    self.mainWindow:Destroy()
    self.mainWindow = nil
  end
  if self.detailWindow then
    self.detailWindow:Destroy()
    self.detailWindow = nil
  end
  if self.parent then
    pcall(function() self.parent:Destroy() end)
    self.parent = nil
  end
  self.main, self.detail = nil, nil
  self.mounted = false
end

return UI
