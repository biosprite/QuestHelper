-- LocStep: highlight a scenery object to interact with.
local DetailedStep = require("src/steps/detailed")

---@class LocStep: DetailedStep
---@field locIdMap integer[]
---@field private _allowMultipleHighlights boolean
---@field private _maxDistance integer
---@field private _aabb AABB?
local LocStep = setmetatable({}, DetailedStep)
LocStep.__index = LocStep

---@generic T
---@param self T
---@param helper Helper
---@param locIds integer | integer[]
---@param coord CoordGrid?
---@param text string?
---@return T
function LocStep:new(helper, text, locIds, coord, ...)
  local s = DetailedStep.new(self, helper, text or "", coord, ...)
  locIds = type(locIds) == "table" and locIds or { locIds }
  s._allowMultipleHighlights = true
  s._maxDistance = 100
  s.locIdMap = {}

  for _, loc in ipairs(locIds) do
    s.locIdMap[loc] = true
  end

  return s
end

---Whether multiple locs can be highlighted. Defaults to true.
---@param v boolean?
function LocStep:allowMultipleHighlights(v) self._allowMultipleHighlights = not (v == false) end

---@param d integer
function LocStep:setMaxDistance(d) self._maxDistance = d end

---@private
function LocStep:resolve()
  if not Player.IsAvailable() then return {} end

  --TODO: atm only can take 1 loc
  return LocList.Filter({
    range = self._maxDistance,
    coordGrid = Player.GetEntity().coordGrid,
    func = function(locEntity)
      if locEntity.isHidden then return false end
      if self.locIdMap[locEntity.configID] then return true end
      return false
    end,
  })
end

---@return CoordGrid?
function LocStep:minimapTarget()
  local locs = self:resolve()
  if locs[1] then return locs[1].coordGrid end
  return self:resolvedCoord()
end

---@param overlay Overlay
function LocStep:render(overlay)
  local locs = self:resolve()

  for _, l in ipairs(locs) do
    local p = CoordFine.new(l.coordGrid.level, l.position.x - 1, l.position.y - 1, l.position.z - 1)
    p.position = p.position - Vector3.new(l.aabb.width / 2, 0, l.aabb.length / 2)
    overlay:markBox(p, l.aabb.width + 2, l.aabb.height + 2, l.aabb.length + 2)
  end

  if #locs == 0 then
    local coord = self:resolvedCoord()
    if coord then overlay:markTarget(coord) end
  end
  self:renderExtras(overlay)
end

return LocStep
