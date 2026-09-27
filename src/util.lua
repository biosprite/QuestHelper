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

return Util
