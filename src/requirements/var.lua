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
---@param wanted string | integer? The expected value
---@param type "VarPlayer" | "VarClient"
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

  if configName then
    local typed = var[type]
    if not typed then return r end

    local v = typed[configName]
    if not v then return r end

    r.value = v.value

    if v.isVarBit then
      r.baseVarConfigName = v.baseVar and v.baseVar.configName
      r.bitMask = v.varBitMask
      r.bitShift = shift(r.bitMask)
    end

    -- Nothing calls register() on these branch conditions, so self-subscribe here
    -- to keep self.value live. This is event-driven (fires only on var changes),
    -- unlike reading .value each check() which crashes when done per-frame.
    subCounter = subCounter + 1
    r._ref = "varreq:" .. configName .. ":" .. subCounter
    r:register(r._ref)
  end

  return r
end

function VarRequirement:register(ref)
  if not self.configName then return end

  Event.VarTransmit.Subscribe(ref, function(e)
    if e.var.configName == self.configName then
      -- Manual single-bit check on a varplayer: decode the bit from the raw value.
      if self._manualBit then
        self.value = (e.newValue & self.bitMask) >> self.bitShift
      else
        self.value = e.newValue
      end
      return
    end

    if not self.baseVarConfigName or e.var.configName ~= self.baseVarConfigName then return end
    -- we have the basevar, just need to translate it to the varbit

    local val = (e.newValue & self.bitMask) >> self.bitShift
    self.value = val
  end)
end

function VarRequirement:unregister(ref)
  if not self.configName then return end

  Event.VarTransmit.Unsubscribe(ref)
end

function VarRequirement:check() return compare(self.value, self.wanted, self.op) end

---@param varType VarType
---@param value string | integer
---@param op VarOP
---@param text string
---@return VarRequirement
function VarRequirement:fromVarType(varType, value, op, text)
  local cfg = varType and varType.configName or nil
  return VarRequirement:new(cfg, value, op, text)
end

function VarRequirement:player(configName, wanted, op, text)
  local r = VarRequirement:new(configName, wanted, op, "VarPlayer", text)
  return r
end

---A single-bit check on a varplayer, e.g. `{ bit = 14, eq = 1, var = "DRAGONQUESTVAR" }`.
---@param configName string
---@param bit integer bit index (0-based)
---@param wanted integer expected bit value (0 or 1)
---@param op VarOP?
function VarRequirement:playerBit(configName, bit, wanted, op, text)
  local r = VarRequirement:new(configName, wanted, op, "VarPlayer", text)
  r._manualBit = true
  r.bitMask = 1 << bit
  r.bitShift = bit
  -- decode the construction-time raw value down to the single bit
  if type(r.value) == "number" then r.value = (r.value & r.bitMask) >> r.bitShift end
  return r
end

function VarRequirement:client(configName, wanted, op, text) return VarRequirement:new(configName, wanted, op, "VarClient", text) end

return VarRequirement
