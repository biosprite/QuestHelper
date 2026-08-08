-- LocStep: highlight a scenery object to interact with.
local DetailedStep = require("src/steps/detailed")

---@class LocStep: DetailedStep
---@field locIds integer[]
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
  s.locIds = type(locIds) == "table" and locIds or { locIds }
  s._allowMultipleHighlights = true
  s._maxDistance = 100

  local cfg = config.Loc.FromID(s.locIds[1])
  if not cfg then
    log("[LocStep] could not find loc config for id " .. s.locIds[1])
    return s
  end

  if cfg.hasCustomBounding then s._aabb = cfg.customBounding end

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
    configID = self.locIds[1],
  })
end

---@param overlay Overlay
function LocStep:render(overlay)
  local locs = self:resolve()

  if self._aabb then
    for _, e in ipairs(locs) do
      overlay:markBox(CoordFine.new(e.coordGrid.level, e.position), self._aabb.width, self._aabb.height, self._aabb.length)
    end
  else
    for _, e in ipairs(locs) do
      local p = CoordFine.new(e.coordGrid, false)
      p.position = p.position + Vector3.new(0, e.position.y, 0)
      overlay:markBox(p, e.width, 1, e.length)
    end
  end
end

return LocStep
