-- Per-character progress for quests with no var to read.
-- In general this should be considered as a last resort to rely on. If a quest is heavily relying on this,
-- it might be worth asking the developers to expose more Vars we can instead rely on.

local Here = require("src/game/here")

local Progress = {}

local SAVE_KEY = "questhelper-progress"

Progress.enabled = true

---@type table<string, table<string, any>>?
local store = nil

---@return table<string, table<string, any>>
local function load()
  if store == nil then store = PersistentDB:GetStructuredData(SAVE_KEY) or {} end
  return store
end

local function write() PersistentDB:SetStructuredData(SAVE_KEY, load()) end

---@return string?
function Progress.character()
  if not Player.IsAvailable() then return nil end
  return Here.name()
end

---@param quest string?
---@return string?
local function scope(quest)
  local who = Progress.character()
  if quest == nil or who == nil then return nil end
  return who .. "/" .. quest
end

---Whether a save can be read or written yet.
---@return boolean
function Progress.ready() return Progress.enabled and Progress.character() ~= nil end

---@param quest string?
---@param key string
---@return any
function Progress.get(quest, key)
  if not Progress.enabled then return nil end
  local at = scope(quest)
  local saved = at and load()[at]
  return saved and saved[key] or nil
end

---@param quest string?
---@param key string
---@param value any
---@return nil
function Progress.save(quest, key, value)
  local at = Progress.enabled and scope(quest) or nil
  if at == nil or value == nil or Progress.get(quest, key) == value then return end
  store = nil
  local all = load()
  all[at] = all[at] or {}
  all[at][key] = value
  write()
end

---Drop one quest's saves for this character.
---@param quest string?
---@return nil
function Progress.forget(quest)
  local at = scope(quest)
  if at == nil or load()[at] == nil then return end
  store = nil
  load()[at] = nil
  write()
end

return Progress
