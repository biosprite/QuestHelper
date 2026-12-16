local Constants = require("src/game/questsearch/constants")
local Util = require("src/util")

---@class NativeQuestFilter
---@field components QuestSearchComponents
---@field helpers table<string, boolean> names of the quests with a helper
---@field original table<integer, table> each row as the game had it
---@field private _lastOriginal table<integer, table> the pass before's, emptied and filled again
---@field private _entries table[] refilled every pass
---@field private _starred table[] the rows starred by the last pass
local QuestFilter = {}
QuestFilter.__index = QuestFilter

---@param content string
---@return string
local function unmarkedContent(content)
  local marker = Constants.HELPER_MARKER
  local start = 1
  -- Loops rather than strips once, so rows already stacked by an earlier session recover.
  while content:sub(start, start + #marker - 1) == marker do
    start = start + #marker
  end
  return content:sub(start)
end

---@param value string?
---@return string
local function normalise(value)
  local text = tostring(value or "")
  text = text:gsub("<[^>]+>", "")
  text = text:lower()
  text = text:gsub("[%p%c]", " ")
  text = text:gsub("%s+", " ")
  return text:match("^%s*(.-)%s*$") or ""
end

---@param component ui.Component
---@return string
local function readContent(component) return component.type == ui.ComponentType.LABEL and (component.content or "") or "" end

---A row's three ids packed in one number
---@param component ui.Component
---@return integer
local function componentKey(component) return component.staticID << 32 | (component.categoryID + 1) << 16 | (component.dynamicID + 1) end

---@param component ui.Component
---@param content string
---@return boolean
local function isQuestRow(component, content)
  return content ~= "" and component.type == ui.ComponentType.LABEL and component.height == Constants.ROW_HEIGHT
end

---@param names string[]
---@return table<string, boolean>
---@return integer
local function helperIndex(names)
  local index, count = {}, 0
  for _, name in ipairs(names) do
    local key = normalise(name)
    if key ~= "" and not index[key] then
      index[key] = true
      count = count + 1
    end
  end
  return index, count
end

---@param components QuestSearchComponents
---@param helperNames string[]? Journal names of the quests that have a helper
---@return NativeQuestFilter
function QuestFilter.new(components, helperNames)
  local helpers, helperCount = helperIndex(helperNames or {})
  return setmetatable({
    components = components,
    helpers = helpers,
    helperCount = helperCount,
    helperOnly = false,
    query = "",
    hint = nil,
    lastVisible = 0,
    laidOut = false,
    original = {},
    _lastOriginal = {},
    _entries = {},
    _starred = {},
    contentScroll = nil,
    status = nil,
    appliedStatus = nil,
    scrollResetPending = false,
    dirty = false,
  }, QuestFilter)
end

---Whether rows are being hidden, by search text or by the quest helper filter.
---@return boolean
function QuestFilter:_Filtering() return self.query ~= "" or self.helperOnly end

---@param component ui.Component
---@param visible boolean
---@param key integer
---@return table
function QuestFilter:_Remember(component, visible, key)
  local remembered = self.original[key]
  local shown = readContent(component)
  local content = remembered and shown == remembered.appliedContent and remembered.content or unmarkedContent(shown)

  if remembered == nil or remembered.component ~= component then
    remembered = {
      component = component,
      -- a nil one crashes the client
      ids = { component.interfaceID, component.staticID, component.categoryID, component.dynamicID },
      x = component.x,
      y = component.y,
      hidden = component.hidden == true,
      nativeVisible = visible == true,
      shown = shown,
      content = content,
      searchText = normalise(content),
      appliedX = nil,
      appliedY = nil,
      appliedHidden = nil,
      appliedContent = nil,
    }
    self.original[key] = remembered
    return remembered
  end

  remembered.shown = shown
  local nativeVisible = visible == true
  if remembered.appliedHidden ~= nil and component.hidden == remembered.appliedHidden then
    local appliedHidden = component.hidden
    component.hidden = remembered.hidden
    nativeVisible = component.visible == true
    component.hidden = appliedHidden
  end

  local positionChanged = remembered.appliedX == nil or component.x ~= remembered.appliedX or component.y ~= remembered.appliedY
  if positionChanged then
    remembered.x = component.x
    remembered.y = component.y
  end

  local hiddenChanged = remembered.appliedHidden == nil or component.hidden ~= remembered.appliedHidden
  if hiddenChanged then remembered.hidden = component.hidden == true end

  if positionChanged or hiddenChanged or nativeVisible ~= remembered.nativeVisible then remembered.nativeVisible = nativeVisible end

  if content ~= remembered.content and content ~= remembered.appliedContent then
    remembered.content = content
    remembered.searchText = normalise(content)
    remembered.appliedContent = nil
  end
  return remembered
end

---@return ui.Component?
---@return table[]
---@return number?
function QuestFilter:_Collect()
  local quests = self.components:Get("QUESTS")
  if quests == nil then return nil, {}, nil end

  local entries, current = self._entries, self._lastOriginal
  local count, firstY = 0, nil
  Util.clear(current)
  ---@param component ui.Component
  ---@param visible boolean
  ---@param dynamic boolean
  ---@return boolean
  local function collect(component, visible, dynamic)
    local key = componentKey(component)
    local remembered = self:_Remember(component, visible, key)
    current[key] = remembered
    local questRow = dynamic and isQuestRow(component, remembered.content)
    count = count + 1
    local entry = entries[count] or {}
    entry.component, entry.remembered, entry.isQuestRow = component, remembered, questRow
    entry.isHelper = questRow and self.helpers[remembered.searchText] == true
    entry.searchText = questRow and remembered.searchText or ""
    entries[count] = entry
    if remembered.nativeVisible and remembered.y >= 0 and (firstY == nil or remembered.y < firstY) then firstY = remembered.y end
    return false
  end
  quests:IterateStaticComponents(function(component, visible) return collect(component, visible, false) end)
  quests:IterateDynamicComponents(function(component, visible) return collect(component, visible, true) end)
  self.original, self._lastOriginal = current, self.original
  Util.trim(entries, count)

  table.sort(entries, function(left, right) return left.remembered.y < right.remembered.y end)
  return quests, entries, firstY or 0
end

---@param entry table
---@param hidden boolean
---@param y number?
---@return nil
function QuestFilter:_SetState(entry, hidden, y)
  local component = entry.component
  local remembered = entry.remembered
  local targetHidden = remembered.hidden or hidden
  local targetX = remembered.x
  local targetY = y or remembered.y

  if component.hidden ~= targetHidden then component.hidden = targetHidden end
  if component.x ~= targetX or component.y ~= targetY then component:SetPos(targetX, targetY) end
  remembered.appliedX = targetX
  remembered.appliedY = targetY
  remembered.appliedHidden = targetHidden
end

---Take the row's live geometry as the new baseline; used while the game owns the layout.
---@param entry table
---@return nil
function QuestFilter:_Observe(entry)
  local component, remembered = entry.component, entry.remembered

  remembered.x, remembered.y = component.x, component.y
  remembered.hidden = component.hidden == true
  remembered.appliedX, remembered.appliedY, remembered.appliedHidden = nil, nil, nil
end

---Prefix the rows we have a helper for; the mark is stripped from the search text.
---@param entry table
---@param marked boolean
---@return nil
function QuestFilter:_SetMarker(entry, marked)
  local remembered = entry.remembered
  local desired = marked and (Constants.HELPER_MARKER .. remembered.content) or remembered.content

  if remembered.shown ~= desired then
    entry.component.content = desired
    remembered.shown = desired
  end
  remembered.appliedContent = desired
end

---@param quests ui.Component
---@param visibleCount integer
---@param firstY number
---@return nil
function QuestFilter:_UpdateScroll(quests, visibleCount, firstY)
  local width, height = quests.scrollWidth, quests.scrollHeight

  if self.contentScroll == nil then
    self.contentScroll = {
      width = width,
      height = height,
      appliedWidth = nil,
      appliedHeight = nil,
    }
  else
    if self.contentScroll.appliedWidth == nil or width ~= self.contentScroll.appliedWidth then self.contentScroll.width = width end
    if self.contentScroll.appliedHeight == nil or height ~= self.contentScroll.appliedHeight then self.contentScroll.height = height end
  end

  local desiredHeight = self.contentScroll.height
  if self:_Filtering() then desiredHeight = math.max(quests.height, firstY + visibleCount * Constants.ROW_SPACING) end

  if width ~= self.contentScroll.width or height ~= desiredHeight then quests:SetScrollSize(self.contentScroll.width, desiredHeight) end
  if self.scrollResetPending then quests:SetScrollPos(0, 0) end
  self.contentScroll.appliedWidth = self.contentScroll.width
  self.contentScroll.appliedHeight = desiredHeight
  self.scrollResetPending = false
end

---@param visibleCount integer
---@return nil
function QuestFilter:_UpdateStatus(visibleCount)
  local status = self.components:Get("LABEL_STATUS")
  if status == nil then return end

  local current = readContent(status)
  if self.status == nil then
    self.status = current
  elseif self.appliedStatus == nil or current ~= self.appliedStatus then
    self.status = current
  end

  local desired = self.status
  if self.hint ~= nil then
    desired = self.hint
  elseif self:_Filtering() then
    local suffix = visibleCount == 1 and "result" or "results"
    desired = self.query ~= "" and formatStr("Showing {} search {}", visibleCount, suffix)
      or formatStr("Showing {} quest helper {}", visibleCount, suffix)
  end
  if current ~= desired then status.content = desired end
  self.appliedStatus = desired
end

---@return boolean
function QuestFilter:Apply()
  local quests, entries, firstY = self:_Collect()
  if quests == nil then
    self.dirty = true
    return false
  end

  -- marks are rewritten constantly, but rows only move while we filter: the game owns
  -- their layout otherwise, and writing positions back would pin them where we found them
  local filtering = self:_Filtering()
  local restoring = self.laidOut and not filtering
  local visibleCount, starred = 0, 0

  for _, entry in ipairs(entries) do
    local remembered = entry.remembered
    local matches = entry.isQuestRow
      and remembered.nativeVisible
      and (self.query == "" or entry.searchText:find(self.query, 1, true) ~= nil)
      and (not self.helperOnly or entry.isHelper)

    if entry.isQuestRow then self:_SetMarker(entry, entry.isHelper) end
    if entry.isHelper then
      starred = starred + 1
      self._starred[starred] = remembered
    end

    if not filtering then
      if restoring then
        self:_SetState(entry, false, remembered.y)
      else
        self:_Observe(entry)
      end
    elseif matches then
      local y = firstY + visibleCount * Constants.ROW_SPACING
      visibleCount = visibleCount + 1
      self:_SetState(entry, false, y)
    else
      self:_SetState(entry, true, remembered.y)
    end
  end

  Util.trim(self._starred, starred)
  if filtering or restoring then self:_UpdateScroll(quests, visibleCount, firstY) end
  self.lastVisible = visibleCount
  self:_UpdateStatus(visibleCount)
  self.laidOut = filtering
  self.dirty = false
  return true
end

---@param value string?
---@return boolean
function QuestFilter:SetQuery(value)
  local query = normalise(value)
  if query == self.query then return false end
  self.query = query
  self.scrollResetPending = true
  self.dirty = true
  self:Apply()
  return true
end

---Hovering a control borrows the status line; the game's own text comes back on leave.
---@param hint string? nil restores the list's own text
---@return nil
function QuestFilter:SetHint(hint)
  if hint == self.hint then return end

  self.hint = hint
  self:_UpdateStatus(self.lastVisible)
end

---@param helperOnly boolean
---@return boolean
function QuestFilter:SetHelperOnly(helperOnly)
  if helperOnly == self.helperOnly then return false end
  self.helperOnly = helperOnly
  self.scrollResetPending = true
  self.dirty = true
  self:Apply()
  return true
end

---Whether a starred row still reads as it was left
---@param remembered table
---@return boolean
local function stillStarred(remembered)
  local ids = remembered.ids
  if not (ids[1] and ids[2] and ids[3] and ids[4]) then return false end
  local row = ui.Interfaces:GetComponent(ids[1], ids[2], ids[3], ids[4])
  return row ~= nil and readContent(row) == remembered.appliedContent
end

---Due once a second, or when stars went missing
---@param tick integer
---@return boolean
function QuestFilter:NeedsUpdate(tick)
  local starred = self._starred
  if self.dirty or self:_Filtering() or #starred == 0 or tick % Constants.FULL_FILTER_INTERVAL == 0 then return true end
  return not (stillStarred(starred[1]) and stillStarred(starred[(#starred + 1) // 2]) and stillStarred(starred[#starred]))
end

---@return nil
function QuestFilter:Restore()
  local quests, entries = self:_Collect()
  self.laidOut = false
  for _, entry in ipairs(entries) do
    if entry.isQuestRow then self:_SetMarker(entry, false) end
    self:_SetState(entry, false, entry.remembered.y)
  end

  if quests ~= nil and self.contentScroll ~= nil then quests:SetScrollSize(self.contentScroll.width, self.contentScroll.height) end

  local status = self.components:Get("LABEL_STATUS")
  if status ~= nil and self.status ~= nil then status.content = self.status end
  self.original, self.contentScroll, self.status, self.appliedStatus = {}, nil, nil, nil
  self._lastOriginal, self._entries, self._starred = {}, {}, {}
end

return QuestFilter
