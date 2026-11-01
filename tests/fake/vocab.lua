local DIR = "tests/fake/vocab/"

local cache = {}

---@class VocabRow
---@field id integer
---@field name string
---@field cols string[] # every column, the id and name included; split on first use

---@class Vocab
---@field set table<string, true>
---@field sorted string[]
---@field byName table<string, VocabRow>
---@field byId table<integer, VocabRow>

local rowMt = {
  __index = function(row, k)
    if k ~= "cols" then return nil end
    local cols = {}
    for col in (row.line .. ","):gmatch("%s*([^,]-)%s*,") do
      cols[#cols + 1] = col
    end
    rawset(row, "cols", cols)
    return cols
  end,
}

---@param t string
---@return Vocab? # nil when there is no list for this table
return function(t)
  if cache[t] ~= nil then return cache[t] or nil end

  local path = DIR .. t .. ".csv"
  local file = io.open(path, "r")
  if not file then
    path = DIR .. t .. ".txt"
    file = io.open(path, "r")
  end
  if not file then
    cache[t] = false
    return nil
  end
  local text = file:read("a")
  file:close()

  local set, sorted, byName, byId = {}, {}, {}, {}
  local n = 0
  for line in text:gmatch("[^\r\n]+") do
    n = n + 1
    local id, name = line:match("^%s*(%-?%d+)%s*,%s*([^,%s]+)")
    if id then
      local row = setmetatable({ id = math.tointeger(tonumber(id)), name = name, line = line }, rowMt)
      if not set[name] then
        set[name] = true
        sorted[#sorted + 1] = name
      end
      byName[name] = row
      byId[row.id] = row
    elseif n > 1 and line:match("%S") then
      error(("%s:%d is not id,NAME: %s"):format(path, n, line), 0)
    end
  end

  table.sort(sorted)
  local v = { set = set, sorted = sorted, byName = byName, byId = byId }
  cache[t] = v
  return v
end
