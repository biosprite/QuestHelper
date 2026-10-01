local Requirement = require("src/requirements/requirement")

---@class VarCountRequirement: Requirement
---@field var VarType?
---@field needed integer
---@field qty integer
---@field private _lastCount integer?
local VarCountRequirement = setmetatable({}, Requirement)
VarCountRequirement.__index = VarCountRequirement

---@generic T
---@param self T
---@param text string
---@param configName string
---@param needed integer
---@return T
function VarCountRequirement:new(text, configName, needed)
  local r = Requirement.new(self, text)
  r.var = var.VarPlayer[configName]
  r.needed = needed
  r.qty = needed

  if not r.var then log(formatStr("[var-count-requirement]: no var with config {} found", configName)) end

  return r
end

---@return integer
function VarCountRequirement:count() return self.var and self.var.value or 0 end

---@return string
function VarCountRequirement:getQuantityText()
  return formatStr("[{}/{}]", math.min(self:count(), self.needed), self.needed)
end

function VarCountRequirement:indeterminate() return self.var == nil end

function VarCountRequirement:_check() return self:count() >= self.needed end

---@return boolean
function VarCountRequirement:isDirty()
  local dirty = Requirement.isDirty(self)
  local count = self:count()
  if count ~= self._lastCount then
    self._lastCount = count
    dirty = true
  end
  return dirty
end

return VarCountRequirement
