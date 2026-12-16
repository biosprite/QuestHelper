local Util = {}

function Util.copy(t, seen)
  if type(t) ~= "table" then return t end

  if getmetatable(t) then
    -- has a metatable => it's a class instance (Requirement, Step, Helper, ...)
    -- meant to be shared
    return t
  end

  seen = seen or {}
  if seen[t] then return seen[t] end -- cycles protection

  local c = {}
  seen[t] = c
  for k, v in pairs(t) do
    c[k] = Util.copy(v, seen)
  end
  return c
end

---Cuts a list back to its first n.
---@param list any[]
---@param n integer
function Util.trim(list, n)
  for i = #list, n + 1, -1 do
    list[i] = nil
  end
end

---Same data; class instances by identity.
---@param a any
---@param b any
---@return boolean
function Util.same(a, b)
  if a == b then return true end
  if type(a) ~= "table" or type(b) ~= "table" or getmetatable(a) or getmetatable(b) then return false end
  for k, v in pairs(a) do
    if not Util.same(v, b[k]) then return false end
  end
  for k in pairs(b) do
    if a[k] == nil then return false end
  end
  return true
end

---Empties a table to fill again.
---@param t table
function Util.clear(t)
  for k in pairs(t) do
    t[k] = nil
  end
end

return Util
