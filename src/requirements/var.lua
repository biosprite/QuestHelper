-- Variable (varbit / varplayer) requirement.
local Requirement = require("src/requirements/requirement")

---@alias VarOP
---|">="
---| ">"
---| "<="
---| "<"
---| "=="
---| "~="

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
---@field private _ref string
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
  else
    return actual == expected
  end
end

---Calculate the shift of a bitmask
---@param mask integer
---@return integer
local function shift(mask) return mask ~= 0 and math.floor(math.log(mask & -mask, 2)) or 0 end

-- Gives every self-registered VarRequirement a unique VarTransmit subscription ref.
local subCounter = 0

---@generic T
---@param self T
---@param wanted string | integer | nil The expected value
---@param type "VarPlayer" | "VarClient" | nil
---@param op VarOP?
---@param configName string?
---@param text string?
---@return T
function VarRequirement:new(configName, wanted, op, type, text)
  local r = Requirement.new(self, text or "")

  type = type or "VarPlayer"
  r.type = type
  r.wanted = wanted or 0 -- the expected value to compare against
  r.value = 0 -- the live value (updated in check()/register)
  r.op = op or "=="
  r.configName = configName

  if not configName then
    log("[var-requirement]: no configName given, requirement won't work")
    return r
  end

  local typed = var[type]
  if not typed then
    log("[var-requirement]: no proper Type given, requirement won't work")
    return r
  end

  local v = typed[configName]
  if not v then
    log(formatStr("[var-requirement]: no var with config {} found, requirement won't work", configName))
    return r
  end

  if v.isVarBit then
    r.baseVarConfigName = v.baseVar and v.baseVar.configName
    r.bitMask = v.varBitMask
    r.bitShift = shift(r.bitMask)
  end

  r:set(v, v.value)

  -- Nothing calls register() on these branch conditions, so self-subscribe here
  -- to keep self.value live. This is event-driven (fires only on var changes),
  -- unlike reading .value each check() which crashes when done per-frame.
  subCounter = subCounter + 1
  r._ref = "varreq:" .. configName .. ":" .. subCounter
  r:register(r._ref)

  return r
end

function VarRequirement:latched(configName, wanted, op, type, text)
  local v = VarRequirement:new(configName, wanted, op, type, text)
  v.latch = true
  return v
end

---@param var VarType
---@param newValue any
---@private
function VarRequirement:set(var, newValue)
  local t = var.valueType

  if t == ValueType.OBJ then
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

function VarRequirement:register(ref)
  ---@param var VarType
  ---@param newValue any
  local function handleChange(var, newValue)
    if var.configName == self.configName then
      self:set(var, newValue)
      log(formatStr("New value for {}: {}", self.configName, self.value))
      return
    end

    if not self.baseVarConfigName or var.configName ~= self.baseVarConfigName then return end
    -- we have the basevar, just need to translate it to the varbit

    if type(newValue) ~= "number" then
      log("[VarRequirement]  varbit received but value was not a number: {} -> {}", var.configName, var.valueType)
      return
    end
    local val = (newValue & self.bitMask) >> self.bitShift
    self.value = val
    log(formatStr("New value for {}: {}", self.configName, self.value))
  end
  Event.VarTransmit.Subscribe(ref, function(e) handleChange(e.var, e.newValue) end)

  self.ref = ref
end

function VarRequirement:unregister(ref)
  if not self.configName then return end

  ref = ref or self._ref
  if not ref then return end

  Event.VarTransmit.Unsubscribe(ref)
end

function VarRequirement:check()
  if self.latch and self.result then return self.result end

  local res = compare(self.value, self.wanted, self.op)
  if self.latch and res then
    self.result = true
    self:unregister(self._ref)
  end

  return res
end

---@param varType VarType
---@param value string | integer
---@param op VarOP
---@param text string
---@return VarRequirement
function VarRequirement:fromVarType(varType, value, op, text)
  local cfg = varType and varType.configName or nil
  -- text was landing in the type slot, so the lookup always failed.
  return VarRequirement:new(cfg, value, op, "VarPlayer", text)
end

---@param configName string
---@param wanted integer|string
---@param op VarOP?
---@param text string?
---@return VarRequirement
function VarRequirement:player(configName, wanted, op, text)
  local r = VarRequirement:new(configName, wanted, op, "VarPlayer", text)
  return r
end

---TODO: not necessary I think cause we do this in :new already
---A single-bit check on a varplayer, e.g. `{ bit = 14, eq = 1, var = "DRAGONQUESTVAR" }`.
---@param configName string
---@param bit integer bit index (0-based)
---@param wanted integer expected bit value (0 or 1)
---@param op VarOP?
function VarRequirement:playerBit(configName, bit, wanted, op, text)
  local r = VarRequirement:new(configName, wanted, op, "VarPlayer", text)
  r.bitMask = 1 << bit
  r.bitShift = bit
  -- decode the construction-time raw value down to the single bit
  if type(r.value) == "number" then r.value = (r.value & r.bitMask) >> r.bitShift end
  return r
end

function VarRequirement:client(configName, wanted, op, text) return VarRequirement:new(configName, wanted, op, "VarClient", text) end

return VarRequirement
