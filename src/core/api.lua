local UI = require("src/ui/main")

local TICK_EVENT = "questhelper:api"

---@type Manager?
local manager
---@type integer?
local pendingQuestId

---@class QuestHelperApiQuest
---@field id integer The config.Quest id
---@field name string

---What other plugins get back from requiring Quest Helper.
---@class API
local API = {}

API.apiVersion = 1

---Every quest Quest Helper has a guide for.
---@return QuestHelperApiQuest[]
function API.listQuests()
  local out = {}
  if not manager then return out end
  for _, e in
    ipairs(manager.entries.quest --[[@as Quest[] ]] or {})
  do
    local cfg = config.Quest[e.configName or ""] --[[@as QuestTypeConfig?]]
    if cfg then out[#out + 1] = { id = cfg.id, name = e.name } end
  end
  return out
end

---Whether Quest Helper has a guide for the quest with this config.Quest id.
---@param questId integer
---@return boolean
function API.hasQuest(questId) return manager ~= nil and manager:findQuest(questId) ~= nil end

---Queue the guide for the quest with this config.Quest id to be opened.
---@param questId integer
---@return boolean queued Whether the guide was queued; false when Quest Helper has no guide for this quest
function API.openQuest(questId)
  if not API.hasQuest(questId) then return false end
  pendingQuestId = questId
  return true
end

local function openPending()
  if not pendingQuestId or not manager or not Player.IsAvailable() then return end
  local questId = pendingQuestId
  pendingQuestId = nil
  if manager:openQuest(questId) then UI:setWindowVisible("main", true) end
end

---Connects the API to Quest Helper's manager. Kept apart from API so other
---plugins can't start or stop it.
---@class APIHost
local APIHost = { API = API }

---@param m Manager
function APIHost.start(m)
  manager = m
  Event.Logic.Subscribe(TICK_EVENT, openPending)
end

function APIHost.stop()
  Event.Logic.Unsubscribe(TICK_EVENT)
  manager = nil
  pendingQuestId = nil
end

return APIHost
