local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local NpcStep = require("src/steps/npc")
local UI = require("src/ui/main")

---@class IceMazeTile
---@field click CoordGrid?
---@field land CoordGrid?
---@field pushFrom CoordGrid?
---@field pushTo CoordGrid?
---@field step NpcStep?

---@class IceMaze: DetailedStep
---@field private _i integer
---@field private __path IceMazeTile[]
local IceMaze = setmetatable({}, { __index = DetailedStep })
IceMaze.__index = IceMaze

local pushTarget = id.NPC.MOTWL_STONE

local function pushedToTarget(tile)
  local there = Coords.resolve(tile)
  if there == nil then return false end
  for _, npc in ipairs(NPCList.ByParentConfigID(pushTarget)) do
    local npcCoord = npc.coordGrid
    if npcCoord ~= nil and npcCoord.x == there.x and npcCoord.z == there.z and npcCoord.level == there.level then return true end
  end
  return false
end

---A compass word for the step from one tile to another, nil when they are the same tile.
---@param from CoordGrid
---@param to CoordGrid
---@return string?
local function compass(from, to)
  local dx, dz = to.x - from.x, to.z - from.z
  local ax, az = math.abs(dx), math.abs(dz)
  if ax == 0 and az == 0 then return nil end
  -- a nearly straight run reads better without the minor axis
  if ax * 3 < az then ax = 0 end
  if az * 3 < ax then az = 0 end
  local ns = az == 0 and "" or (dz > 0 and "north" or "south")
  local ew = ax == 0 and "" or (dx > 0 and "east" or "west")
  if ns ~= "" and ew ~= "" then return ns .. "-" .. ew end
  return ns ~= "" and ns or ew
end

local function sameTile(a, b) return a ~= nil and b ~= nil and a.x == b.x and a.z == b.z and a.level == b.level end

function IceMaze:new(helper, text, path)
  local s = DetailedStep.new(self, helper, text)
  s.__path = path
  for i, entry in ipairs(path) do
    if entry.pushFrom ~= nil then --create a step for each push move, where pushFrom is target pushable coordinate
      entry.step = NpcStep:new(helper, "Push the ice block. (" .. i .. "/" .. #path .. ")", pushTarget):addCoords(entry.pushFrom)
    end
  end
  return s
end

function IceMaze:target()
  self._i = self._i or 1
  local want = self.__path[self._i]
  if not Player.IsAvailable() then return want end
  local p = Player.GetEntity()
  local me = p.coordGrid
  local sliding = not sameTile(me, p.routeEnd) -- routeEnd is the current tile when standing still

  local start = Coords.resolve(self.__path.start) --ended up just hardcoding the values, doing it dynamically just kept breaking randomly
  --we've returned to the starting point, so reset the path and update ui
  if me ~= nil and self._i > 1 and sameTile(me, start) then
    self._i = 1
    self._lastPush = nil
    want = self.__path[self._i]
    pcall(function() UI:onStepChanged() end)
  end

  if want ~= nil and want.pushTo ~= nil then --if there's a push to be done
    if pushedToTarget(want.pushTo) then --checks the push actually went where it was supposed to before moving on
      self._lastPush = self._i
      self._i = self._i + 1
      want = self.__path[self._i]
      pcall(function() UI:onStepChanged() end)
    end
  else
    --checking if the player is on the tile they are supposed to be on, and if so, increment and update ui
    local there = want ~= nil and Coords.resolve(want.land) or nil
    if sameTile(me, there) then
      self._i = self._i + 1
      want = self.__path[self._i]
      pcall(function() UI:onStepChanged() end)
    elseif not sliding then
      --checking if player backtracked
      for j = self._i - 2, (self._lastPush or 0) + 1, -1 do
        local e = self.__path[j]
        if e.land ~= nil and sameTile(me, Coords.resolve(e.land)) then
          self._i = j + 1
          want = self.__path[self._i]
          pcall(function() UI:onStepChanged() end)
          break
        end
      end
    end
  end
  return want
end

function IceMaze:getActiveStep()
  local want = self:target()
  if want ~= nil and want.step ~= nil then
    self:clearRender() --clears away tile marker from last step
    return want.step
  end
  if want ~= nil then
    self.tileMarkers = { want.click }
  else
    local last = self.__path[#self.__path]
    self.tileMarkers = (last ~= nil and last.land ~= nil) and { last.land } or {}
  end
  return self
end

function IceMaze:getActiveText()
  local want = self:target()
  if want == nil then return "Go back to the marked tile or return to the initial tile to reset." end
  local where = ""
  if Player.IsAvailable() and want.click ~= nil then
    local me = Player.GetEntity().coordGrid
    local to = Coords.resolve(want.click)
    local dir = (me ~= nil and to ~= nil) and compass(me, to) or nil
    if dir ~= nil then where = " to the " .. dir end
  end
  local text = "Click the marked tile" .. where .. ". (" .. self._i .. "/" .. #self.__path .. ")"
  if self.__path.start ~= nil then text = text .. "<br>If you return to the starting tile, the path will reset." end --ended up removing starts from 1-steps
  return text
end

return IceMaze
