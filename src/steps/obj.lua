local DetailedStep = require("src/steps/detailed")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")

-- ObjStep: highlight an object on the ground
---@class ObjStep: DetailedStep
---@field objIds integer[]
---@field private _maxDistance integer
---@field private _allowMultiple boolean
---@field private _mappedIds table<integer, boolean>
local ObjStep = setmetatable({}, DetailedStep)
ObjStep.__index = ObjStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param objIds integer | integer[]
---@param coord CoordGrid?
---@param ... Requirement[]
---@return T
function ObjStep:new(helper, text, objIds, coord, ...)
  local s = DetailedStep.new(self, helper, text or "", coord, ...)
  s._entityDestination = true
  objIds = type(objIds) == "table" and objIds or { objIds }

  s._objIds = objIds
  s._maxDistance = 35
  s._allowMultiple = false
  s._mappedIds = {}

  for _, i in ipairs(objIds) do
    s._mappedIds[i] = true
  end

  return s
end

---@param d integer
---@return ObjStep self
function ObjStep:setMaxDistance(d)
  self._maxDistance = d
  return self
end

---@param v boolean?
---@return ObjStep
function ObjStep:setForceArrow(v)
  self._forceArrow = v ~= false
  return self
end

---@param v boolean?
---@return ObjStep
function ObjStep:setAllowMultiple(v)
  self._allowMultiple = v ~= false
  return self
end

---@return ObjStackEntity[]
---@private
function ObjStep:_findObjs()
  local filter = {}
  if Player.IsAvailable() then
    filter.coordGrid = Player.GetEntity().coordGrid
    filter.range = self._maxDistance
  end

  filter.func = function(entity)
    if not entity.isValid then return false end
    if filter.coordGrid and entity.coordGrid.level ~= filter.coordGrid.level then return false end
    for i = 1, entity.stackSize do
      local entry = entity:GetEntry(i)
      if entry and self._mappedIds[entry.configID] then return true end
    end
    return false
  end
  return ObjStackList.Filter(filter) or {}
end

---@param o ObjStackEntity
---@return string
local function objKey(o) return formatStr("{}:{}:{}", o.coordGrid.level, o.coordGrid.x, o.coordGrid.z) end

---@param overlay Overlay
---@return nil
function ObjStep:_renderContent(overlay)
  local objs = overlay.showGroundItems ~= false and self:_findObjs() or {}
  self._groundItem = objs[1]
  local col = Settings.rgba("groundColour", overlay.boxAlpha * 100 / 255)
  local style = Settings.get("groundStyle")
  local tiles = {}

  for _, o in ipairs(objs) do
    local near = self:_inRenderDistance(o.coordGrid)
    if near and style == "box" and o.aabb then
      local p = CoordFine.new(o.coordGrid.level, o.aabb.minX - 2, o.aabb.minY - 2, o.aabb.minZ - 2)
      local w, h, d = o.aabb.width + 4, o.aabb.height + 4, o.aabb.length + 4
      self._boxInstances:update(objKey(o), formatStr("{}:{}:{}", w, h, d), Shapes.buildBox(w, h, d), p, col)
    end

    if near and (style == "tile" or (style == "box" and overlay.showTiles ~= false and Settings.get("tiles"))) then
      local corner = o.coordGrid:ToCoordFine(false)
      local height = World.GetGroundHeight(corner.level, corner.x, corner.z, HeightOffsetType.GROUND_DECOR)
      if height then
        corner.position = Vector3.new(corner.x, height, corner.z)
        tiles[#tiles + 1] = { c = corner, id = "obj:" .. objKey(o), w = Shapes.TILE_SIZE, l = Shapes.TILE_SIZE }
      end
    end
    if not self._forceArrow then
      local at = o.coordGrid:ToCoordFine(true)
      local height = self:arrowHeight(at, o.aabb and o.aabb.maxY)
      self:_offerGuidanceTarget(o.coordGrid, at, nil, height)
      if not self._hideArrow then overlay:markTarget(at, { arrowHeight = height }) end
      self._entityMarked = true
    end
    if not self._allowMultiple then break end
  end

  self:_renderDynamicTiles(overlay, tiles, true, style == "tile" and "outline" or "filled", "groundColour")
  DetailedStep._renderContent(self, overlay)
end

return ObjStep
