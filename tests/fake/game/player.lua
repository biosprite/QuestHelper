local coords = require("tests/fake/game/coords")
local core = require("tests/fake/game/core")
local types = require("tests/fake/game/types")
local vectors = require("tests/fake/game/vectors")

---Settings for the fake Player, as t.player.
---@class FakePlayer
---@field available boolean Player.IsAvailable; logging in sets it
---@field coord table the CoordGrid the player stands on
---@field routeEnd table the CoordGrid
---@field levels table<string, integer> by SkillType member; defaultLevel when missing
---@field xp table<string, integer> by SkillType member
---@field boosts table<string, integer> by SkillType member, added to the gameplay level
---@field defaultLevel integer
---@field runEnergy integer
---@field weight integer
---@field combatLevel integer
---@field trackingId integer
---@field displayName string

local LAST_SKILL = 28

local function skill(s, fn)
  if math.type(s) == "integer" and s >= 0 and s <= LAST_SKILL then return s end
  error(("Player.%s takes a SkillType (0 to %d), got %s (called with : instead of .?)"):format(fn, LAST_SKILL, tostring(s)), 3)
end

---@param state FakePlayer
local function newPlayer(state)
  local function level(s) return state.levels[s] or state.defaultLevel end

  local function entity()
    local c = state.coord
    return core.object("PlayerEntity", {
      coordGrid = c,
      position = vectors.vector3(c.x * 512 + 256, 0.0, c.z * 512 + 256),
      displayName = state.displayName,
      routeEnd = c,
    })
  end

  return core.object("Player", {
    IsAvailable = function() return state.available end,
    GetEntity = function() return state.available and entity() or nil end,
    GetTrackingID = function() return state.trackingId end,
    GetLevelUncapped = function(s) return level(skill(s, "GetLevelUncapped")) end,
    GetLevelCapped = function(s) return math.min(level(skill(s, "GetLevelCapped")), 99) end,
    GetLevelGameplay = function(s) return math.min(level(skill(s, "GetLevelGameplay")), 99) + (state.boosts[s] or 0) end,
    GetXPUncapped = function(s) return state.xp[skill(s, "GetXPUncapped")] or 0 end,
    GetXPCapped = function(s) return math.min(state.xp[skill(s, "GetXPCapped")] or 0, types.XP_AT_99) end,
    GetRunEnergy = function() return state.runEnergy end,
    GetWeight = function() return state.weight end,
    GetCombatLevel = function() return state.combatLevel end,
  })
end

return {
  install = function(game)
    ---@type FakePlayer
    local state = {
      available = false,
      coord = coords.new(0, 50, 50, 32, 32),
      levels = {},
      xp = {},
      boosts = {},
      defaultLevel = 1,
      runEnergy = 100,
      weight = 0,
      combatLevel = 3,
      trackingId = 1,
      displayName = "FakeName",
      routeEnd = coords.new(0, 50, 50, 32, 32),
    }
    game.expose("Player", newPlayer(state))
    game.player = state
  end,
}
