---@class Settings
local Settings = {}
local SAVE_KEY = "quest-helper-settings-v1"
local values = {}
local assistanceChosen = false

---@alias SettingKeys table<string, true> set of setting keys that changed

---@class SettingsListener
---@field fn fun(changed: SettingKeys)
---@field keys SettingKeys? only fire if one of these changed
---@field filter (fun(key: string): boolean)? only fire if this returns true for a changed key
---(keys and filter both nil = fire on every change)

---@type table<string, SettingsListener> owner name -> listener
local listeners = {}

Settings.assistanceLevels = {
  {
    id = "full",
    name = "Full assistance",
    description = "Step-by-step guidance with target and item highlights, dialogue choices, navigation and puzzle solvers.",
  },
  {
    id = "medium",
    name = "Medium assistance",
    description = "Current-step instructions, dialogue choices and navigation. Find the targets and solve puzzles yourself.",
  },
  {
    id = "minimum",
    name = "Minimum assistance",
    description = "Keep the quest overview available to consult. No target highlights, navigation, dialogue hints or puzzle solvers. The current-step window stays closed when starting a helper.",
  },
}

---@param level string
---@return table<string, boolean|string>
local function assistanceValues(level)
  local full, guided = level == "full", level ~= "minimum"
  return {
    openOverviewOnStart = true,
    openCurrentStepOnStart = guided,
    dialogue = guided,
    widgets = full,
    solvePuzzles = full,
    arrows = guided,
    pointer = guided,
    worldMap = guided,
    routes = guided,
    teleports = guided,
    itemIcons = full,
    distance = guided,
    tiles = full,
    removeRoof = guided,
    npcStyle = full and "filled" or "none",
    objectStyle = full and "box" or "none",
    groundStyle = full and "box" or "none",
    inventoryStyle = full and "filled" or "none",
  }
end

