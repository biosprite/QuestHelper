---@class (exact) VarCache
---@field byId table<integer, var>
---@field metaCache any
---@field started boolean
---@field transmits integer
---@field dirty boolean
---@field lastChanged integer?
local VarCache = {
  byId = {},
  metaCache = {},
  started = false,
  transmits = 0,
  lastChanged = nil,
  dirty = false,
}

local SAVE_KEY = "varcache_map"

local function unsigned32(v)
  if type(v) ~= "number" then return v end
  if v < 0 then return v + 4294967296 end
  return v
end

local function shiftOf(mask)
  local s = 0
  while mask > 0 and mask % 2 == 0 do
    mask = math.floor(mask / 2)
    s = s + 1
  end
  return s
end

local function widthOf(mask)
  while mask > 0 and mask % 2 == 0 do
    mask = math.floor(mask / 2)
  end
  local w = 0
  while mask % 2 == 1 do
    w = w + 1
    mask = math.floor(mask / 2)
  end
  return w
end

function VarCache:derive(baseVal, mask)
  if baseVal == nil or mask == nil or mask == 0 then return nil end
  local u = unsigned32(baseVal)
  local shift, width = shiftOf(mask), widthOf(mask)

  return math.floor(math.floor(u / (2 ^ shift)) % (2 ^ width))
end

function VarCache:setField(baseVal, mask, value)
  if mask == nil or mask == 0 then return baseVal end
  local u = unsigned32(baseVal or 0)
  local shift, width = shiftOf(mask), widthOf(mask)
  local block = 2 ^ (shift + width)
  local below = u % (2 ^ shift)
  local above = math.floor(u / block) * block
  local field = (value % (2 ^ width)) * (2 ^ shift)
  return math.floor(above + field + below)
end

function VarCache:start()
  if self.started then return end
  self.started = true

  Event.VarTransmit.Subscribe("questhelper:varcache", function(e)
    self.transmits = self.transmits + 1
    local vid = e.var and e.var.id
    if not vid then return end

    local nv = e.newValue
    if self.byId[vid] ~= nv then
      self.lastChanged = vid
      self.dirty = true
      self.byId[vid] = nv
    end

    if type(nv) == "number" and e.var.isVarBit then
      local base = e.var.baseVar and e.var.baseVar.id
      local mask = e.var.varBitMask
      if base and mask then self.byId[base] = self:setField(self.byId[base], mask, nv) end
    end
  end)
end

function VarCache:save()
  if not self.dirty then return end
  self.dirty = false
  local parts = {}
  for id, v in pairs(self.byId) do
    if type(v) == "number" then parts[#parts + 1] = id .. ":" .. v end
  end
  PersistentDB:SetString(SAVE_KEY, table.concat(parts, ","))
end

function VarCache:restore()
  local s = PersistentDB:GetString(SAVE_KEY)
  if not s or s == "" then return end
  for id, v in s:gmatch("(-?%d+):(-?%d+)") do
    if self.byId[tonumber(id)] == nil then self.byId[tonumber(id)] = tonumber(v) end
  end
end

function VarCache:get(id) return self.byId[id] end

function VarCache:idOf(name)
  local p = var.VarPlayer[name]
  return p and p.id
end

function VarCache:metaByName(name)
  local cached = self.metaCache[name]
  if cached then return cached end

  local p = var.VarPlayer[name]
  if not p then return nil end

  local m = {
    id = p.id,
    isVarBit = p.isVarBit,
    base = p.baseVar and p.baseVar.id or nil,
    mask = p.varBitMask,
  }

  if m and m.id ~= nil then self.metaCache[name] = m end
  return m
end

function VarCache:meta(name)
  local p = var.VarPlayer[name]
  if not p then return nil end
  return {
    id = p.id,
    valueType = p.valueType,
    isVarBit = p.isVarBit,
    baseVar = p.baseVar and p.baseVar.id or nil,
    varBitMask = p.varBitMask,
  }
end

---@param name any
---@return unknown
function VarCache:valueByName(name)
  if not VARS_DISABLED then
    local v = var.VarPlayer[name]
    if v then return v.value end
  end

  local m = self:metaByName(name)
  if not m then return nil end

  local direct = self.byId[m.id]
  if direct then return direct end
  if m.isVarBit and m.base then
    local baseVal = self.byId[m.base]
    if baseVal then return self.derive(baseVal, m.mask) end
  end

  return nil
end

function VarCache:clientValue(name)
  if not VARCLIENT_VALUE_ENABLED then return nil end
  local p = var.VarClient[name]
  return p and p.value
end

function VarCache:bit(id, bit)
  local v = self.byId[id]
  return (math.floor(unsigned32(v) / (2 ^ bit)) % 2) == 1 and 1 or 0
end

function VarCache:size()
  local n = 0
  for _ in pairs(self.byId) do
    n = n + 1
  end

  return n
end

return VarCache
