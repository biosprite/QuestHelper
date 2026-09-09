---Put a var's running total on the end of a step's line, as "(3/10)". The game keeps the tally, so
---this reads it rather than counting: a firefly that got away never inflates it.
---@param base string?
---@param varName string
---@param target integer
---@return string?
local function withCount(base, varName, target)
  local v = var.VarPlayer[varName]
  if base == nil or v == nil or type(v.value) ~= "number" then return base end
  return base .. " (" .. v.value .. "/" .. target .. ")"
end

return withCount
