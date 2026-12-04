--ok this I made because I got mad that it kept highlighting islands and bubbles that were already searched
--no vars changed, same loc, so we instead look at a combination of 'how much progress' and 'closest thing of that type'
--we remember the tile, clear it when it dissappears, mark any new ones that pop up

local LocStep = require("src/steps/loc")
local Requirement = require("src/requirements/requirement")

-- searching an island adds 100 Sailing progress, bubbling water 50; a searched spot stays until it despawns
local islandProgress = 100
local bubblesProgress = 50

---Highlights the desert islands and bubbling water in the Sailing room that haven't been searched yet.
---@class SailingStep: LocStep
---@field island integer
---@field bubbles integer
---@field available Requirement met while an unsearched spot is loaded
---@field private _searched table<integer, boolean>
---@field private _progress integer
---@field private _subscription string
local SailingStep = setmetatable({}, LocStep)
SailingStep.__index = SailingStep

---@class SailingSpotAvailable: Requirement
---@field step SailingStep
local SailingSpotAvailable = setmetatable({}, Requirement)
SailingSpotAvailable.__index = SailingSpotAvailable

function SailingSpotAvailable:_check() return self.step:hasUnsearchedSpot() end

---@param helper Helper
---@param text string
---@param island integer
---@param bubbles integer
---@return SailingStep
function SailingStep:new(helper, text, island, bubbles)
  local s = LocStep.new(self, helper, text, { island, bubbles }):allowMultipleHighlights(true)
  s.island = island
  s.bubbles = bubbles
  s._searched = {}
  s._subscription = "gower-sailing-" .. tostring(s)
  local available = SailingSpotAvailable:new("Unsearched spot nearby")
  available.step = s
  s.available = available
  return s
end

---@param locId integer
---@private
function SailingStep:_markClosest(locId)
  local player = Player.GetEntity()
  if not player then return end
  local best, bestDistance = nil, math.huge
  for _, loc in ipairs(LocStep.resolve(self)) do
    if loc.configID == locId then
      local c = loc.coordGrid
      local distance = math.max(math.abs(c.x - player.coordGrid.x), math.abs(c.z - player.coordGrid.z))
      if distance < bestDistance then
        best, bestDistance = c, distance
      end
    end
  end
  if best then self._searched[best:ToPacked()] = true end
end

function SailingStep:startUp()
  LocStep.startUp(self)
  self._progress = var.VarPlayer.GOWER_SAILING_PROGRESS.value
  Event.VarTransmit.Subscribe(self._subscription, function(e)
    if e.var.configName ~= "GOWER_QUEST_MAIN_2" then return end --ignores most other var changes
    local progress = var.VarPlayer.GOWER_SAILING_PROGRESS.value
    local gained = progress - self._progress
    self._progress = progress
    if gained == islandProgress then
      self:_markClosest(self.island)
    elseif gained == bubblesProgress then
      self:_markClosest(self.bubbles)
    end
  end)
end

function SailingStep:shutDown()
  Event.VarTransmit.Unsubscribe(self._subscription)
  LocStep.shutDown(self)
end

---@protected
function SailingStep:resolve()
  local fresh, loaded = {}, {}
  for _, loc in ipairs(LocStep.resolve(self)) do
    local key = loc.coordGrid:ToPacked()
    loaded[key] = true
    if not self._searched[key] then fresh[#fresh + 1] = loc end
  end
  -- a despawned spot frees its tile for a new one
  for key in pairs(self._searched) do
    if not loaded[key] then self._searched[key] = nil end
  end
  return fresh
end

---@return boolean
function SailingStep:hasUnsearchedSpot() return #self:resolve() > 0 end

return SailingStep
