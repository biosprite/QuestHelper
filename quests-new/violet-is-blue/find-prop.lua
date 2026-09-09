local LocStep = require("src/steps/loc")
local props = require("quests-new/violet-is-blue/props")

---The hiding place Violet is waiting on. All three light by default; once she has named something,
---the other two are dropped and the search option she wants is put on the step.
---@class FindProp: LocStep
local FindProp = setmetatable({}, { __index = LocStep })
FindProp.__index = FindProp

---@return integer? # 1-based index into the twelve
function FindProp:wantedIndex()
  local v = var.VarPlayer.XMAS18_QUEST_PROP_HUNT_ITEM
  if v == nil or type(v.value) ~= "number" then return nil end
  return v.value
end

---@return integer? objId, table? source
function FindProp:wanted()
  local i = self:wantedIndex()
  if i == nil then return nil, nil end
  return props.ITEMS[i], props.SOURCE[i]
end

---@return string? # what the client calls the item she is waiting on
function FindProp:wantedName()
  local obj = self:wanted()
  if obj == nil then return nil end
  local cfg = config.Obj.FromID(obj)
  if cfg == nil or cfg.name == nil or cfg.name == "" then return nil end
  return cfg.name
end

function FindProp:getActiveText()
  local _, where = self:wanted()
  if where == nil then return LocStep.getActiveText(self) end

  local named = self:wantedName()
  if named == nil then return "Violet is waiting on something " .. where.name .. "." end
  return "Violet wants the " .. named .. ". It is " .. where.name .. "."
end

function FindProp:getActiveStep()
  local i = self:wantedIndex()
  local option = i ~= nil and props.OPTIONS[i] or nil
  self:setDialogSteps(option ~= nil and { option } or {})
  return self
end

function FindProp:resolve()
  local found = LocStep.resolve(self)
  local _, where = self:wanted()
  if where == nil then return found end

  local keep = {}
  for _, loc in ipairs(where.locs) do
    keep[loc] = true
  end
  local out = {}
  for _, e in ipairs(found) do
    if keep[e.configID] then out[#out + 1] = e end
  end
  return out
end

return FindProp
