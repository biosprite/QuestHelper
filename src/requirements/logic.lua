-- Logic combinators for Requirements.
local Requirement = require("src/requirements/requirement")

---@alias LogicType
---| "AND"
---| "OR"
---| "NOR"
---| "NAND"

---@class Composite: Requirement
---@field logic LogicType
---@field label string
---@field parts Requirement[]
---@field latch boolean If set, will remember the requirement result (one time pass)
---@field passed boolean
local Composite = {} -- metatable is set at the bottom
Composite.__index = Composite

---@generic T: Composite
---@param self T
---@param logic LogicType
---@param parts Requirement[]
---@param latch boolean?
---@return T
function Composite:new(logic, parts, latch)
  parts = parts or {}
  local label
  --TODO: fix up name & parts types
  if type(parts[1]) == "string" then label = table.remove(parts, 1) end

  local c = Requirement.new(self, label or "")

  c.logic = logic
  c.label = label
  c.parts = parts
  c.latch = latch or false
  c.passed = false

  return c
end

function Composite:setText(s)
  self.label = s
  return self
end

---@param parts Requirement[]
local function countPasses(parts)
  local passes, total = 0, 0
  for _, r in ipairs(parts) do
    total = total + 1
    if r:check() then passes = passes + 1 end
  end
  return passes, total
end

function Composite:_check()
  if self.latch and self.passed then return true end
  local passes, total = countPasses(self.parts)

  if total == 0 and #self.parts > 0 then return false end
  local result
  if self.logic == "AND" then
    result = passes == total
  elseif self.logic == "OR" then
    result = passes > 0
  elseif self.logic == "NOR" then
    result = passes == 0
  elseif self.logic == "NAND" then
    result = passes < total
  else
    result = false
  end
  if self.latch and result then self.passed = true end

  return result
end

---Do not short circuit, we want all reqs to reset their dirty state
function Composite:isDirty()
  local dirty = false
  for _, r in ipairs(self.parts) do
    if r:isDirty() then dirty = true end
  end
  return dirty
end

---Override the basic check; we shouldn't store cache in here as the branches do this.
function Composite:check() return self:_check() end

function Composite:register()
  Requirement.register(self)

  for _, r in ipairs(self.parts) do
    r:register()
  end
end

function Composite:unregister()
  Requirement.unregister(self)

  for _, r in ipairs(self.parts) do
    r:unregister()
  end
end

---True when a part cannot answer and none of the others have settled the result anyway.
function Composite:indeterminate()
  if self.latch and self.passed then return false end

  -- a true part settles an OR, a false part settles an AND, and the rest cannot then change it
  local settles = self.logic == "OR" or self.logic == "NOR"
  local unknown = false

  for _, r in ipairs(self.parts) do
    if r:indeterminate() then
      unknown = true
    elseif r:check() == settles then
      return false
    end
  end

  return unknown
end

function Composite:reset() self.passed = false end

-- a real setter, not a builder no-op
Composite.setDisplayItemId = Requirement.setDisplayItemId

---Own icon, else the first shown part's.
---@return integer?
function Composite:getDisplayItemId()
  if self.displayItemId then return self.displayItemId end
  if self.logic ~= "AND" and self.logic ~= "OR" then return nil end
  for _, part in ipairs(self.parts) do
    local objectID = part:shouldDisplay() and part:getDisplayItemId()
    if objectID then return objectID end
  end
end

function Composite:getDisplayText()
  if self.label then return self.label end
  local segs = {}
  for _, r in ipairs(self.parts) do
    ---@cast r Requirement | ItemRequirement | Composite
    local text = r:getDisplayText()
    local quantity
    if r.getQuantityText then
      ---@cast r ItemRequirement
      quantity = r:getQuantityText()
    end

    if quantity then text = formatStr("{} {}", text, quantity) end

    if r.parts and r.logic and not r.label then text = "(" .. text .. ")" end

    segs[#segs + 1] = text
  end
  local joiner = (self.logic == "OR" or self.logic == "NOR") and " or " or " and "
  return table.concat(segs, joiner)
end

local Logic = {}

local function collect(...)
  local n = select("#", ...)
  if n == 1 and type((...)) == "table" and not (...).check then return (...) end
  return { ... }
end

function Logic.AND(...) return Composite:new("AND", collect(...)) end
function Logic.OR(...) return Composite:new("OR", collect(...)) end
function Logic.NOR(...) return Composite:new("NOR", collect(...)) end
function Logic.NAND(...) return Composite:new("NAND", collect(...)) end

---@param r Requirement
function Logic.NOT(r) return Composite:new("NOR", { r }) end

function Logic.ONCEAND(...) return Composite:new("AND", collect(...), true) end
function Logic.ONCEOR(...) return Composite:new("OR", collect(...), true) end
function Logic.ONCENOR(...) return Composite:new("NOR", collect(...), true) end
function Logic.ONCENAND(...) return Composite:new("NAND", collect(...), true) end

---A composite shows its label, so that is what a name sets
---@param name string?
---@return Composite
function Composite:setName(name)
  if name then
    self.label, self.text = name, name
  end
  return self
end
Composite.named = Composite.setName

setmetatable(Composite, { __index = Requirement })

Logic.Composite = Composite
return Logic
