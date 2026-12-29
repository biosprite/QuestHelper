local HelperState = require("src/types").HelperState

---@class Filter
local Filter = {}

---@param helpers HelperInfo[]
---@param query string
---@return HelperInfo[]
function Filter.byName(helpers, query)
  if query == "" then return helpers end

  local needle = query:lower()
  local res = {}
  for _, h in ipairs(helpers) do
    if h.name:lower():find(needle, 1, true) then res[#res + 1] = h end
  end

  return res
end

---@param helpers HelperInfo[]
---@param filters table<string, boolean>
---@return HelperInfo[]
function Filter.byFilters(helpers, filters)
  local res = {}
  local anyState = filters.completed or filters.inProgress or filters.notStarted
  for _, h in ipairs(helpers) do
    if not h.hidden then
      local keep = true
      if h.state == HelperState.COMPLETED then
        keep = filters.completed == true
      elseif h.state == HelperState.IN_PROGRESS then
        keep = filters.inProgress == true
      elseif h.state == HelperState.NOT_STARTED then
        keep = filters.notStarted == true
      elseif h.state == HelperState.UNKNOWN then
        keep = anyState == true
      end

      if keep and not filters.locked and h.state == HelperState.NOT_STARTED and h.canStart == false then keep = false end

      if keep then
        if h.seasonal then
          if not filters.seasonal then keep = false end
        elseif h.miniquest then
          if not filters.miniquests then keep = false end
        elseif not filters.quests then
          keep = false
        end
      end

      if keep then
        local members = h.members == true
        if members and not filters.members then
          keep = false
        elseif not members and not filters.free then
          keep = false
        end
      end

      if keep then res[#res + 1] = h end
    end
  end
  return res
end

return Filter
