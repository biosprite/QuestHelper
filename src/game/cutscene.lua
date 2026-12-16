local Cutscene = {}

local status ---@type VarType?

function Cutscene.isActive()
  status = status or var.VarPlayer.CUTSCENE_STATUS
  local current = status
  if current and type(current.value) == "boolean" then return current.value end
  if current and type(current.value) == "number" then return current.value ~= 0 end
  -- CUTSCENE_STATUS is bit zero of CUTSCENE_VAR.
  local packed = var.VarPlayer.CUTSCENE_VAR
  return packed ~= nil and type(packed.value) == "number" and (packed.value & 1) ~= 0
end

---@param leaf Step?
---@return boolean
function Cutscene.hides(leaf) return Cutscene.isActive() and not (leaf and leaf:allowsInCutscene()) end

return Cutscene