Settings.groups = {
  {
    id = "windows",
    name = "Windows",
    description = "Choose when helpers start and which windows open.",
    entries = {
      { key = "autoStartQuests", name = "Start the helper when accepting a quest", default = true },
      { key = "openOverviewOnStart", name = "Open quest overview when starting a helper", default = true },
      { key = "openCurrentStepOnStart", name = "Open current step when starting a helper", default = true },
      { key = "bankFilterEnabled", name = "Enable the quest filter window at the bank", default = true },
    },
  },
  {
    id = "hints",
    name = "Quest hints",
    description = "Choose the guidance shown while a quest is active.",
    entries = {
      { key = "dialogue", name = "Highlight dialogue choices", default = true },
      { key = "widgets", name = "Highlight interface actions", default = true },
      { key = "solvePuzzles", name = "Enable puzzle solvers", default = true },
      { key = "arrows", name = "Show target arrows", default = true },
      { key = "pointer", name = "Show navigation pointer", default = true },
      { key = "worldMap", name = "Show world map marker", default = true },
      { key = "teleports", name = "Suggest teleports for far-off steps", default = true },
      { key = "routes", name = "Show navigation paths", default = true },
      { key = "itemIcons", name = "Show item icons above targets", default = true },
      { key = "distance", name = "Show distance to targets", default = true },
      { key = "pulse", name = "Pulse highlights (fade brighter and dimmer)", default = true },
    },
  },
  {
    id = "ui",
    name = "UI",
    description = "Configure UI elements. Resizing the windows is possible by dragging the edges, but requires a restart of the plugin afterwards in order to render everything properly.",
    entries = {
      { key = "progress", name = "Show the percentage of completed steps in the overview window", default = true },
      { key = "requirementIcons", name = "Show item icons next to required items", default = true },
      { key = "ironmanForAll", name = "Show ironman requirements on every account", default = false },
      { key = "fitCurrentStep", name = "Size the current step window to fit its text", default = true },
      { key = "windowsOnTop", name = "Keep the windows above game interfaces", default = false },
      {
        key = "fontSize",
        name = "Font Size",
        default = "13",
        choices = { { "11", "11" }, { "13", "13" }, { "15", "15" }, { "17", "17" }, { "19", "19" } },
      },
    },
  },
  {
    id = "highlights",
    name = "Highlight styles",
    description = "Change how targets and required items are marked.",
    entries = {
      {
        key = "npcStyle",
        name = "NPCs",
        default = "filled",
        choices = { { "filled", "Filled tile" }, { "outline", "Tile outline" }, { "none", "Off" } },
      },
      {
        key = "dialogueStyle",
        name = "Dialogue choices",
        default = "filled",
        choices = { { "filled", "Filled box" }, { "outline", "Box outline" }, { "font", "Font colour" } },
      },
      {
        key = "objectStyle",
        name = "Objects",
        default = "box",
        choices = { { "box", "Filled box" }, { "tile", "Tile outline" }, { "none", "Off" } },
      },
      {
        key = "groundStyle",
        name = "Ground items",
        default = "box",
        choices = { { "box", "Filled box" }, { "tile", "Tile outline" }, { "none", "Off" } },
      },
      {
        key = "inventoryStyle",
        name = "Inventory items",
        default = "filled",
        choices = { { "filled", "Filled slot" }, { "outline", "Slot outline" }, { "none", "Off" } },
      },
      {
        key = "pointerStyle",
        name = "Navigation pointer",
        default = "ring",
        choices = { { "ring", "3D ring" }, { "2d", "2D arrow" } },
      },
      {
        key = "routeStyle",
        name = "Navigation path",
        default = "3d",
        choices = { { "3d", "3D line" }, { "2d", "2D line" } },
      },
      { key = "itemBubbleOutline", name = "Outline item bubbles", default = true },
      { key = "tiles", name = "Show marked tiles and areas", default = true },
    },
  },
  {
    id = "colours",
    name = "Colours",
    description = "Click a swatch to choose a colour. Changes apply immediately.",
    entries = {
      { key = "targetColour", name = "NPCs and objects", default = 0x00FFFFFF, colour = true },
      { key = "pointerColour", name = "Navigation pointer", default = 0x00FFFFFF, colour = true },
      { key = "routeColour", name = "Navigation path", default = 0x00FFFFFF, colour = true },
      { key = "tileColour", name = "Marked tiles", default = 0x00FFFFFF, colour = true },
      { key = "groundColour", name = "Ground items", default = 0x00FFFFFF, colour = true },
      { key = "itemBubbleColour", name = "Item bubble outline", default = 0x7A5F32FF, colour = true },
      { key = "itemBubbleFill", name = "Item bubble fill", default = 0x221B12F0, colour = true },
      { key = "inventoryColour", name = "Inventory items", default = 0x00FFFF80, colour = true },
      { key = "dialogueColour", name = "Dialogue choices", default = 0x00FFFFFF, colour = true },
      { key = "widgetColour", name = "Interface actions", default = 0x00FFFFFF, colour = true },
      { key = "metColour", name = "Requirements met / Quest completed", default = 0x6BD96BFF, colour = true },
      { key = "unmetColour", name = "Requirements missing / Quest not completed", default = 0xF26B6BFF, colour = true },
      { key = "inProgressColour", name = "Quest in progress", default = 0xFFFF00FF, colour = true },
      { key = "unknownColour", name = "Requirements / Quest state unknown", default = 0xB8BDC7FF, colour = true },
      { key = "warningColour", name = "Warning colour (e.g. dangerous tile)", default = 0xFF0000FF, colour = true },
      { key = "bankMetColour", name = "Bank requirements met", default = 0x5CB375FF, colour = true },
      { key = "bankReadyColour", name = "Bank items ready to withdraw", default = 0xE3B341FF, colour = true },
      { key = "bankUnmetColour", name = "Bank requirements missing", default = 0xB8574AFF, colour = true },
    },
  },
  {
    id = "behaviour",
    name = "Behaviour",
    description = "Toggle interactions within the game.",
    entries = {
      { key = "removeRoof", name = "Remove roofs of points of interest", default = true },
      { key = "tickRate", name = "Render interval (draw every X ticks)", default = 1, integer = true },
    },
  },
}

local definitions = {}
for _, group in ipairs(Settings.groups) do
  for _, entry in ipairs(group.entries) do
    definitions[entry.key] = entry
    values[entry.key] = entry.default
  end
end

---@param entry table
---@param value any
---@return boolean
local function valid(entry, value)
  if entry.colour then return type(value) == "number" and math.tointeger(value) ~= nil and value >= 0 and value <= 0xFFFFFFFF end
  if entry.choices then
    for _, choice in ipairs(entry.choices) do
      if choice[1] == value then return true end
    end
    return false
  end
  if entry.integer then return type(value) == "number" and math.tointeger(value) ~= nil end
  return type(value) == "boolean"
end

---@param key string
---@return boolean
function Settings.isColour(key)
  local entry = definitions[key]
  return entry ~= nil and entry.colour == true
end

---One slot per owner (re-subscribing replaces it, nil removes it).
---@param owner string
---@param fn fun(changed: SettingKeys)?
---@param only (string[] | fun(key: string): boolean)? limit to these setting keys, or a predicate
function Settings.subscribe(owner, fn, only)
  if not fn then
    listeners[owner] = nil
    return
  end
  local l = { fn = fn } ---@type SettingsListener
  if type(only) == "table" then
    l.keys = {}
    for _, k in ipairs(only) do
      l.keys[k] = true
    end
  elseif type(only) == "function" then
    l.filter = only
  end
  listeners[owner] = l
end

---@param l SettingsListener
---@param changedKeys SettingKeys
---@return boolean
local function matches(l, changedKeys)
  if not l.keys and not l.filter then return true end
  for k in pairs(changedKeys) do
    if (l.keys and l.keys[k]) or (l.filter and l.filter(k)) then return true end
  end
  return false
