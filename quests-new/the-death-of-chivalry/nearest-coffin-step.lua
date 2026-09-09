local LocStep = require("src/steps/loc")

---@class NearestCoffinStep: LocStep
local NearestCoffinStep = setmetatable({}, LocStep)
NearestCoffinStep.__index = NearestCoffinStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param ids integer | integer[]
---@param at CoordGrid
---@param ... Requirement
---@return T
function NearestCoffinStep:new(helper, text, ids, at, ...) return LocStep.new(self, helper, text, ids, at, ...) end

function NearestCoffinStep:resolve()
  local coffins = LocStep.resolve(self)
  if coffins[1] == nil then return coffins end
  local me = Player.GetEntity().coordGrid
  local nearest, best
  for _, coffin in ipairs(coffins) do
    local c = coffin.coordGrid
    local d = math.max(math.abs(c.x - me.x), math.abs(c.z - me.z))
    if best == nil or d < best then
      nearest, best = coffin, d
    end
  end
  return { nearest }
end

return NearestCoffinStep
