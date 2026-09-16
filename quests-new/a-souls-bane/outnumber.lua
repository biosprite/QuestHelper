local Requirement = require("src/requirements/requirement")

---Whether one group of npcs is about in at least the numbers of every other group. A tie counts, so a
---branch that already holds the answer keeps it rather than trading it for an equal one.
---@class OutnumberRequirement: Requirement
---@field group NpcRequirement
---@field others NpcRequirement[]
local OutnumberRequirement = setmetatable({}, Requirement)
OutnumberRequirement.__index = OutnumberRequirement

---How many of a group's npcs are loaded, inside its zone when it has one. Each is counted once by its
---uid, so two ids answering for the same npc do not count it twice.
---@param group NpcRequirement
---@return integer
local function count(group)
  local seen, n = {}, 0
  for _, id in ipairs(group.ids) do
    for _, npc in ipairs(NPCList.ByConfigID(id) or {}) do
      if npc.isValid and not seen[npc.uid] and (not group.zone or group.zone:contains(npc.coordGrid)) then
        seen[npc.uid] = true
        n = n + 1
      end
    end
  end
  return n
end

---@generic T
---@param self T
---@param group NpcRequirement
---@param ... NpcRequirement the groups it has to match or beat
---@return T
function OutnumberRequirement:new(group, ...)
  local r = Requirement.new(self, group.text)
  r.group = group
  r.others = { ... }
  return r
end

---@return boolean
function OutnumberRequirement:_check()
  local n = count(self.group)
  if n == 0 then return false end
  for _, other in ipairs(self.others) do
    if count(other) > n then return false end
  end
  return true
end

return OutnumberRequirement
