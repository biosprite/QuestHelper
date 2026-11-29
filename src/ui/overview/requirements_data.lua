local Reward = require("src/rewards")
local Util = require("src/ui/util")

-- Requirement -> display-row transforms.
---@class RequirementsData
local RequirementsData = {}

---@class ReqRow
---@field text string
---@field met boolean? # true/false if known, nil if unknown/not applicable
---@field icon integer?
---@field item integer? # an object, drawn as its inventory icon
---@field itemQty integer? # picks the icon of a stack, like a coin pile
---@field rightAlign string?
---@field banked boolean?
---@field note string?
---@field parts ReqRow[]? # a named composite's parts, drawn as a dropdown
---@field composite Composite? # the one the parts came from, keying the dropdown
---@field open boolean? # whether the dropdown starts open

---@class ReqRowOptions
---@field skillNames boolean? "Cooking 38" rather than just the level

---A skill's icon, or its first part's
---@param req Requirement
---@return integer?
local function skillIcon(req)
  local icon = Util.skillToSpriteId((req--[[@as SkillRequirement]]).skillType)
  local first = (req--[[@as Composite]]).parts and (req--[[@as Composite]]).parts[1]
  if icon or not first then return icon end
  return skillIcon(first)
end

---@param req Requirement
---@param skillNames boolean?
---@return string
local function textOf(req, skillNames)
  local skill = req --[[@as SkillRequirement]]
  if skillNames and skill.getSkillAndLevel and skill.text == tostring(skill.level) then return skill:getSkillAndLevel() end
  return req:getDisplayText()
end

---@param req Requirement
---@return boolean
---@return string?
function RequirementsData.bankState(req)
  if not req.bankCount then return false end
  local bank = req:bankCount()
  local carried = req:totalCount(false, { bank = false, ground = false })
  if not bank or bank <= 0 or not carried or carried >= req.qty then return false end
  local banked = carried + bank >= req.qty
  return banked, banked and "In bank" or tostring(bank) .. " in bank"
end

---@param req Requirement
---@return boolean? met
function RequirementsData.metState(req)
  if req:indeterminate() then return nil end
  return req:check()
end

---@param req Requirement
---@return boolean
function RequirementsData.isVisible(req)
  if not req.shouldDisplay then return true end
  return req:shouldDisplay()
end

---A named composite's shown parts
---@param req Requirement
---@return Requirement[]?
function RequirementsData.dropdownParts(req)
  local composite = req --[[@as Composite]]
  if not (composite.parts and composite.label) then return nil end
  -- a negated part reads backwards
  if composite.logic == "NOR" or composite.logic == "NAND" then return nil end
  local parts = {}
  for _, part in ipairs(composite.parts) do
    if RequirementsData.isVisible(part) then parts[#parts + 1] = part end
  end
  return #parts > 0 and parts or nil
end

---@param reqs (Requirement|Requirement[])[]
---@param dim boolean? # if true, never resolve met-state (compact "recommended" rows)
---@param opts ReqRowOptions?
---@return ReqRow[]
function RequirementsData.rows(reqs, dim, opts)
  opts = opts or {}
  local rows = {}

  ---@param req Requirement
  ---@param into ReqRow[]
  ---@param flat boolean? a dropdown's parts get none of their own
  local function consider(req, into, flat)
    if not RequirementsData.isVisible(req) then return end
    local met = RequirementsData.metState(req)
    -- open while unmet, as on the step
    local open = met ~= true

    -- we don't want to skip the metState on dim cause it the check it does updates the numbers & UI
    if dim then met = nil end

    local icon = req.icon or skillIcon(req)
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
    local banked, label = RequirementsData.bankState(req)
    if label then rightAlign = rightAlign and rightAlign .. " · " .. label or label end
    local item = not icon and req:getDisplayItemId() or nil
    local itemQty = item and (req--[[@as ItemRequirement]]).qty or nil
    ---@type ReqRow
    local row = {
      text = textOf(req, opts.skillNames),
      rightAlign = rightAlign,
      met = met,
      icon = icon,
      item = item,
      itemQty = itemQty,
      banked = banked,
      note = req:getNote(),
    }
    into[#into + 1] = row

    local parts = not flat and RequirementsData.dropdownParts(req)
    if not parts then return end
    row.composite = req --[[@as Composite]]
    row.open, row.parts = open, {}
    for _, part in ipairs(parts) do
      consider(part, row.parts, true)
    end
  end

  for _, r in ipairs(reqs or {}) do
    consider(r --[[@as Requirement]], rows)
  end
  return rows
end

return RequirementsData
