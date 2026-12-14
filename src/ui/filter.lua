local HelperState = require("src/types").HelperState

---@enum FilterOption
local FilterOption = {
  ALL = "ALL",
  IN_PROGRESS = HelperState.IN_PROGRESS,
  NOT_STARTED = HelperState.NOT_STARTED,
  COMPLETED = HelperState.COMPLETED,
  MEMBERS = "MEMBERS",
  FREE = "FREE",
  CANSTART = "CANSTART",
}

---@alias FilterFunc fun(helpers: HelperInfo[], data: any): HelperInfo[]

---@class Filter
---@field [string] FilterFunc
local Filter = {
  FilterOption = FilterOption,
}

---@param helpers HelperInfo[]
---@param query string
---@return HelperInfo[]
function Filter.byName(helpers, query)
  if query == "" then return helpers end

  local res = {}
  for _, h in ipairs(helpers) do
    if h.name:lower():find(query:lower(), 1, true) then res[#res + 1] = h end
  end

  return res
end

---@param helpers HelperInfo[]
---@param opt FilterOption
function Filter.byOption(helpers, opt)
  if opt == FilterOption.ALL then return helpers end

  local res = {}

  -- filtered by state
  if opt == HelperState.COMPLETED or opt == HelperState.IN_PROGRESS or opt == HelperState.NOT_STARTED or opt == HelperState.UNKNOWN then
    for _, h in ipairs(helpers) do
      if h.state == opt then res[#res + 1] = h end
    end
    -- other filters
  elseif opt == FilterOption.MEMBERS then
    for _, h in ipairs(helpers) do
      if h.members then res[#res + 1] = h end
    end
  elseif opt == FilterOption.FREE then
    for _, h in ipairs(helpers) do
      if h.members == false then res[#res + 1] = h end
    end
  elseif opt == FilterOption.CANSTART then
    for _, h in ipairs(helpers) do
      if h.canStart then res[#res + 1] = h end
    end
  end

  return res
end

---@param helpers HelperInfo[]
---@param hideMiniquest boolean
function Filter.byMiniquest(helpers, hideMiniquest)
  if not hideMiniquest then return helpers end

  local res = {}
  for _, h in ipairs(helpers) do
    if not h.name:lower():match("miniquest") then res[#res + 1] = h end
  end

  return res
end

return Filter
