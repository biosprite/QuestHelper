local Util = require("src/ui/util")

-- Requirement -> display-row transforms.
---@class RequirementsData
local RequirementsData = {}

---@class ReqRow
---@field text string
---@field met boolean? # true/false if known, nil if unknown/not applicable
---@field icon integer?

---@param req Requirement
---@return boolean? met
function RequirementsData.metState(req)
  if not req.indeterminate or req:indeterminate() then return nil end
  return req:check()
end

---TODO: Not everything is a req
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

    local met = dim and nil or RequirementsData.metState(req)
    local skillIcon = Util.skillToSpriteId((req--[[@as SkillRequirement]]).skillType)
    rows[#rows + 1] = { text = req:getDisplayText(), met = met, icon = skillIcon }
  end

  for _, r in ipairs(reqs or {}) do
    consider(r --[[@as Requirement]])
  end
  return rows
end

return RequirementsData
