-- One item container (backpack / equipment / toolbelt / bank).
local IfaceWalk = require("src/render/ifacewalk")

---@class Container
---@field saveKey string
---@field mapKey string
---@field interfaceId integer?
---@field map table
---@field ready boolean
---@field everRead boolean
---@field maxComps integer
---@field additive boolean
---@field persist boolean
---@field private _savedSig string?
local Container = {}
Container.__index = Container

local function safe(fn)
  local ok, v = pcall(fn)
  if ok then return v end
end

---@generic T
---@param self T
---@param name string
---@param saveKey string?
---@return T
function Container:new(name, saveKey)
  local c = setmetatable({}, self)

  c.name = name
  c.saveKey = saveKey or ("container_" .. name .. "_iface")
  c.mapKey = "container_" .. name .. "_map"
  c.interfaceId = nil
  c.map = {}
  c.ready = false
  c.everReady = false
  c.maxComps = 600

  c.additive = false

  c.persist = false
  c._savedSig = nil

  return c
end

function Container:setInterfaceId(id)
  self.interfaceId = id
  self.ready = false
  self.everReady = false
  self.map = {}
end

function Container:refresh()
  if self.interfaceId == nil then return false end
  local m, slots = {}, 0
  local loaded = IfaceWalk.walk(self.interfaceId, function(comp)
    local oid = safe(function() return comp.associatedObjectID end)
    if type(oid) == "number" and oid >= 0 then
      local q = safe(function() return comp.associatedObjectQuantity end) or 1
      if q < 1 then q = 1 end
      m[oid] = (m[oid] or 0) + q
      slots = slots + 1
    end
  end, { maxComps = self.maxComps, maxStatic = 200 })
  if loaded then
    if self.additive then
      for oid, q in pairs(m) do
        if (self.map[oid] or 0) < q then self.map[oid] = q end
      end
    else
      self.map = m
    end
    self.slots = slots
    self.ready = true
    self.everReady = true

    if self.additive or self.persist then
      local sig = self:signature()
      if sig ~= self._savedSig then
        self:saveMap()
        self._savedSig = sig
      end
    end
  end
  return loaded
end

function Container:saveMap()
  local parts = {}
  for oid, q in pairs(self.map) do
    parts[#parts + 1] = oid .. ":" .. q
  end
  pcall(function() PersistentDB:SetString(self.mapKey, table.concat(parts, ",")) end)
end

function Container:restoreMap()
  local s = safe(function() return PersistentDB:GetString(self.mapKey) end)
  if type(s) ~= "string" or s == "" then return false end
  local m = {}
  for oid, q in s:gmatch("(-?%d+):(%d+)") do
    m[tonumber(oid)] = tonumber(q)
  end
  if next(m) ~= nil then
    self.map = m
    self.ready = true
    self.everReady = true
    self._savedSig = self:signature()
    return true
  end
  return false
end

function Container:count(objId)
  if not self.ready then return nil end
  return self.map[objId] or 0
end

function Container:occupiedSlots()
  if not self.ready then return nil end
  return self.slots
end

function Container:size()
  local n = 0
  for _ in pairs(self.map) do
    n = n + 1
  end
  return n
end

function Container:signature()
  local s = self.ready and 1 or 0
  for oid, q in pairs(self.map) do
    s = s + oid * 1000003 + q
  end
  return s
end

function Container:save()
  if self.interfaceId ~= nil then PersistentDB:SetInt(self.saveKey, self.interfaceId) end
end

function Container:restore()
  local id = safe(function() return PersistentDB:GetInt(self.saveKey) end)
  if type(id) == "number" and id > 0 then
    self:setInterfaceId(id)
    return id
  end
  return nil
end

return Container
