--- Folds the parts of a quest series into one row of the quest list
local Types = require("src/types")

local HelperState = Types.HelperState

---@class Series
---@field name string
---@field alphabeticName string
---@field parts string[] part names, in the order the game numbers them

---@class QuestGroup : HelperInfo
---@field parts HelperInfo[] the parts the filters keep, in the order they are best done
---@field next HelperInfo? the first part not done yet
---@field done integer
---@field total integer
---@field rank integer? the optimal order slot of the next part

---@class QuestPart : HelperInfo
---@field label string the name with its series' in front
---@field rank number? the optimal order slot

---@class QuestGroups
local QuestGroups = {}

---The series under their in-game names
---@param list SeriesEntry[]
---@param quests table config.Quest
---@return Series[]
function QuestGroups.resolve(list, quests)
  local out = {}
  for _, s in ipairs(list) do
    local q = quests[s.configName]
    if q then
      local parts = {}
      for _, configName in ipairs(s.parts) do
        local part = quests[configName]
        if part then parts[#parts + 1] = part.name end
      end
      out[#out + 1] = { name = q.name, alphabeticName = q.sortName, parts = parts }
    end
  end
  return out
end

---Parts in optimal order
---@param parts HelperInfo[]
---@param series Series
---@param rank table<string, integer>
local function sortParts(parts, series, rank)
  local slot, index = {}, {}
  for i, name in ipairs(series.parts) do
    index[name] = i
  end
  for _, p in ipairs(parts) do
    slot[p] = rank[p.name] or rank[series.name] or math.huge
  end
  table.sort(parts, function(a, b)
    if slot[a] ~= slot[b] then return slot[a] < slot[b] end
    return index[a.name] < index[b.name]
  end)
  return slot
end

---@param parts HelperInfo[]
---@return HelperState
---@return integer done
local function rollUp(parts)
  local done, started = 0, false
  for _, p in ipairs(parts) do
    if p.state == HelperState.COMPLETED then done = done + 1 end
    if p.state == HelperState.IN_PROGRESS then started = true end
  end
  if done == #parts then return HelperState.COMPLETED, done end
  if started or done > 0 then return HelperState.IN_PROGRESS, done end
  return HelperState.NOT_STARTED, done
end

---@param series Series
---@param parts HelperInfo[] every part in the list, sorted
---@param slot table<HelperInfo, number>
---@param shown HelperInfo[]
---@return QuestGroup
local function group(series, parts, slot, shown)
  local state, done = rollUp(parts)
  local nextPart
  for _, p in ipairs(parts) do
    if p.state ~= HelperState.COMPLETED then
      nextPart = p
      break
    end
  end
  local members, miniquest, seasonal = false, true, true
  for _, p in ipairs(shown) do
    if p.members then members = true end
    if not p.miniquest then miniquest = false end
    if not p.seasonal then seasonal = false end
  end
  local at = slot[nextPart or parts[#parts]]
  return {
    name = series.name,
    alphabeticName = series.alphabeticName,
    state = state,
    members = members,
    miniquest = miniquest,
    seasonal = seasonal,
    parts = shown,
    next = nextPart,
    done = done,
    total = #parts,
    rank = at ~= math.huge and at or nil,
  }
end

---The kept parts as rows of their own
---@param series Series
---@param kept HelperInfo[] in optimal order
---@param slot table<HelperInfo, number>
---@return QuestPart[]
local function flatten(series, kept, slot)
  local out = {}
  for i, p in ipairs(kept) do
    local at = slot[p]
    out[i] = {
      name = p.name,
      alphabeticName = p.alphabeticName,
      state = p.state,
      members = p.members,
      miniquest = p.miniquest,
      seasonal = p.seasonal,
      label = p.name:find(series.name, 1, true) == 1 and p.name or series.name .. ": " .. p.name,
      -- the fraction keeps tied parts in order
      rank = at ~= math.huge and at + (i - 1) / #kept or nil,
    }
  end
  return out
end

---The list's rows, series grouped
---@param helpers HelperInfo[] every quest in the list
---@param series Series[]
---@param rank table<string, integer> optimal order slots, by quest or series name
---@param pick fun(list: HelperInfo[], seriesName: string?): HelperInfo[] the ones the filters keep
---@param flat boolean? parts as rows of their own instead
---@return (HelperInfo|QuestGroup|QuestPart)[] rows
---@return integer shown quests in the rows, parts counted one by one
function QuestGroups.rows(helpers, series, rank, pick, flat)
  local byName, grouped = {}, {}
  for _, h in ipairs(helpers) do
    byName[h.name] = h
  end

  local rows, shown = {}, 0
  for _, s in ipairs(series) do
    local parts = {}
    for _, name in ipairs(s.parts) do
      local h = byName[name]
      if h then
        parts[#parts + 1] = h
        grouped[h] = true
      end
    end
    if #parts > 0 then
      local slot = sortParts(parts, s, rank)
      -- pick keeps the order it is given
      local kept = pick(parts, s.name)
      if flat then
        for _, row in ipairs(flatten(s, kept, slot)) do
          rows[#rows + 1] = row
        end
      elseif #kept > 0 then
        rows[#rows + 1] = group(s, parts, slot, kept)
      end
      shown = shown + #kept
    end
  end

  local loose = {}
  for _, h in ipairs(helpers) do
    if not grouped[h] then loose[#loose + 1] = h end
  end
  for _, h in ipairs(pick(loose)) do
    rows[#rows + 1] = h
    shown = shown + 1
  end
  return rows, shown
end

return QuestGroups
