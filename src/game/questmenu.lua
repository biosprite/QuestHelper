-- Quest Helper options on the in-game right-click menu — start a helper from the quest journal.
local Subquests = require("src/game/subquests")

---@class QuestMenu
---@field index table<string, { type: EntryType, name: string }> normalised journal text -> quest
---@field onSelect fun(type: EntryType, name: string)
---@field onStop fun()
---@field isActive fun(type: EntryType, name: string): boolean
---@field subquests Subquests?
---@field private _attached boolean
local QuestMenu = {}
QuestMenu.__index = QuestMenu

local EVENT_REF = "questhelper:minimenu"
local START_LABEL = "Start Quest Helper: {}"
local STOP_LABEL = "Stop Quest Helper: {}"

-- MiniMenuEntryType; an added entry carries no text of its own, so ours is found by type
local INTERFACE_ENTRY, PLUGIN_ENTRY = 1, 10

local function norm(s)
  -- strip RS3 formatting tags (<col=..>, <p=N>, <br>, ...) and our own row mark before comparing
  s = tostring(s or ""):gsub("<[^>]*>", " ")
  s = s:gsub("%s+", " "):gsub("^ ", ""):gsub(" $", ""):lower()
  return (s:gsub("^[%p%s]+", ""))
end

---@generic T
---@param self T
---@return T
function QuestMenu:new()
  local q = setmetatable({}, self)

  q.index = {}
  q._attached = false

  return q
end

---Build the journal-text lookup from the registered entries.
---@param entries table<EntryType, Entry[]>
function QuestMenu:setEntries(entries)
  self.index = {}

  for eType, list in pairs(entries) do
    for _, e in ipairs(list) do
      -- an entry without an implementation can't be started, so don't offer it
      if e.path or e.data then
        -- the journal shows the config.Quest name; selectByNameAndType takes that or the roster one
        local cfg = config.Quest[
          (e --[[@as Quest]]).configName or ""
        ] --[[@as QuestTypeConfig?]]
        local hit = { type = eType, name = (cfg and cfg.name) or e.name }
        local names = { hit.name, e.name }
        if cfg and cfg.sortName then names[#names + 1] = cfg.sortName end

        for _, name in ipairs(names) do
          local key = norm(name)
          -- roster order matches the UI list, so the first quest to claim a name keeps it
          if key ~= "" and not self.index[key] then self.index[key] = hit end
        end
      end
    end
  end
end

local function textOf(comp) return comp.content or comp.label end

-- Match a right-clicked journal row to a quest by the text the row renders.
function QuestMenu:_resolve(entry)
  if entry.actionEntryType ~= INTERFACE_ENTRY then return nil end

  local data = entry.componentData
  local comp = data and data.component
  if comp == nil then return nil end

  ---the component may not be a text one, hence the guarded read
  local ok, txt = pcall(textOf, comp)
  if not ok then txt = nil end

  local hit = txt and self.index[norm(txt)]
  local sub = self.subquests
  if hit or not sub then return hit end

  -- series row or a part's card
  local series = txt and sub:seriesNamed(txt)
  local name = series and sub:nextPart(series) or sub:partAt(comp, sub:cards(comp.interfaceID))
  return name and { type = "quest", name = name } or nil
end

-- MiniMenu.entries runs bottom-to-top, and Add drops ours in at index 1 — under Cancel.
function QuestMenu:_raiseAboveCancel(menu)
  local ours, cancel

  for i, entry in ipairs(menu.entries) do
    if not ours and entry.actionEntryType == PLUGIN_ENTRY then ours = i end
    if not cancel and norm(entry.fullText) == "cancel" then cancel = i end
  end

  if ours and cancel and ours < cancel then menu:Swap(ours, cancel) end
end

function QuestMenu:_onReady(e)
  local menu = e.miniMenu

  for _, entry in ipairs(menu.entries) do
    local hit = self:_resolve(entry)
    if hit then
      if self.isActive(hit.type, hit.name) then
        menu:Add(formatStr(STOP_LABEL, hit.name), function() self.onStop() end)
      else
        menu:Add(formatStr(START_LABEL, hit.name), function() self.onSelect(hit.type, hit.name) end)
      end

      self:_raiseAboveCancel(menu)
      return
    end
  end
end

---@param entries table<EntryType, Entry[]>
---@param opts { onSelect: fun(type: EntryType, name: string), onStop: fun(), isActive: fun(type: EntryType, name: string): boolean }
function QuestMenu:start(entries, opts)
  self.onSelect = opts.onSelect
  self.onStop = opts.onStop
  self.isActive = opts.isActive

  self:setEntries(entries)
  if self.subquests then self.subquests:stop() end
  self.subquests = Subquests.new(entries.quest or {}, config.Quest, id.Interface)
  self.subquests:start()

  if self._attached then return end

  -- MiniMenuReady fires every logic tick; a raise here could take the game's own menu down
  Event.MiniMenuReady.Subscribe(EVENT_REF, function(e) pcall(QuestMenu._onReady, self, e) end)
  self._attached = true
end

function QuestMenu:stop()
  if self.subquests then self.subquests:stop() end
  if not self._attached then return end

  Event.MiniMenuReady.Unsubscribe(EVENT_REF)
  self._attached = false
end

return QuestMenu
