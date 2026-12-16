--- Quest series in the game's journal: the series' row, and the part cards on the panel it opens
local Constants = require("src/game/questsearch/constants")
local SeriesList = require("src/data/series")

local EVENT_ID = "questhelper:subquests"
local INTERVAL = 10
local MARKER = Constants.HELPER_MARKER

---@param text string?
---@return string
local function key(text)
  text = tostring(text or "")
  if text:sub(1, #MARKER) == MARKER then text = text:sub(#MARKER + 1) end
  -- finished cards end in (Completed)
  text = text:gsub("<[^>]*>", " "):lower():gsub("%(completed%)", " ")
  text = text:gsub("[%p%c]", " "):gsub("%s+", " ")
  return text:match("^%s*(.-)%s*$") or ""
end

---@class SubquestSeries
---@field configName string
---@field name string
---@field sortName string?
---@field parts string[] part configs with a helper, in the game's order

---@class Subquests
---@field series SubquestSeries[] series with a part in the roster
---@field rosterName table<string, string> part config to its roster name
---@field byKey table<string, string> card text to part config
---@field journals table<integer, SubquestSeries> by the interface of their panel
---@field quests table
---@field private _attached boolean
local Subquests = {}
Subquests.__index = Subquests

---@param entries Quest[] the quest roster
---@param quests table config.Quest
---@param interfaces table<string, integer>? id.Interface
---@return Subquests
function Subquests.new(entries, quests, interfaces)
  local self = setmetatable({ series = {}, rosterName = {}, byKey = {}, journals = {}, quests = quests, _attached = false }, Subquests)
  for _, e in ipairs(entries) do
    if e.configName then self.rosterName[e.configName] = e.name end
  end

  for _, s in ipairs(SeriesList) do
    local cfg = quests[s.configName]
    local parts = {}
    for _, configName in ipairs(s.parts) do
      if self.rosterName[configName] then parts[#parts + 1] = configName end
    end
    if cfg and #parts > 0 then
      local series = { configName = s.configName, name = cfg.name, sortName = cfg.sortName, parts = parts }
      self.series[#self.series + 1] = series
      for _, configName in ipairs(parts) do
        local part = quests[configName]
        local partName = part and part.name or self.rosterName[configName]
        for _, text in ipairs({ self.rosterName[configName], partName, cfg.name .. " " .. partName }) do
          self.byKey[key(text)] = configName
        end
      end
      local journal = interfaces and interfaces[s.journal]
      if journal then self.journals[journal] = series end
    end
  end
  return self
end

---Names the journal shows for the series
---@return string[]
function Subquests:seriesNames()
  local names = {}
  for _, s in ipairs(self.series) do
    names[#names + 1] = s.name
    if s.sortName then names[#names + 1] = s.sortName end
  end
  return names
end

---@param name string as the journal shows it
---@return string? configName
function Subquests:seriesNamed(name)
  for _, s in ipairs(self.series) do
    if key(s.name) == key(name) or (s.sortName and key(s.sortName) == key(name)) then return s.configName end
  end
end

---The first part not finished
---@param seriesConfig string
---@return string?
function Subquests:nextPart(seriesConfig)
  for _, s in ipairs(self.series) do
    if s.configName == seriesConfig then
      for _, configName in ipairs(s.parts) do
        local q = self.quests[configName]
        if not (q and q.hasFinishedQuest) then return self.rosterName[configName] end
      end
      return self.rosterName[s.parts[#s.parts]]
    end
  end
end

---@param component ui.Component
---@param ancestor ui.Component
local function within(component, ancestor)
  local node = component
  while node do
    if node.staticID == ancestor.staticID then return true end
    node = node.parent
  end
  return false
end

---The part whose card holds component
---@param component ui.Component
---@param cards ui.Text[] the panel's part texts
---@return string?
function Subquests:partAt(component, cards)
  if #cards == 0 then return nil end
  local node = component
  while node do
    local found
    for _, text in ipairs(cards) do
      if within(text, node) then
        -- the cards' common parent
        if found then return nil end
        found = text
      end
    end
    if found then return self.rosterName[self.byKey[key(found.content)]] end
    node = node.parent
  end
end

---An open panel's part texts
---@param interfaceID integer
---@return ui.Text[]
function Subquests:cards(interfaceID)
  local out = {}
  if not self.journals[interfaceID] or ui.Interfaces:GetInterface(interfaceID) == nil then return out end
  local static = 0
  local c = ui.Interfaces:GetComponent((interfaceID << 16) | static)
  while c do
    if c.type == ui.ComponentType.LABEL then
      local text = c --[[@as ui.Text]]
      if self.byKey[key(text.content)] then out[#out + 1] = text end
    end
    static = static + 1
    c = ui.Interfaces:GetComponent((interfaceID << 16) | static)
  end
  return out
end

---Marks part cards, or unmarks them
---@param marked boolean
function Subquests:mark(marked)
  for interfaceID in pairs(self.journals) do
    for _, c in ipairs(self:cards(interfaceID)) do
      local content = c.content or ""
      local has = content:sub(1, #MARKER) == MARKER
      if marked and not has then c.content = MARKER .. content end
      if not marked and has then c.content = content:sub(#MARKER + 1) end
    end
  end
end

function Subquests:start()
  if self._attached or next(self.journals) == nil then return end
  -- the game rewrites card text on redraw
  Event.Logic.Subscribe(EVENT_ID, function(e)
    if e.logicTick % INTERVAL == 0 then self:mark(true) end
  end)
  self._attached = true
end

function Subquests:stop()
  if not self._attached then return end
  Event.Logic.Unsubscribe(EVENT_ID)
  self._attached = false
  self:mark(false)
end

return Subquests
