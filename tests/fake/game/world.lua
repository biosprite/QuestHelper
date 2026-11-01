local coords = require("tests/fake/game/coords")
local core = require("tests/fake/game/core")

---Settings for the fake World, as t.world.
---@class FakeWorld
---@field region boolean # World.IsRegion
---@field members boolean # World.IsMembers

---@param state FakeWorld
local function newWorld(state)
  return core.object("World", {
    IsAvailable = function() return true end,
    IsMembers = function() return state.members end,
    IsRegion = function() return state.region end,
    GetRegionSourceForCoordGrid = function(c) return state.region and coords.new(c.level, 0, 0, 0, 0) or nil end,
    GetPing = function() return 10 end,
    GetRebootTimer = function() return 360 end,
    GetMapSquareBounds = function() return { x = 0, y = 0, width = 200, height = 200 } end,
    GetGroundHeight = function() return 0 end,
    RemoveRoof = {
      Add = function() end,
      Remove = function() end,
    },
  })
end

return {
  install = function(game)
    ---@type FakeWorld
    local state = { region = false, members = true }
    game.expose("World", newWorld(state))
    game.world = state
  end,
}
