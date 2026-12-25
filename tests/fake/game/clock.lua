local core = require("tests/fake/game/core")

return {
  install = function(game)
    game.expose("GameState", core.enum("GameState", { "LOGIN", "LOADING", "GAME", "LOBBY", "LOGINSCREEN" }))

    game.state = "LOGIN"
    function game.setGameState(name)
      local old = game.state
      game.state = name
      game.player.available = name == "GAME"
      game.fire("GameStateChanged", { oldState = game.GameState[old], newState = game.GameState[name] })
    end

    game.logicTick = 0
    game.LOGIC_PER_SERVER_TICK = 30
    function game.tick(n)
      for _ = 1, n or 1 do
        for _ = 1, game.LOGIC_PER_SERVER_TICK do
          game.logicTick = game.logicTick + 1
          game.fire("Logic", { logicTick = game.logicTick })
        end
        game.fire("ServerLogic", {})
      end
    end
  end,
}
