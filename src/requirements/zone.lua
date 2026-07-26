-- Zone presence requirement.
local Requirement = require("src/requirements/requirement")

---@class ZoneRequirement: Requirement
---@field zones Zone[]
---@field zone Zone
---@field checkNotIn boolean
local ZoneRequirement = setmetatable({}, Requirement)
ZoneRequirement.__index = ZoneRequirement

---@generic T
---@param self T
---@param zones Zone | Zone[]
---@param checkNotIn boolean? Whether to inverse the check
---@param text string?
---@return T
function ZoneRequirement:new(zones, checkNotIn, text)
  checkNotIn = checkNotIn or false

  if not zones[1] then zones = { zones } end

  local z = Requirement.new(self, text or "")
  z.zones = zones
  z.zone = zones[1]
  z.checkNotIn = checkNotIn

  return z
end

function ZoneRequirement:playerCoord()
  if not Player.IsAvailable() then return nil end
  local entity = Player.GetEntity()
  return entity and entity.coordGrid or nil
end

function ZoneRequirement:check()
  local coord = self:playerCoord()

  if not coord then return false end
  local inside = false
  for _, z in ipairs(self.zones) do
    if z:contains(coord) then
      inside = true
      break
    end
  end

  if self.checkNotIn then return not inside end
  return inside
end

return ZoneRequirement
