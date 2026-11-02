local core = require("tests.fake.game.core")

local INV_FIELDS = { id = true, config = true, isValid = true, slotCount = true, usedSlotCount = true, freeSlotCount = true }

local methods = {}
local mt = {
  __index = function(inv, k)
    if methods[k] then return methods[k] end
    if k == "isValid" then return not rawget(inv, "_closed") end
    if k == "usedSlotCount" then return inv:_used() end
    if k == "freeSlotCount" then return inv.slotCount - inv:_used() end
    if INV_FIELDS[k] then return rawget(inv, k) end
    error(("the fake Inv has no field %q; add it in tests/fake/game/inventory.lua if the game has it"):format(tostring(k)), 2)
  end,
}

local function objId(objOrId) return type(objOrId) == "table" and objOrId.id or objOrId end

function methods:GetSlot(index)
  local content = self._slots[index]
  if not content then return nil end
  return core.object("InvSlot", { obj = self._config.Obj[content.id], count = content.count })
end

function methods:GetSlots()
  local out = {}
  for i = 1, self.slotCount do
    out[i] = self:GetSlot(i) or core.object("InvSlot", { count = 0 }, { obj = true })
  end
  return out
end

function methods:GetTotal(objOrId)
  local id, total = objId(objOrId), 0
  for _, content in pairs(self._slots) do
    if content.id == id then total = total + content.count end
  end
  return total
end

function methods:GetCategoryTotal(category)
  local total = 0
  for _, content in pairs(self._slots) do
    local obj = self._config.Obj[content.id]
    if obj and obj.category == category then total = total + content.count end
  end
  return total
end

function methods:_firstEmpty()
  for i = 1, self.slotCount do
    if not self._slots[i] then return i end
  end
end

function methods:_used()
  local used = 0
  for _ in pairs(self._slots) do
    used = used + 1
  end
  return used
end

---@class FakeInventories
---@field private _config table
---@field private _open table<integer, table>
local Inventories = {}
Inventories.__index = Inventories

function Inventories:_invType(name)
  local invType = self._config.Inv[name]
  if not invType then error(("no Inv %q in the vocab"):format(tostring(name)), 3) end
  return invType
end

function Inventories:_find(invTypeOrId)
  local id = type(invTypeOrId) == "table" and invTypeOrId.id or invTypeOrId
  return self._open[id]
end

---@param name string an Inv name from the vocab, e.g. "BANK"
---@param slotCount integer?
function Inventories:open(name, slotCount)
  local invType = self:_invType(name)
  local inv = setmetatable({ id = invType.id, config = invType, slotCount = slotCount or 28, _slots = {}, _config = self._config }, mt)
  self._open[invType.id] = inv
  return inv
end

---@param name string
function Inventories:close(name)
  local invType = self:_invType(name)
  local inv = self._open[invType.id]
  if inv then inv._closed = true end
  self._open[invType.id] = nil
end

---@param name string e.g. "INV" or "WORN"
---@param id integer e.g. t.env.id.Obj.LOGS
---@param count integer?
---@param slot integer?
function Inventories:give(name, id, count, slot)
  local inv = self:_find(self:_invType(name))
  if not inv then error(("Inv %s is not open; t.inventory:open(%q) first"):format(name, name), 2) end
  slot = slot or inv:_firstEmpty()
  if not slot or slot > inv.slotCount then error(("Inv %s has no slot %s free"):format(name, tostring(slot)), 2) end
  inv._slots[slot] = { id = id, count = count or 1 }
end

---Empties a slot, or the whole inventory when slot is nil.
---@param name string
---@param slot integer?
function Inventories:clear(name, slot)
  local inv = self:_find(self:_invType(name))
  if not inv then return end
  if slot then
    inv._slots[slot] = nil
  else
    inv._slots = {}
  end
end

return {
  install = function(game)
    local state = setmetatable({ _config = game.config, _open = {} }, Inventories)
    -- the backpack and worn equipment always exist; banks and shops only while open
    state:open("INV", 28)
    state:open("WORN", 19)

    game.expose(
      "Inventory",
      core.object("Inventory", {
        Find = function(invTypeOrId) return state:_find(invTypeOrId) end,
      })
    )
    game.inventory = state
  end,
}
