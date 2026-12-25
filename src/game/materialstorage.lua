-- Counts in the archaeology material storage

local Container = require("src/game/container")
local Requirement = require("src/requirements/requirement")

local EVENT_ID = "questhelper:material-storage"
local DELIVERY = "to your material storage[^:]*:%s*(.+)"

local storage, backpack = Container:new("ARCH_MATERIAL_STORAGE"), Container:new("INV")

local MaterialStorage = {}

local materials = {} ---@type table<integer, boolean>
local notes = {} ---@type table<integer, integer|false>
local seen = {} ---@type table<integer, integer>
local carried = {} ---@type table<integer, integer>
local damaged = 0 -- artefacts held last tick
local lastLine, lastTick

---@param objId integer
---@return boolean
function MaterialStorage.holds(objId)
  if materials[objId] == nil then
    local obj = config.Obj.FromID(objId)
    materials[objId] = obj ~= nil and obj.category == id.Category.ARCH_MATERIAL
  end
  return materials[objId]
end

---A material's own note
---@param objId integer
---@return integer?
function MaterialStorage.note(objId)
  if notes[objId] == nil then
    notes[objId] = MaterialStorage.holds(objId) and id.Obj["CERT_" .. config.Obj.FromID(objId).configName] or false
  end
  return notes[objId] or nil
end

---Carried as notes, which the storage takes
---@param objId integer
---@return integer
function MaterialStorage.noted(objId)
  local note = MaterialStorage.note(objId)
  return note and backpack:count(note) or 0
end

---@param objId integer
---@return integer? nil when it has to be looked at again
function MaterialStorage.count(objId)
  if not MaterialStorage.holds(objId) then return nil end
  local held = backpack:count(objId)
  if not held then return seen[objId] end
  held = held + MaterialStorage.noted(objId)

  local shown = storage:count(objId)
  if shown then
    seen[objId] = shown
  elseif held < (carried[objId] or 0) then
    seen[objId] = nil
  end
  carried[objId] = held
  return seen[objId]
end

---A damaged artefact in the backpack
---@return integer?
function MaterialStorage.artefact()
  if (backpack:countCategory(id.Category.ARCH_RESTORATION_DAMAGED) or 0) == 0 then return nil end
  local inventory = Inventory.Find(config.Inv.INV)
  if not inventory or not inventory.isValid then return nil end
  for _, slot in ipairs(inventory:GetSlots()) do
    if slot.obj and slot.obj.category == id.Category.ARCH_RESTORATION_DAMAGED then return slot.obj.id end
  end
end

---@return nil
function MaterialStorage.forget()
  seen, carried, damaged = {}, {}, 0
end

---Forget the counts once an artefact is restored
---@return nil
function MaterialStorage.tick()
  local held = backpack:countCategory(id.Category.ARCH_RESTORATION_DAMAGED)
  if not held then return end
  if held < damaged then seen = {} end
  damaged = held
end

---A delivery by porter or boon
---@param event ChatMessageEventPayload
---@return nil
function MaterialStorage.onChat(event)
  if event.senderNameSimple ~= "" then return end
  local line = event.chatMessage:gsub("<[^>]*>", "")
  local item = line:match(DELIVERY)
  if not item then return end

  local tick = Requirement.tick()
  if line == lastLine and tick == lastTick then return end
  lastLine, lastTick = line, tick

  item = item:gsub("%.%s*$", ""):lower()
  local amount, name = item:match("^([%d,]+) x (.+)$")
  local count = amount and tonumber((amount:gsub(",", ""))) or 1
  name = name or item
  for objId, known in pairs(seen) do
    if config.Obj.FromID(objId).name:lower() == name then seen[objId] = known + count end
  end
end

---@return nil
function MaterialStorage.start() Event.ChatMessage.Subscribe(EVENT_ID, MaterialStorage.onChat) end

---@return nil
function MaterialStorage.stop() Event.ChatMessage.Unsubscribe(EVENT_ID) end

return MaterialStorage
