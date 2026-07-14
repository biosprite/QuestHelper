-- Variable (varbit / varplayer) requirement.
local Class = require("lib/class")
local Requirement = require("lib/requirements/requirement")
local VarCache = require("lib/game/varcache")

---@class (exact) VarRequirement: Requirement
---@field super Requirement
---@field new fun(...): VarRequirement
---@field getter fun(...): any
---@field value integer | string
---@field op string
---@field varName string?
---@field bit integer?
local VarRequirement = Class(Requirement)

local function compare(actual, expected, op)
  if actual == nil then return false end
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

function VarRequirement:init(getter, value, op, text)
  VarRequirement.super.init(self, text or "")
  self.getter = getter
  self.value = value or 0
  self.op = op or "=="
end

function VarRequirement:check()
  local ok, v = pcall(self.getter)
  if not ok then return false end
  return compare(v, self.value, self.op)
end

function VarRequirement.fromVarType(varType, value, op, text)
  return VarRequirement.new(function() return varType.value end, value, op, text)
end

local function readPlayer(name) return VarCache.valueByName(name) end

function VarRequirement.player(name, value, op, text)
  local r = VarRequirement.new(function() return readPlayer(name) end, value, op, text)
  r.varName = name
  return r
end

function VarRequirement.playerBit(name, bit, isSet, text)
  local r = VarRequirement.new(function()
    local v = readPlayer(name)
    if v == nil then return nil end
    local on = (math.floor(v / (2 ^ bit)) % 2) == 1
    return on and 1 or 0
  end, (isSet ~= false) and 1 or 0, "==", text)

  r.varName = name
  r.bit = bit
  return r
end

function VarRequirement.client(name, value, op, text)
  return VarRequirement.new(function() return VarCache.clientValue(name) end, value, op, text)
end

return VarRequirement
