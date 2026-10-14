---@class Settings
local Settings = {}
local SAVE_KEY = "quest-helper-settings-v1"
local values, listeners = {}, {}

Settings.groups = {
  {
    id = "windows",
    name = "Starting helpers",
    description = "Choose when helpers start and which windows open.",
    entries = {
      { key = "autoStartQuests", name = "Start the helper when accepting a quest", default = true },
      { key = "openOverviewOnStart", name = "Open quest overview when starting a helper", default = true },
      { key = "openCurrentStepOnStart", name = "Open current step when starting a helper", default = true },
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
      { key = "routes", name = "Show navigation paths", default = true },
      { key = "itemIcons", name = "Show item icons above targets", default = true },
      { key = "distance", name = "Show distance to targets", default = true },
      { key = "pulse", name = "Pulse highlights (fade brighter and dimmer)", default = true },
    },
  },
  {
    id = "ui",
    name = "UI",
    description = "Configure UI elements.",
    entries = {
      { key = "progress", name = "Show the percentage of completed steps in the overview window", default = true },
      {
        key = "fontSize",
        name = "Font Size",
        default = "13",
        choices = { { "13", "13" }, { "15", "15" }, { "17", "17" }, { "19", "19" } },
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
      { key = "tiles", name = "Show marked tiles and areas", default = true },
    },
  },
  {
    id = "colours",
    name = "Colours",
    description = "Click a swatch to choose a colour. Changes apply immediately.",
    entries = {
      { key = "targetColour", name = "NPCs and objects", default = 0x00FFFFFF, colour = true },
      { key = "tileColour", name = "Marked tiles", default = 0x00FFFFFF, colour = true },
      { key = "groundColour", name = "Ground items", default = 0x00FFFFFF, colour = true },
      { key = "inventoryColour", name = "Inventory items", default = 0x00FFFF80, colour = true },
      { key = "dialogueColour", name = "Dialogue choices", default = 0x00FFFFFF, colour = true },
      { key = "widgetColour", name = "Interface actions", default = 0x00FFFFFF, colour = true },
      { key = "metColour", name = "Requirements met", default = 0x6BD96BFF, colour = true },
      { key = "unmetColour", name = "Requirements missing", default = 0xF26B6BFF, colour = true },
      { key = "unknownColour", name = "Other requirements", default = 0xB8BDC7FF, colour = true },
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

local function changed()
  local pending = {}
  for key, listener in pairs(listeners) do
    pending[#pending + 1] = { key, listener }
  end
  for _, entry in ipairs(pending) do
    if listeners[entry[1]] == entry[2] then entry[2]() end
  end
end

function Settings.load()
  local saved = PersistentDB:GetStructuredData(SAVE_KEY)
  for key, entry in pairs(definitions) do
    values[key] = entry.default
    local value
    if type(saved) == "table" then value = saved[key] end
    if entry.colour and type(value) == "string" and value:match("^%x%x%x%x%x%x%x%x$") then value = tonumber(value, 16) end
    if valid(entry, value) then values[key] = value end
  end
  changed()
end

local function save()
  local saved = {}
  for key, entry in pairs(definitions) do
    -- Structured numeric values lose low colour bits in the client's storage.
    saved[key] = entry.colour and string.format("%08X", values[key]) or values[key]
  end
  PersistentDB:SetStructuredData(SAVE_KEY, saved)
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
  changed()
  return true
end

---@param groupID string? Reset one group, or every setting when omitted
---@return nil
function Settings.reset(groupID)
  for _, group in ipairs(Settings.groups) do
    if not groupID or group.id == groupID then
      for _, entry in ipairs(group.entries) do
        values[entry.key] = entry.default
      end
    end
  end
  save()
  changed()
end

---@param key string
---@param callback function?
---@return nil
function Settings.subscribe(key, callback) listeners[key] = callback end

---@param key string
---@param alpha number? Multiplier from 0 to 1
---@return integer
function Settings.rgba(key, alpha)
  local colour = values[key]
  return (colour & 0xFFFFFF00) | math.floor((colour & 0xFF) * (alpha or 1))
end

---@param key string
---@param alpha number?
---@return Vector4
function Settings.vector(key, alpha)
  local colour = Settings.rgba(key, alpha)
  return Vector4.new(((colour >> 24) & 255) / 255, ((colour >> 16) & 255) / 255, ((colour >> 8) & 255) / 255, (colour & 255) / 255)
end

return Settings
