-- NPC presence requirement.
local Class = require("lib/class")
local Requirement = require("lib/requirements/requirement")

---@class (exact) NpcRequirement: Requirement
---@field super Requirement
---@field new fun(...): NpcRequirement
---@field ids integer[]
---@field zone Zone?
local NpcRequirement = Class(Requirement)

local function isZone(v) return type(v) == "table" and type(v.contains) == "function" end

function NpcRequirement:init(a, b, c)
  local name, ids, zone
  if type(a) == "string" then
    name, ids, zone = a, b, c
  else
    ids, zone = a, b
    if type(c) == "string" then name = c end
  end
  NpcRequirement.super.init(self, name or "")
  self.ids = type(ids) == "table" and ids or { ids }
  self.zone = isZone(zone) and zone or nil
end

function NpcRequirement:check()
  for _, id in ipairs(self.ids) do
    if id ~= nil then
      local ok, found = pcall(NPCList.ByConfigID, id)
      if ok and found then
        for _, npc in ipairs(found) do
          if self.zone == nil then return true end
          local c = npc and npc.coordGrid
          if c and self.zone:contains(c) then return true end
        end
      end
    end
  end
  return false
end

return NpcRequirement
