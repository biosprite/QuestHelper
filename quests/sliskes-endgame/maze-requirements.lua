local Coords = require("src/coords")
local Logic = require("src/requirements/logic")
local MazeOneData = require("quests/sliskes-endgame/maze-one-data")
local Requirement = require("src/requirements/requirement")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local LASTROOM_X = "QUEST_ENDGAME_LABYRINTH_LASTROOM_X"
local LASTROOM_Y = "QUEST_ENDGAME_LABYRINTH_LASTROOM_Y"
local STAGE_SECTION = "QUEST_ENDGAME_LABYRINTH_STAGE_SECTION"
local ROOM_SIZE = 16
local COLUMNS_PER_SECTION = 8
local ROWS_PER_SECTION = 8

---@class MazeSurfaceRequirement: Requirement
local MazeSurfaceRequirement = setmetatable({}, Requirement)
MazeSurfaceRequirement.__index = MazeSurfaceRequirement

function MazeSurfaceRequirement:_check()
  if not World.IsAvailable() or World.IsRegion() or not Player.IsAvailable() then return false end
  local player = Player.GetEntity()
  return player ~= nil and player.coordGrid ~= nil
end

local mazePositionTick, mazeX, mazeY, mazeSection
local function mazePosition()
  local tick = Requirement.tick()
  if mazePositionTick ~= tick then
    mazePositionTick = tick
    mazeX = var.VarPlayer[LASTROOM_X].value
    mazeY = var.VarPlayer[LASTROOM_Y].value
    mazeSection = var.VarPlayer[STAGE_SECTION].value
  end
  return mazeX, mazeY, mazeSection
end

---@class MazeRoomRequirement: Requirement
---@field source Requirement?
---@field x integer
---@field y integer
---@field section integer
local MazeRoomRequirement = setmetatable({}, { __index = Requirement })
MazeRoomRequirement.__index = MazeRoomRequirement

function MazeRoomRequirement:matchesPosition()
  local x, y, section = mazePosition()
  return section == self.section and x >= self.x and x < self.x + ROOM_SIZE and y >= self.y and y < self.y + ROOM_SIZE
end

function MazeRoomRequirement:_check()
  if not self:matchesPosition() then return false end
  return self.source == nil or self.source:check()
end

function MazeRoomRequirement:isDirty()
  local dirty = Requirement.isDirty(self)
  if self.source and self:matchesPosition() then
    local sourceDirty = self.source:isDirty()
    return dirty or sourceDirty
  end
  return dirty
end

function MazeRoomRequirement:register()
  self:reset()
  mazePositionTick = nil
  if self.source then self.source:register() end
end

function MazeRoomRequirement:unregister()
  if self.source then self.source:unregister() end
end

local function mazeRoomRequirement(roomId, sourceRequirement, mazeData)
  mazeData = mazeData or MazeOneData
  local room = assert(mazeData.rooms[roomId], "Missing maze room data for " .. tostring(roomId))
  local template = mazeData.templates[room.template]
  if not room.positionOnly and (not template or room.orientation == nil) then return Requirement:new("") end
  local sourceRequirements = {}
  for i, source in ipairs(mazeData.templateSources(template)) do
    sourceRequirements[i] =
      ZoneRequirement:new(Zone:new(wp(source.x, source.z, source.level), wp(source.x + 15, source.z + 15, source.level)))
  end
  local inTemplate = #sourceRequirements > 0 and Logic.OR(table.unpack(sourceRequirements)) or Requirement:new("")

  -- Room IDs follow the full map; LASTROOM coordinates start at zero in each 128x128 section.
  local column = roomId:byte(1) - string.byte("A")
  local row = tonumber(roomId:sub(2)) - 1
  local section = assert(room.section, "Missing maze section for room " .. roomId)
  local x = column % COLUMNS_PER_SECTION * ROOM_SIZE
  local y = row % ROWS_PER_SECTION * ROOM_SIZE
  local requirement = Requirement.new(MazeRoomRequirement, "")
  requirement.x, requirement.y, requirement.section = x, y, section
  -- Puzzle identity must survive changes to the geometry, rotation, and scene
  -- objects (including objects disappearing after the puzzle is completed).
  if not room.positionOnly then requirement.source = sourceRequirement or inTemplate end
  return requirement
end

return {
  MazeSurfaceRequirement = MazeSurfaceRequirement,
  mazeRoomRequirement = mazeRoomRequirement,
}
