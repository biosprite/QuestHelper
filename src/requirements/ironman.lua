-- Whether the account is an ironman of any kind.
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")

---@class IronmanRequirement
local IronmanRequirement = {}

-- any one of these marks the account
local FLAGS = { "IRONMAN_ENABLED", "HARDCORE_ENABLED", "GROUP_IRONMAN_ENABLED", "GROUP_HARDCORE_ENABLED" }

---Any ironman account
---@param text string? defaults to "Ironman account"
---@return Composite
function IronmanRequirement:new(text)
  local flags = {}
  for i, flag in ipairs(FLAGS) do
    flags[i] = VarRequirement:new(flag, 1, "==", "VarPlayer")
  end
  return Logic.OR(flags):setName(text or "Ironman account")
end

---@return boolean
function IronmanRequirement.isIronman()
  for _, flag in ipairs(FLAGS) do
    local v = var.VarPlayer[flag]
    if v and v.value == 1 then return true end
  end
  return false
end

---Splits off the requirements marked :ironman()
---@generic R: Requirement
---@param reqs R[]
---@return R[] everyone
---@return R[] ironmen
function IronmanRequirement.split(reqs)
  local everyone, ironmen = {}, {}
  for _, req in ipairs(reqs or {}) do
    local list = req.forIronmen and ironmen or everyone
    list[#list + 1] = req
  end
  return everyone, ironmen
end

---The requirements not marked :ironman()
---@generic R: Requirement
---@param reqs R[]
---@return R[]
function IronmanRequirement.forEveryone(reqs) return (IronmanRequirement.split(reqs)) end

---The requirements this account needs
---@generic R: Requirement
---@param reqs R[]
---@return R[]
function IronmanRequirement.forAccount(reqs)
  if IronmanRequirement.isIronman() then return reqs end
  return IronmanRequirement.forEveryone(reqs)
end

return IronmanRequirement
