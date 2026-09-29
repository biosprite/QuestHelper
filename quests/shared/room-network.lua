---@class RoomEdge
---@field to string
---@field step Step
---@field available Requirement?

---@class RoomNetwork
---@field rooms {key: string, location: Requirement}[]
---@field edges table<string, RoomEdge[]>
---@field requirements Requirement[]
local RoomNetwork = {}
RoomNetwork.__index = RoomNetwork

---@return RoomNetwork
function RoomNetwork:new()
  return setmetatable({ rooms = {}, edges = {}, requirements = {} }, self)
end

---@param key string
---@param location Requirement
---@return nil
function RoomNetwork:addRoom(key, location)
  assert(not self.edges[key], "Duplicate room: " .. key)
  self.rooms[#self.rooms + 1] = { key = key, location = location }
  self.edges[key] = {} -- Registered rooms have an entry even when they have no exits.
  self.requirements[#self.requirements + 1] = location
end

---@param from string
---@param to string
---@param step Step
---@param available Requirement?
---@return nil
function RoomNetwork:connect(from, to, step, available)
  assert(self.edges[from] and self.edges[to], "Unknown room connection")
  local edges = self.edges[from]
  edges[#edges + 1] = { to = to, step = step, available = available }
  if available then self.requirements[#self.requirements + 1] = available end
end

---@return string?
function RoomNetwork:currentRoom()
  for _, room in ipairs(self.rooms) do
    if room.location:check() then return room.key end
  end
  return nil
end

---@param from string
---@param destination string
---@return Step?
function RoomNetwork:nextStep(from, destination)
  if from == destination then return nil end
  local queue, seen = { { room = from } }, { [from] = true }
  local index = 1
  while index <= #queue do
    local entry = queue[index]
    index = index + 1
    for _, edge in ipairs(self.edges[entry.room] or {}) do
      if not seen[edge.to] and (not edge.available or edge.available:check()) then
        local first = entry.first or edge.step
        if edge.to == destination then return first end
        seen[edge.to] = true
        queue[#queue + 1] = { room = edge.to, first = first }
      end
    end
  end
  return nil
end

---@return Step[]
function RoomNetwork:getSteps()
  local steps, seen = {}, {}
  for _, room in ipairs(self.rooms) do
    for _, edge in ipairs(self.edges[room.key]) do
      if not seen[edge.step] then
        seen[edge.step] = true
        steps[#steps + 1] = edge.step
      end
    end
  end
  return steps
end

return RoomNetwork
