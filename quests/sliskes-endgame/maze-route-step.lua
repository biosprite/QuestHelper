local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local MazeOneData = require("quests/sliskes-endgame/maze-one-data")
local RegionMap = require("src/game/regionmap")
local RouteGuide = require("src/render/route_guide")
local Settings = require("src/core/settings")

---@class MazeSource
---@field x integer
---@field z integer
---@field level integer

---@class MazeLanding
---@field minX integer
---@field maxX integer
---@field minZ integer
---@field maxZ integer

---@class MazeGridRoom
---@field section integer
---@field x integer
---@field z integer
---@field landings MazeLanding[]

---@class MazeRouteRoom
---@field section integer
---@field template string?
---@field orientation integer?
---@field route CoordGrid[]
---@field routeAfterPuzzle CoordGrid[]?
---@field steppingStone string? Starting bank in unrotated template coordinates: N or S

---@class MazeStone
---@field x integer
---@field z integer
---@field exitZ integer
---@field loc integer

---The maze's list of steps, and the last route it drew
---@class MazeSummaryStep: DetailedStep
---@field _mazeLastRoute MazeRouteStep?

---A step at a door or exit, with the route up to it
---@class MazeDoorStep: DetailedStep
---@field mazePreview MazeRouteStep?

---@class MazeRouteStep: LocStep
---@field mazeData table
---@field mazeRoute CoordGrid[]
---@field mazePathGuides CoordGrid[][]
---@field mazeSources MazeSource[]
---@field mazeRotation integer?
---@field mazeGridRoom MazeGridRoom?
---@field mazeRoom MazeRouteRoom
---@field mazeRoomId string?
---@field mazeNext MazeRouteStep?
---@field mazeNextOffset {x: integer, z: integer}?
---@field mazeSummary MazeSummaryStep?
---@field mazeStone MazeStone?
---@field mazeStoneSide string?
---@field _mazePlacement {x: integer, z: integer, level: integer, epoch: integer}?
local MazeRouteStep = setmetatable({}, { __index = LocStep })
MazeRouteStep.__index = MazeRouteStep

local sectionOrigins = {}
local placementEpoch = -1

---@param helper Helper
---@param text string
---@param room MazeRouteRoom
---@param route? CoordGrid[]
---@param mazeData table? Defaults to maze one
---@return MazeRouteStep
function MazeRouteStep:new(helper, text, room, route, mazeData)
  local step = LocStep.new(self, helper, text, {})
  step.mazeData = mazeData or MazeOneData
  step.mazeRoom = room
  for name, entry in pairs(step.mazeData.rooms) do
    if entry == room then
      step.mazeRoomId = name
      break
    end
  end
  step.mazeRoute = route or room.route
  step.mazePathGuides = {}
  local template = step.mazeData.templates[room.template]
  step.mazeStone = template and template.steppingStones and template.steppingStones[room.steppingStone]
  step.mazeStoneSide = room.steppingStone
  if step.mazeStone then
    step.locIdMap[step.mazeStone.loc] = true
    step:hideArrow()
  end
  step.mazeSources = step.mazeData.templateSources(template)
  step.mazeRotation = room.orientation
  return step
end

---Use the authored travel order, including distinct routes for return visits.
---Non-route steps (doors, portals and puzzle solvers) are deliberate boundaries.
function MazeRouteStep.linkPreviews(summary)
  local steps = summary:getSubSteps()
  local function link(current, following)
    if not current.mazeRoute then return end
    if not current.mazeGridRoom then current:bindToGridRoom(current.mazeRoomId) end
    current.mazeSummary = summary
    current.mazeNext = nil
    -- A crossing can end at a door while still belonging to this section.
    -- Preview its crossing route, without previewing through the door itself.
    following = following and (following.mazePreview or following)
    if not following or not following.mazeRoute or current.mazeData ~= following.mazeData then return end
    local a, b = current.mazeRoom, following.mazeRoom
    if b.template == "T06" or b.template == "T10" or a.section ~= b.section then return end
    local ax, az = current.mazeRoomId:byte(1), tonumber(current.mazeRoomId:sub(2))
    local bx, bz = following.mazeRoomId:byte(1), tonumber(following.mazeRoomId:sub(2))
    if math.abs(ax - bx) + math.abs(az - bz) ~= 1 then return end
    current.mazeNext = following
    current.mazeNextOffset = { x = (bx - ax) * 16, z = (bz - az) * 16 }
  end
  for i, step in ipairs(steps) do
    link(step, steps[i + 1])
    -- A13/O05 keep their completed exit route inside the puzzle conditional.
    for _, branch in ipairs(step.branches or {}) do
      if branch.step.mazeRoute then link(branch.step, steps[i + 1]) end
    end
  end
  -- LASTROOM can lag the player's position at the seam. The last route may
  -- render only within its verified placement and its immediate preview room.
  summary._renderContent = function(self, overlay)
    local previous = self._mazeLastRoute
    if
      previous
      and previous._mazePlacement
      and previous._mazePlacement.epoch == RegionMap.epoch
      and var.VarPlayer.QUEST_ENDGAME_LABYRINTH_STAGE_SECTION.value == previous.mazeRoom.section
    then
      previous:_renderMazeContent(overlay)
    end
    ---@diagnostic disable-next-line: invisible
    DetailedStep._renderContent(self, overlay)
  end
