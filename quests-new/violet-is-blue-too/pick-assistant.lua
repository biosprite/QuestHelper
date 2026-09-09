local NpcStepByName = require("quests-new/violet-is-blue-too/npc-step-by-name")

---The imp to ask for help next. Each one is offered against the job it does, and an imp whose job is
---already done drops out of the ids, so only the ones still worth talking to are drawn.
---@class PickAssistant: NpcStepByName
---@field private _offers { id: integer, done: Requirement }[]
local PickAssistant = setmetatable({}, { __index = NpcStepByName })
PickAssistant.__index = PickAssistant

---@param npcId integer
---@param done Requirement
---@return self
function PickAssistant:offering(npcId, done)
  self._offers = self._offers or {}
  self._offers[#self._offers + 1] = { id = npcId, done = done }
  return self
end

function PickAssistant:getActiveStep()
  local ids = {}
  for _, offer in ipairs(self._offers or {}) do
    if not offer.done:check() then ids[#ids + 1] = offer.id end
  end
  self.npcIds = ids
  self._names = nil
  return self
end

return PickAssistant
