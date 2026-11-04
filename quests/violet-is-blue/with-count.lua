local WithCount = {}

---A var's running total, or nil while the game has no number for it.
---@param varName string
---@return number?
function WithCount.value(varName)
  local v = var.VarPlayer[varName]
  local value = v and v.value
  if type(value) ~= "number" then return nil end
  return value
end

---Put a var's running total on the end of a step's line, as "(3/10)". The game keeps the tally, so
---this reads it rather than counting: a firefly that got away never inflates it.
---@param base string?
---@param varName string
---@param target integer
---@return string?
function WithCount.append(base, varName, target)
  local n = WithCount.value(varName)
  if base == nil or n == nil then return base end
  return base .. " (" .. n .. "/" .. target .. ")"
end

return WithCount
