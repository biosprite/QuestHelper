local ConditionalStep = require("src/steps/conditional")

---@class RoomRouteStep: ConditionalStep
---@field network RoomNetwork
---@field destination string
---@field arrival Step
local RoomRouteStep = setmetatable({}, ConditionalStep)
RoomRouteStep.__index = RoomRouteStep

---@param helper Helper
---@param network RoomNetwork
---@param destination string
---@param arrival Step
---@param fallback Step
---@param text string?
---@return RoomRouteStep
function RoomRouteStep:new(helper, network, destination, arrival, fallback, text)
  assert(network.edges[destination], "Unknown destination: " .. destination)
  local s = ConditionalStep.new(self, helper, fallback, text or arrival:getActiveText())
  s.network, s.destination, s.arrival = network, destination, arrival
  local seen = {}
  for _, req in ipairs(network.requirements) do
    if not seen[req] then
      seen[req] = true
      s._allReqs[#s._allReqs + 1] = req
    end
  end
  s:addSubSteps(arrival, fallback, table.unpack(network:getSteps()))
  return s
end

---@return Step
function RoomRouteStep:_activeBranch()
  local room = self.network:currentRoom()
  if room == self.destination then return self.arrival end
  return (room and self.network:nextStep(room, self.destination)) or self.defaultStep
end

---@return Step
function RoomRouteStep:getActiveStep() return self:_activeBranch():getActiveStep() end

---@return string?
function RoomRouteStep:getActiveText() return self:getActiveStep():getActiveText() end

---@param out Requirement[]
---@return nil
function RoomRouteStep:collectActiveReqs(out)
  table.move(self._allReqs, 1, #self._allReqs, #out + 1, out)
  self:_activeBranch():collectActiveReqs(out)
end

return RoomRouteStep
