local Req = require("src/requirements/requirement")

---@class DWSLoreRequirement: Requirement
---@field vars VarPlayer[]
---@field ids integer[] The note items, so the panels can highlight them in the backpack
---@field qty integer how many pages are wanted, read by the overview's quantity column
---@field highlightInv boolean
local DWSLoreRequirement = setmetatable({}, Req)
DWSLoreRequirement.__index = DWSLoreRequirement

local NEEDED = 4
local PAGES = 19

---The note item and the varbit it sets share a name, SCAB_LORE_1 through 19.
function DWSLoreRequirement:new()
  local r = Req.new(self, "Scabarite notes")
  r.vars = {}
  r.ids = {}

  for i = 1, PAGES do
    local lore = "SCAB_LORE_" .. tostring(i)
    r.vars[#r.vars + 1] = var.VarPlayer[lore]
    r.ids[#r.ids + 1] = id.Obj[lore]
  end

  r.qty = NEEDED
  r.highlightInv = true
  r:setNote("Click a note to copy its page into your research book.")

  return r
end

---@return integer
function DWSLoreRequirement:copied()
  local count = 0
  for _, v in ipairs(self.vars) do
    if v and v.value == 1 then count = count + 1 end
  end
  return count
end

function DWSLoreRequirement:getQuantityText() return formatStr("[{}/{}]", tostring(self:copied()), tostring(NEEDED)) end

function DWSLoreRequirement:indeterminate() return false end

function DWSLoreRequirement:_check() return self:copied() >= NEEDED end

return DWSLoreRequirement