end

---Optionally guide all or part of this maze route using source-template coordinates.
---@param startCoord CoordGrid?
---@param endCoord CoordGrid?
---@return MazeRouteStep
function MazeRouteStep:addPathGuide(startCoord, endCoord)
  assert((startCoord == nil) == (endCoord == nil), "addPathGuide(): provide both coordinates or neither")
  local route = self.mazeRoute
  if startCoord == nil and #route < 2 then return self end
  local guide = RouteGuide.section(route, startCoord or route[1], endCoord or route[#route])
  self.mazePathGuides[#self.mazePathGuides + 1] = guide
  return self
end

function MazeRouteStep:bindToGridRoom(roomId, entranceLanding, returnLanding)
  local room = self.mazeData.rooms[roomId]
  local landings = {}
  for _, landing in pairs({ entranceLanding or room.entranceLanding, returnLanding or room.returnLanding }) do
    if landing.minX ~= nil then
      landings[#landings + 1] = landing
    else
      for _, rectangle in ipairs(landing) do
        landings[#landings + 1] = rectangle
      end
    end
  end
  self.mazeGridRoom = {
    section = room.section,
    x = ((roomId:byte(1) - string.byte("A")) % 8) * 16,
    z = ((tonumber(roomId:sub(2)) - 1) % 8) * 16,
    landings = landings,
  }
  return self
end

local function matchesGridRoom(room, tile, minX, minZ)
  if placementEpoch ~= RegionMap.epoch then
    sectionOrigins = {}
    placementEpoch = RegionMap.epoch
  end
  local origin = sectionOrigins[room.section]
  local x, z = minX - room.x, minZ - room.z
  if origin then return origin.x == x and origin.z == z and origin.level == tile.level end

  local lastX = var.VarPlayer.QUEST_ENDGAME_LABYRINTH_LASTROOM_X.value
  local lastZ = var.VarPlayer.QUEST_ENDGAME_LABYRINTH_LASTROOM_Y.value
  local section = var.VarPlayer.QUEST_ENDGAME_LABYRINTH_STAGE_SECTION.value
  -- The last-room variables survive login; the player need not still be on
  -- the entrance landing. roomOrigin already verified the full 2x2 template.
  if section == room.section and lastX >= room.x and lastX < room.x + 16 and lastZ >= room.z and lastZ < room.z + 16 then
    sectionOrigins[room.section] = { x = x, z = z, level = tile.level }
    return true
  end
  return false
end

local function rotate(x, z, rotation, edge)
  if rotation == 1 then return z, edge - x end
  if rotation == 2 then return edge - x, edge - z end
  if rotation == 3 then return edge - z, x end
  return x, z
end

local function roomOriginForSource(tile, source, rotation)
  local zoneX, zoneZ = tile.x - tile.x % 8, tile.z - tile.z % 8
  local zone = RegionMap.zoneInfo(tile.level, zoneX, zoneZ)
  if not zone or zone.srcLevel ~= source.level then return nil end

  local x, z = zone.srcX - source.x, zone.srcZ - source.z
  if (x ~= 0 and x ~= 8) or (z ~= 0 and z ~= 8) then return nil end
  local offsetX, offsetZ = rotate(x, z, rotation, 8)
  local minX, minZ = zoneX - offsetX, zoneZ - offsetZ

  -- A neighboring copy can share a source zone. Check the full 2x2 placement.
  for srcX = 0, 8, 8 do
    for srcZ = 0, 8, 8 do
      local dx, dz = rotate(srcX, srcZ, rotation, 8)
      local placed = RegionMap.zoneInfo(tile.level, minX + dx, minZ + dz)
      if not placed or placed.srcLevel ~= source.level or placed.srcX ~= source.x + srcX or placed.srcZ ~= source.z + srcZ then
        return nil
      end
    end
  end
  return minX, minZ
end

local function roomOrigin(tile, sources, rotation)
  for _, source in ipairs(sources) do
    local minX, minZ = roomOriginForSource(tile, source, rotation)
    if minX then return minX, minZ, source end
  end
  return nil
end

local function routeSource(route, sources)
  for _, waypoint in ipairs(route) do
    for _, source in ipairs(sources) do
      local x, z = waypoint.x - source.x, waypoint.z - source.z
      if waypoint.level == source.level and x >= 0 and x < 16 and z >= 0 and z < 16 then return source end
    end
  end
  return sources[1]
end

local function inside(tile, x, z) return tile.x >= x and tile.x < x + 16 and tile.z >= z and tile.z < z + 16 end

function MazeRouteStep:_nextPlacement(minX, minZ, level)
  local nextStep, offset = self.mazeNext, self.mazeNextOffset
  if not nextStep or not offset then return end
  local x, z = minX + offset.x, minZ + offset.z
  local nx, nz = roomOrigin({ x = x, z = z, level = level }, nextStep.mazeSources, nextStep.mazeRotation)
  if nx == x and nz == z then return x, z end
end

---@param overlay Overlay
function MazeRouteStep:_renderMazeContent(overlay)
  local sources, rotation = self.mazeSources, self.mazeRotation
  if not sources[1] or rotation == nil or not self.mazeRoute[1] then return end
  if not Player.IsAvailable() or not RegionMap.isRegion() then return end
  local player = Player.GetEntity()
  local tile = player and player.coordGrid
  if not tile then return end

  local minX, minZ = roomOrigin(tile, sources, rotation)
  local cached = self._mazePlacement
  if
    (not minX or (self.mazeGridRoom and not matchesGridRoom(self.mazeGridRoom, tile, minX, minZ)))
    and cached
    and cached.epoch == RegionMap.epoch
    and cached.level == tile.level
  then
    local nx, nz = self:_nextPlacement(cached.x, cached.z, tile.level)
    local beyondX, beyondZ
    if nx and self.mazeNext.mazeRoom.template == "T04" then
      beyondX, beyondZ = self.mazeNext:_nextPlacement(nx, nz, tile.level)
    end
    if inside(tile, cached.x, cached.z) or (nx and inside(tile, nx, nz)) or (beyondX and inside(tile, beyondX, beyondZ)) then
      minX, minZ = roomOrigin({ x = cached.x, z = cached.z, level = tile.level }, sources, rotation)
    else
      minX, minZ = nil, nil
    end
  end
  if not minX or not minZ then return end
  if self.mazeGridRoom and not matchesGridRoom(self.mazeGridRoom, tile, minX, minZ) then return end
  self._mazePlacement = { x = minX, z = minZ, level = tile.level, epoch = RegionMap.epoch }
  if self.mazeSummary then self.mazeSummary._mazeLastRoute = self end
  local stone = self.mazeStone
  if stone and inside(tile, minX, minZ) then
    self._stonePresent = true
    local key = table.concat({ RegionMap.epoch, minX, minZ, tile.level }, ":")
    if self._stoneRoom ~= key then self._stoneCrossed = false end
    self._stoneRoom = key
    local _, z = rotate(tile.x - minX, tile.z - minZ, (4 - rotation) % 4, 15)
    if (self.mazeStoneSide == "N" and z <= stone.exitZ) or (self.mazeStoneSide == "S" and z >= stone.exitZ) then
      self._stoneCrossed = true
    elseif (self.mazeStoneSide == "N" and z >= 12) or (self.mazeStoneSide == "S" and z <= 2) then
      -- An accidental return crossing needs the original starting stone again.
      self._stoneCrossed = false
    end
    if not self._stoneCrossed then
      local dx, dz = rotate(stone.x, stone.z, rotation, 15)
      self._stoneMarker = Coords.worldPoint(minX + dx, minZ + dz, tile.level)
    end
  end
  local source = routeSource(self.mazeRoute, sources)
  local function transform(route)
    ---@type (CoordGrid | false)[]
    local points = {}
    for i, waypoint in ipairs(route) do
      local x, z = waypoint.x - source.x, waypoint.z - source.z
      if waypoint.level == source.level and x >= 0 and x < 16 and z >= 0 and z < 16 then
        local dx, dz = rotate(x, z, rotation, 15)
        points[i] = Coords.worldPoint(minX + dx, minZ + dz, tile.level)
      else
        points[i] = false
      end
    end
    return points
  end

  local guides = {}
  for _, guide in ipairs(self.mazePathGuides) do
    local points = transform(guide)
    guides[#guides + 1] = { first = points[1] or nil, last = points[#points] or nil }
  end
  local points = transform(self.mazeRoute)
  overlay:drawMinimapTile("maze-room-end", points[#points] or nil)
  local nx, nz = self:_nextPlacement(minX, minZ, tile.level)
  local nextStep = self.mazeNext
  if nextStep and nx then
    local nextStone = nextStep.mazeStone
    if nextStone then
      local key = table.concat({ RegionMap.epoch, nx, nz, tile.level }, ":")
      if self._previewStoneRoom ~= key or not inside(tile, nx, nz) then self._previewStoneCrossed = false end
      self._previewStoneRoom = key
      if inside(tile, nx, nz) then
        local _, z = rotate(tile.x - nx, tile.z - nz, (4 - nextStep.mazeRotation) % 4, 15)
        if (nextStep.mazeStoneSide == "N" and z <= nextStone.exitZ) or (nextStep.mazeStoneSide == "S" and z >= nextStone.exitZ) then
          self._previewStoneCrossed = true
        elseif (nextStep.mazeStoneSide == "N" and z >= 12) or (nextStep.mazeStoneSide == "S" and z <= 2) then
          self._previewStoneCrossed = false
        end
      end
      if not self._previewStoneCrossed then
        local dx, dz = rotate(nextStone.x, nextStone.z, nextStep.mazeRotation, 15)
        self._previewStoneMarker = Coords.worldPoint(nx + dx, nz + dz, tile.level)
        self._previewStoneId = nextStone.loc
      end
    end
    local function appendRoom(nextStep, nx, nz, markerKey)
      local nextSource = routeSource(nextStep.mazeRoute, nextStep.mazeSources)
      local function nextPoint(point)
        local x, z = point.x - nextSource.x, point.z - nextSource.z
        if point.level ~= nextSource.level or x < 0 or x >= 16 or z < 0 or z >= 16 then return false end
        local dx, dz = rotate(x, z, nextStep.mazeRotation, 15)
        return Coords.worldPoint(nx + dx, nz + dz, tile.level)
      end
      local first, last = nextPoint(nextStep.mazeRoute[1]), points[#points]
      -- Bridge only neighbouring endpoints; never draw a shortcut through walls.
      if first and last and math.abs(first.x - last.x) + math.abs(first.z - last.z) <= 2 then
        guides[#guides + 1] = { first = last, last = first }
      else
        points[#points + 1] = false
      end
      for _, point in ipairs(nextStep.mazeRoute) do
        points[#points + 1] = nextPoint(point)
      end
      overlay:drawMinimapTile(markerKey, points[#points] or nil)
      for _, guide in ipairs(nextStep.mazePathGuides) do
        local a, b = nextPoint(guide[1]), nextPoint(guide[#guide])
        guides[#guides + 1] = { first = a or nil, last = b or nil }
      end
    end
    appendRoom(nextStep, nx, nz, "maze-next-room-end")
    -- A stone crossing can skip the room-entry trigger. Include the onward
    -- route now, and keep it visible while the player runs off the exit bank.
    if nextStep.mazeRoom.template == "T04" then
      local beyondX, beyondZ = nextStep:_nextPlacement(nx, nz, tile.level)
      if beyondX then appendRoom(nextStep.mazeNext, beyondX, beyondZ, "maze-after-stones-end") end
    end
  end
  overlay:drawRoute(points, nil, guides)
end

function MazeRouteStep:_renderContent(overlay)
  self._stoneMarker = nil
  self._previewStoneMarker, self._previewStoneId = nil, nil
  self._stonePresent = false
  self:_renderMazeContent(overlay)
  if not self._stonePresent then
    self._stoneRoom, self._stoneCrossed = nil, nil
  end
  local markers, ids = {}, {}
  if self._stoneMarker then
    markers[#markers + 1] = self._stoneMarker
    ids[self.mazeStone.loc] = true
  end
  if self._previewStoneMarker then
    markers[#markers + 1] = self._previewStoneMarker
    ids[self._previewStoneId] = true
  end
  self._mazeStoneMarkers = markers
  if markers[1] then
    -- Restrict the loc lookup to this placed room's stone, not another copy
    -- of T04 in the same scene. LocStep draws at the object's actual height.
    self.coords, self.locIdMap = markers, ids
    self:hideArrow()
    self:_renderLocs(overlay)
  else
    self._seen = nil
  end
  DetailedStep._renderContent(self, overlay)
end

function MazeRouteStep:_renderMarkedTiles(overlay)
  DetailedStep._renderMarkedTiles(self, overlay)
  if overlay.showTiles ~= false and Settings.get("tiles") then
    for i, marker in ipairs(self._mazeStoneMarkers or {}) do
      self:_drawMark(overlay, #self.tileMarkers + #self.iconMarkers + #self.markedTiles + i, marker, {})
    end
  end
end

function MazeRouteStep:startUp()
  self._stoneRoom, self._stoneCrossed, self._stoneMarker = nil, nil, nil
  self._previewStoneRoom, self._previewStoneCrossed, self._previewStoneMarker = nil, nil, nil
  DetailedStep.startUp(self)
end

return MazeRouteStep
