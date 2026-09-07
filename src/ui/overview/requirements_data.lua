local Reward = require("src/rewards")
local Util = require("src/ui/util")

-- Requirement -> display-row transforms.
---@class RequirementsData
local RequirementsData = {}

---@class ReqRow
---@field text string
---@field met boolean? # true/false if known, nil if unknown/not applicable
---@field icon integer?
---@field rightAlign string?

---@param req Requirement
---@return boolean? met
function RequirementsData.metState(req)
  if not req.indeterminate or req:indeterminate() then return nil end
  return req:check()
end

---@param req Requirement
---@return boolean
function RequirementsData.isVisible(req)
  if not req.shouldDisplay then return true end
  return req:shouldDisplay()
end

---@param reqs (Requirement|Requirement[])[]
---@param dim boolean? # if true, never resolve met-state (compact "recommended" rows)
---@return ReqRow[]
function RequirementsData.rows(reqs, dim)
  local rows = {}

  ---@param req Requirement
  local function consider(req)
    if not RequirementsData.isVisible(req) then return end
    local met
    if dim then
      -- TODO: figure out a way to improve this?
      -- we need to check to update the number but just throw away the result
      RequirementsData.metState(req)
      met = nil
    else
      met = RequirementsData.metState(req)
    end

    local icon = req.icon or Util.skillToSpriteId((req--[[@as SkillRequirement]]).skillType)
    local rightAlign
    if
      (req--[[@as ItemRequirement]]).getQuantityText
    then
      rightAlign = (req--[[@as ItemRequirement]]):getQuantityText()
    elseif
      (req--[[@as CombatEncounter]]).getLevel
    then
      rightAlign = (req--[[@as CombatEncounter]]):getLevel()
    end
    rows[#rows + 1] = { text = req:getDisplayText(), rightAlign = rightAlign, met = met, icon = icon }
  end

  for _, r in ipairs(reqs or {}) do
    consider(r --[[@as Requirement]])
  end
  return rows
end

return RequirementsData
