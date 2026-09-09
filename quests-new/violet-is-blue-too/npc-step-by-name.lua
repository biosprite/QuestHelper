local NpcStep = require("src/steps/npc")

---An npc step that finds its targets by name, because config lookups come back empty here. The
---engine's findByName asks after one name only, and these steps carry ids answering to several.
---@class NpcStepByName: NpcStep
---@field protected _names string[]? # cleared by a subclass that changes the ids under it
local NpcStepByName = setmetatable({}, { __index = NpcStep })
NpcStepByName.__index = NpcStepByName

---@return string[] # every display name behind the ids, not just the first
function NpcStepByName:targetNames()
  if self._names ~= nil then return self._names end

  local seen, names = {}, {}
  for _, cfgId in ipairs(self.npcIds) do
    local cfg = config.NPC.FromID(cfgId)
    local name = cfg ~= nil and cfg.name or nil
    if name ~= nil and name ~= "" and not seen[name] then
      seen[name] = true
      names[#names + 1] = name
    end
  end
  self._names = names
  return names
end

function NpcStepByName:findByName()
  local origin = self:resolvedCoord()
  local range = self.maxRoamRange or 48
  local out = {}
  for _, name in ipairs(self:targetNames()) do
    for _, npc in ipairs(NPCList.ByName(name) or {}) do
      local d = origin and math.max(math.abs(npc.coordGrid.x - origin.x), math.abs(npc.coordGrid.z - origin.z)) or 0
      if d <= range then out[#out + 1] = { npc = npc, d = d } end
    end
  end
  table.sort(out, function(a, b) return a.d < b.d end)
  return out
end

return NpcStepByName
