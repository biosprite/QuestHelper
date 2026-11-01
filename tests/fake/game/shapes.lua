local core = require("tests/fake/game/core")
local vectors = require("tests/fake/game/vectors")

local ALIGN = { NONE = 0, OBJECT = 1, MODEL = 2 }

local function instanceFields()
  return {
    translation = vectors.vector3(0, 0, 0),
    rotation = vectors.vector3(0, 0, 0),
    scale = vectors.vector3(1, 1, 1),
    visible = true,
    ignoreDepth = false,
    colour = 0xFFFFFFFF,
    lineWidth = 2.0,
    asBillboard = false,
  }
end

local function entityFields()
  return {
    drawDistances = { 10240, 12288 },
    visible = true,
    ignoreDepth = false,
    colour = 0xFFFFFFFF,
    lineWidth = 2.0,
    alignType = ALIGN.NONE,
    heightOffset = 0.0,
    rotation = 0.0,
    rotationSpeed = 0.0,
    asBillboard = false,
  }
end

local function newShapeData() return core.object("ShapeData", { positions = {}, rgba = {}, tris = {}, lines = {} }) end

local function sortedKeys(t)
  local keys = {}
  for k in pairs(t) do
    keys[#keys + 1] = k
  end
  table.sort(keys)
  return keys
end

---@class FakeShapes
---@field _instances table<string, table>
---@field _entities table<string, table>
---@field _data table<string, table>
---@field created integer # instances and entities created so far
local Shapes = {}
Shapes.__index = Shapes

---Registered ShapeData is not included
---@return string[]
function Shapes:leftovers()
  local left = {}
  for _, name in ipairs(sortedKeys(self._instances)) do
    left[#left + 1] = "ShapeInstance " .. name
  end
  for _, name in ipairs(sortedKeys(self._entities)) do
    left[#left + 1] = "ShapeEntity " .. name
  end
  return left
end

---Names of registered ShapeData.
---@return string[]
function Shapes:registered() return sortedKeys(self._data) end

---@return integer instances, integer entities, integer registeredData
function Shapes:alive() return #sortedKeys(self._instances), #sortedKeys(self._entities), #sortedKeys(self._data) end

function Shapes:_destroy(byName, shapeOrName)
  local name = type(shapeOrName) == "table" and shapeOrName.name or shapeOrName
  local shape = byName[name]
  if not shape then return false end
  byName[name] = nil
  shape.isValid = false
  return true
end

function Shapes:_newShape(kind, byName, name, fields)
  local shapes = self
  fields.name, fields.isValid, fields.hasData = name, true, false

  function fields:SetShapeData(data)
    local valid = self.isValid and core.kinds[data] == "ShapeData" and #data.positions > 0
    if valid then
      self.hasData, self._dataName = true, nil
    end
    return valid
  end

  function fields:SetShapeDataName(dataName)
    local valid = self.isValid and shapes._data[dataName] ~= nil
    if valid then
      self.hasData, self._dataName = true, dataName
    end
    return valid
  end

  function fields:Destroy() return shapes:_destroy(byName, self) end

  if kind == "ShapeEntity" then
    function fields:SetDrawDistance(near, far) self.drawDistances = { far and near or near, far or near } end
  end

  local optional = { coordGrid = true, coordFine = true, _dataName = true }
  local shape = core.object(kind, fields, optional)
  getmetatable(shape).__newindex = function(t, k, v)
    if not optional[k] then error(("the fake %s has no property %q to set"):format(kind, tostring(k)), 2) end
    rawset(t, k, v)
  end
  return shape
end

function Shapes:_create(kind, byName, name, fields)
  if byName[name] then return nil end
  self.created = self.created + 1
  byName[name] = self:_newShape(kind, byName, name, fields)
  return byName[name]
end

function Shapes:_unregister(name)
  if not self._data[name] then return false end
  self._data[name] = nil
  for _, byName in ipairs({ self._instances, self._entities }) do
    for shapeName, shape in pairs(byName) do
      if shape._dataName == name then self:_destroy(byName, shapeName) end
    end
  end
  return true
end

local function shapeList(game, shapes)
  local instances, entities = shapes._instances, shapes._entities
  local function values(t)
    local out = {}
    for _, name in ipairs(sortedKeys(t)) do
      out[#out + 1] = t[name]
    end
    return out
  end

  return core.object("ShapeList", {
    Draw = core.forbidden(
      game,
      "ShapeList.Draw",
      "not performant; use a ShapeInstance (moving targets) or ShapeEntity (stationary targets)"
    ),
    DrawLine = core.forbidden(
      game,
      "ShapeList.DrawLine",
      "not performant; use a ShapeInstance (moving targets) or ShapeEntity (stationary targets)"
    ),
    CreateInstance = function(name) return shapes:_create("ShapeInstance", instances, name, instanceFields()) end,
    GetInstance = function(name) return instances[name] end,
    GetAllInstances = function() return values(instances) end,
    DestroyInstance = function(instanceOrName) return shapes:_destroy(instances, instanceOrName) end,
    CreateEntity = function(name) return shapes:_create("ShapeEntity", entities, name, entityFields()) end,
    GetEntity = function(name) return entities[name] end,
    GetAllEntities = function() return values(entities) end,
    DestroyEntity = function(entityOrName) return shapes:_destroy(entities, entityOrName) end,
  })
end

local function shapeData(shapes)
  return core.object("ShapeData table", {
    new = newShapeData,
    GetAllRegistered = function() return sortedKeys(shapes._data) end,
    IsRegistered = function(name) return shapes._data[name] ~= nil end,
    Register = function(name, data)
      if shapes._data[name] or core.kinds[data] ~= "ShapeData" then return false end
      shapes._data[name] = core.copy(data)
      return true
    end,
    Unregister = function(name) return shapes:_unregister(name) end,
  })
end

return {
  install = function(game)
    local shapes = setmetatable({ _instances = {}, _entities = {}, _data = {}, created = 0 }, Shapes)
    game.expose("ShapeList", shapeList(game, shapes))
    game.expose("ShapeData", shapeData(shapes))
    game.expose("ShapeEntityAlignType", core.enum("ShapeEntityAlignType", ALIGN))
    game.shapes = shapes
  end,
}