end

---@param changedKeys SettingKeys
local function notify(changedKeys)
  if next(changedKeys) == nil then return end
  -- Snapshot: listeners may (un)subscribe while we iterate.
  local pending = {}
  for owner, l in pairs(listeners) do
    pending[#pending + 1] = { owner, l }
  end
  for _, e in ipairs(pending) do
    local owner, l = e[1], e[2]
    if listeners[owner] == l and matches(l, changedKeys) then l.fn(changedKeys) end
  end
end

function Settings.load()
  local saved = PersistentDB:GetStructuredData(SAVE_KEY)
  local changedKeys = {}
  assistanceChosen = type(saved) == "table" and saved.assistanceChosen == true
  for key, entry in pairs(definitions) do
    local old = values[key]
    local value
    if type(saved) == "table" then value = saved[key] end
    if entry.colour and type(value) == "string" and value:match("^%x%x%x%x%x%x%x%x$") then value = tonumber(value, 16) end

    -- have to do it with if statement cause the ternary fails with booleans
    if valid(entry, value) then
      values[key] = value
    else
      values[key] = entry.default
    end

    if values[key] ~= old then changedKeys[key] = true end
  end
  notify(changedKeys)
end

local function save()
  local saved = { assistanceChosen = assistanceChosen }
  for key, entry in pairs(definitions) do
    -- Structured numeric values lose low colour bits in the client's storage.
    saved[key] = entry.colour and string.format("%08X", values[key]) or values[key]
  end
  PersistentDB:SetStructuredData(SAVE_KEY, saved)
end

---@return boolean
function Settings.needsAssistanceChoice() return not assistanceChosen end

---@return nil
function Settings.keepAssistanceSettings()
  assistanceChosen = true
  save()
end

---@return string
function Settings.assistanceLevel()
  for _, level in ipairs(Settings.assistanceLevels) do
    local same = true
    for key, value in pairs(assistanceValues(level.id)) do
      if values[key] ~= value then
        same = false
        break
      end
    end
    if same then return level.id end
  end
  return "custom"
end

---@param level string
---@return boolean
function Settings.applyAssistanceLevel(level)
  if level ~= "full" and level ~= "medium" and level ~= "minimum" then return false end
  local changedKeys = {}
  for key, value in pairs(assistanceValues(level)) do
    if values[key] ~= value then
      values[key] = value
      changedKeys[key] = true
    end
  end
  assistanceChosen = true
  save()
  notify(changedKeys)
  return true
end

---@param key string
---@return any
function Settings.get(key) return values[key] end

---@param key string
---@param value any
---@return boolean
function Settings.set(key, value)
  local entry = definitions[key]
  if not entry or not valid(entry, value) then return false end
  if values[key] == value then return true end
  values[key] = value
  save()
  notify({ [key] = true })
  return true
end

---@param groupID (string|string[])? Reset one group, several groups, or every setting when omitted
---@return nil
function Settings.reset(groupID)
  local groupSet
  if type(groupID) == "table" then
    groupSet = {}
    for _, id in ipairs(groupID) do
      groupSet[id] = true
    end
  end
  local changedKeys = {}
  for _, group in ipairs(Settings.groups) do
    if not groupID or group.id == groupID or (groupSet and groupSet[group.id]) then
      for _, entry in ipairs(group.entries) do
        if values[entry.key] ~= entry.default then changedKeys[entry.key] = true end
        values[entry.key] = entry.default
      end
    end
  end
  save()
  notify(changedKeys)
end

---@param key string
---@param alpha number? Multiplier from 0 to 1
---@return integer
function Settings.rgba(key, alpha)
  local colour = values[key]
  return (colour & 0xFFFFFF00) | math.floor((colour & 0xFF) * (alpha or 1))
end

local vectors = {} ---@type table<integer, Vector4>

---@param rgba integer
---@return Vector4 # shared, not to be written to
function Settings.vectorOf(rgba)
  local v = vectors[rgba]
  if not v then
    v = Vector4.new(((rgba >> 24) & 255) / 255, ((rgba >> 16) & 255) / 255, ((rgba >> 8) & 255) / 255, (rgba & 255) / 255)
    vectors[rgba] = v
  end
  return v
end

---@param key string
---@param alpha number?
---@return Vector4 # shared, not to be written to
function Settings.vector(key, alpha) return Settings.vectorOf(Settings.rgba(key, alpha)) end

---@return boolean
function Settings.showsTargetMarkers() return values.arrows or values.itemIcons or values.distance end

---@return boolean
function Settings.showsNavigation() return values.pointer or values.worldMap end

---@return boolean
function Settings.anyGuidance() return Settings.showsTargetMarkers() or Settings.showsNavigation() end

return Settings
