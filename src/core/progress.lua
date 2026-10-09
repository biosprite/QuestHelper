-- Per-character progress for quests with no var to read.
--
-- Some steps are only evidenced by something that passes. A line of dialogue, a cutscene, an item
-- used up. Written down here, the step outlives the evidence, and a reload with it.

local Progress = {}

local SAVE_KEY = "questhelper-progress"

Progress.enabled = true

---@type table<string, table<string, any>>?
local store = nil

---@return table<string, table<string, any>>
local function load()
  if store == nil then
    local data = nil
    data = PersistentDB:GetStructuredData(SAVE_KEY)
    store = type(data) == "table" and data or {}
  end
  return store
end

local function write() PersistentDB:SetStructuredData(SAVE_KEY, load()) end

---@return string?
function Progress.character()
  local name = nil
  if Player.IsAvailable() then name = Player.GetEntity().displayName end
  if type(name) ~= "string" or name == "" then name = PlayerList.Self().displayName end
  return type(name) == "string" and name ~= "" and name or nil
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
