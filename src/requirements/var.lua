-- Variable (varbit / varplayer) requirement.
local Requirement = require("src/requirements/requirement")

---@class VarRequirementEntry
---@field req VarRequirement
---@field count integer
---@field subscription string?

---@type table<string, VarRequirementEntry>
local instanceCache = {}
local subscriptions = 0

---@param type string
---@param configName string
---@param wanted integer|string
---@param op VarOP
---@param latch boolean?
---@param bitMask integer?
local function cacheKey(type, configName, wanted, op, latch, bitMask)
  return formatStr("{}|{}|{}|{}|{}|{}", type, configName, wanted, op, latch or false, bitMask)
end

---@alias VarOP
---|">="
---| ">"
---| "<="
---| "<"
---| "=="
---| "~="
---| "&"

---@class VarRequirement: Requirement
---@field wanted integer | string?
---@field op VarOP?
---@field configName string?
---@field baseVarConfigName string?  It's possible that the given var is a varbit, hence we must store the basevar too
---@field bitMask integer?  In case a varbit was given
---@field bitShift integer? In case a varbit was given
---@field value integer | string?
---@field bit integer?
---@field type string?
---@field latch boolean?
---@field result boolean?
---@field private _key string
local VarRequirement = setmetatable({}, Requirement)
VarRequirement.__index = VarRequirement

---@param actual string | integer
---@param expected string | integer
---@param op VarOP
---@return boolean
local function compare(actual, expected, op)
  if not actual then return false end
  if op == ">=" then
    return actual >= expected
  elseif op == ">" then
    return actual > expected
  elseif op == "<=" then
    return actual <= expected
  elseif op == "<" then
    return actual < expected
  elseif op == "~=" then
    return actual ~= expected
  elseif op == "&" then
    return type(actual) == "number" and (actual & expected) ~= 0
  else
    return actual == expected
  end
end

---Calculate the shift of a bitmask
---@param mask integer
---@return integer
local function shift(mask) return mask ~= 0 and math.floor(math.log(mask & -mask, 2)) or 0 end

---@generic T
---@param self T
---@param wanted string | integer | nil The expected value
---@param type "VarPlayer" | "VarClient" | nil
---@param op VarOP?
---@param configName string?
---@param text string?
---@param latch boolean?
---@return T
function VarRequirement:new(configName, wanted, op, type, text, latch)
  local r = Requirement.new(self, text or "")
  wanted = wanted or 0
  op = op or "=="
  type = type or "VarPlayer"
  latch = latch or false

  if not configName then
    -- hard error: this should never happen in live
    error("[var-requirement]: no configName given")
  end

  local key = cacheKey(type, configName, wanted, op, latch)
  local existing = instanceCache[key]
  if existing then return existing.req end

  type = type or "VarPlayer"
  r.type = type
  r.wanted = wanted
  r.value = 0
  r.op = op
  r.configName = configName
  r.latch = latch
  r._key = key

  instanceCache[key] = {
    count = 0,
    req = r,
  }

  local typed = var[type]
  if not typed then
    -- also hard error
    error("[var-requirement]: no proper Type given, requirement won't work")
  end

  if not r:_resolveVar() then
    -- let's not hard error here as vars might change with updates
    log(formatStr("[var-requirement]: no var with config {} found yet, will resolve on register", configName))
  end

  local v = typed[configName]
  if v then r:set(v, v.value) end

  return r
end

---Read the base var and mask off the var table.
---@return boolean resolved
function VarRequirement:_resolveVar()
  if self._varResolved then return true end
  local typed = var[self.type]
  local v = typed and typed[self.configName]
  if not v then return false end

  self._varResolved = true
  if v.isVarBit then
    self.baseVarConfigName = v.baseVar and v.baseVar.configName
    self.bitMask = v.varBitMask
    self.bitShift = shift(self.bitMask)
  end
  return true
end

function VarRequirement:latched(configName, wanted, op, type, text) return VarRequirement:new(configName, wanted, op, type, text, true) end

---@param var VarType
---@param newValue any
---@private
function VarRequirement:set(var, newValue)
  local t = var.valueType

  -- even though the var is said to be, e.g. Obj, it can still be a number sometimtes
  -- e.g. FOLLOWER_OBJ which is -1 when empty
  if type(newValue) == "number" or type(newValue) == "string" then
    self.value = newValue
  elseif type(newValue) == "boolean" then
    self.value = newValue and 1 or 0
  elseif t == ValueType.OBJ then
    self.value = (newValue --[[@as ObjType]]).id
  elseif t == ValueType.INV then
    self.value = (newValue --[[@as InvType]]).id
  elseif t == ValueType.LOC then
    self.value = (newValue --[[@as LocType]]).id
  elseif t == ValueType.NPC then
    self.value = (newValue --[[@as NPCType]]).id
  elseif t == ValueType.QUEST then
    self.value = (newValue --[[@as QuestTypeConfig]]).id
  else
    self.value = newValue
  end
end

---@param var VarType
---@param newValue any
function VarRequirement:_handleChange(var, newValue)
  if var.configName == self.configName then
    self:set(var, newValue)
    return
  end

  if not self:_resolveVar() then return end
  if not self.baseVarConfigName or var.configName ~= self.baseVarConfigName then return end
  -- we have the basevar, just need to translate it to the varbit

  if type(newValue) ~= "number" then
    log("[VarRequirement]  varbit received but value was not a number: {} -> {}", var.configName, var.valueType)
    return
  end
  local val = (newValue & self.bitMask) >> self.bitShift
  self.value = val
end

function VarRequirement:register()
  Requirement.register(self)
  local instance = instanceCache[self._key]
  if not instance then
    instance = { count = 0, req = self }
    instanceCache[self._key] = instance
  end

  instance.count = instance.count + 1
  if instance.count == 1 then
    subscriptions = subscriptions + 1
    instance.subscription = formatStr("{}#{}", self._key, subscriptions)
    Event.VarTransmit.Subscribe(instance.subscription, function(e) self:_handleChange(e.var, e.newValue) end)
  end

  -- update the value cause it might be stale after being unregistered
  local v = var[self.type] and var[self.type][self.configName]
  if v then self:set(v, v.value) end
end

function VarRequirement:unregister()
  Requirement.unregister(self)
  local instance = instanceCache[self._key]
  if not instance then
    log("[VarRequirement] instance returned nil on own unregister")
  else
    -- nothing registered, so nothing to drop
    if instance.count == 0 then return end
    instance.count = instance.count - 1
    -- if we still have a count, don't unregister
    if instance.count > 0 then return end
    Event.VarTransmit.Unsubscribe(instance.subscription)
    instance.subscription = nil
  end
end

function VarRequirement:_check()
  if self.latch and self.result then return self.result end

  local res = compare(self.value, self.wanted, self.op)
  if self.latch and res then
    self.result = true
    self:unregister()
  end

  return res
end

function VarRequirement:indeterminate()
  local t = var[self.type]
  local v = t and t[self.configName]
  return v == nil
end

return VarRequirement
