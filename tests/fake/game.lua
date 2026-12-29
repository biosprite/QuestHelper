---The fake game env we give tests: one module per area in tests/fake/game/.
---A module exposes the globals the plugin sees with game.expose(name, value),
---and keeps state tests can change on game itself (game.player, game.world, ...).
---@class Game
local Game = {}

-- in dependency order: a module may use what the ones above it exposed
local MODULES = {
  "text",
  "ids",
  "enums",
  "vectors",
  "coords",
  "events",
  "vars",
  "config",
  "db",
  "player",
  "world",
  "lists",
  "ui",
  "clock",
  "inventory",
  "shapes",
  "hints",
}

---One fake game: the globals the plugin sees, plus state and drivers for tests.
---@class FakeGame
---@field GLOBALS string[] the names exposed to the plugin
---@field forbidden string[]  calls to functions the plugin must not use
---@field expose fun(name: string, value: any)
---@field logs string[] every log() line, in order
---@field saved table<string, any> the PersistentDB contents
---@field player FakePlayer
---@field world FakeWorld
---@field interfaces FakeInterfaces
---@field inventory FakeInventories opens, fills and closes inventories
---@field state "LOGIN"|"LOADING"|"GAME"|"LOBBY"|"LOGINSCREEN"
---@field logicTick integer
---@field LOGIC_PER_SERVER_TICK integer
---@field fire fun(event: string, e: table) calls the event's subscribers in subscription order
---@field subscribers fun(): string[] "Event:key" for everything still subscribed
---@field setVar fun(name: string, value: any) sets a VarPlayer and sends its VarTransmit
---@field setGameState fun(name: "LOGIN"|"LOADING"|"GAME"|"LOBBY"|"LOGINSCREEN")
---@field tick fun(n: integer?) n server ticks, each with LOGIC_PER_SERVER_TICK Logic ticks

---@return FakeGame
function Game.new()
  local game = { GLOBALS = {}, forbidden = {} }

  function game.expose(name, value)
    game[name] = value
    game.GLOBALS[#game.GLOBALS + 1] = name
  end

  for _, name in ipairs(MODULES) do
    require("tests/fake/game/" .. name).install(game)
  end

  return game
end

return Game
