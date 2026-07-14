-- Logic combinators for Requirements.
local Class = require("lib/class")
local Requirement = require("lib/requirements/requirement")

---@class (exact) Composite: Requirement
---@field super Requirement
---@field new fun(...): Composite
---@field logic any -- TODO: types
---@field label any
---@field parts any
---@field latch boolean
---@field passed boolean
local Composite = Class(Requirement)

function Composite:init(logic, parts, latch)
  parts = parts or {}

  local label
  if type(parts[1]) == "string" then label = table.remove(parts, 1) end
  Composite.super.init(self, label or "")
  self.logic = logic
  self.label = label
  self.parts = parts
  self.latch = latch or false
  self.passed = false
end

local function countPasses(parts)
  local passes, total = 0, 0
  for _, r in ipairs(parts) do
    if type(r) == "table" and type(r.check) == "function" then
      total = total + 1
      if r:check() then passes = passes + 1 end
    end
  end
  return passes, total
end

function Composite:check()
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

function Composite:reset() self.passed = false end

function Composite:getDisplayText()
  if self.label then return self.label end
  local segs = {}
  for _, r in ipairs(self.parts) do
    if type(r) == "table" and type(r.getDisplayText) == "function" then
      segs[#segs + 1] = r:getDisplayText()
    end
  end
  local joiner = (self.logic == "OR" or self.logic == "NOR") and " or " or " and "
  return table.concat(segs, joiner)
end

local Logic = {}

local function collect(...)
  local n = select("#", ...)
  if n == 1 and type((...)) == "table" and (...).check == nil then return (...) end
  return { ... }
end

function Logic.and_(...) return Composite.new("AND", collect(...)) end
function Logic.or_(...) return Composite.new("OR", collect(...)) end
function Logic.nor_(...) return Composite.new("NOR", collect(...)) end
function Logic.nand_(...) return Composite.new("NAND", collect(...)) end
function Logic.not_(r) return Composite.new("NOR", { r }) end

function Logic.once_and_(...) return Composite.new("AND", collect(...), true) end
function Logic.once_or_(...) return Composite.new("OR", collect(...), true) end
function Logic.once_nor_(...) return Composite.new("NOR", collect(...), true) end
function Logic.once_nand_(...) return Composite.new("NAND", collect(...), true) end

local function isBuilder(k)
  return type(k) == "string"
    and (
      k:match("^set")
      or k:match("^add")
      or k:match("^with")
      or k:match("^is%u")
      or k:match("^has")
      or k:match("^hide")
      or k:match("^show")
      or k:match("^append")
      or k == "named"
      or k == "quantity"
      or k == "equipped"
      or k == "alsoCheckBank"
      or k == "doNotAggregate"
      or k == "isNotConsumed"
    )
end
setmetatable(Composite, {
  __index = function(_, k)
    local v = Requirement[k]
    if v ~= nil then return v end
    if isBuilder(k) then
      return function(self) return self end
    end
    return nil
  end,
})

Logic.Composite = Composite
return Logic
