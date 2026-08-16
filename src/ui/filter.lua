---@alias FilterFunc fun(helpers: HelperInfo[], data: any): HelperInfo[]

---@class Filter
---@field [string] FilterFunc
local Filter = {}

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
---@param state HelperState | "ALL"
function Filter.byStatus(helpers, state)
  if state == "ALL" then return helpers end

  local res = {}
  for _, h in ipairs(helpers) do
    if h.state == state then res[#res + 1] = h end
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
