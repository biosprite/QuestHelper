local Requirement = require("src/requirements/requirement")

local subCounter = 0

---@class NamedVar: Requirement
---@field varName string
---@field atLeast integer
---@field value any the var's last transmitted value, 0 until one arrives
---@field private _ref string the subscription this one owns
---@field _onChange fun(was: any, now: any)?
local NamedVar = setmetatable({}, { __index = Requirement })
NamedVar.__index = NamedVar

---@param varName string
---@param atLeast integer
---@return NamedVar
function NamedVar:new(varName, atLeast)
  local v = Requirement.new(self, varName)
  v.varName = varName
  v.atLeast = atLeast or 1
  v.value = 0

  pcall(function()
    local cur = var.VarPlayer[varName]
    if cur ~= nil and type(cur.value) == "number" then v.value = cur.value end
  end)

  subCounter = subCounter + 1
  v._ref = "bhvar:" .. varName .. ":" .. subCounter
  Event.VarTransmit.Subscribe(v._ref, function(e)
    local name = ""
    pcall(function() name = e.var.configName end)
    if name ~= varName then return end
    local was = v.value
    pcall(function() v.value = e.newValue end)
    if v._onChange ~= nil and v.value ~= was then pcall(v._onChange, was, v.value) end
  end)

  return v
end

---Called with the old and new value each time it moves.
---@param fn fun(was: any, now: any)
---@return NamedVar
function NamedVar:onChange(fn)
  self._onChange = fn
  return self
end

function NamedVar:_check() return type(self.value) == "number" and self.value >= self.atLeast end

function NamedVar:indeterminate() return false end

function NamedVar:unregister()
  if self._ref == nil then return end
  pcall(function() Event.VarTransmit.Unsubscribe(self._ref) end)
  self._ref = nil
end

return NamedVar
