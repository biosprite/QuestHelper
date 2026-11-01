return {
  install = function(game)
    game.logs = {}
    game.expose("log", function(message) game.logs[#game.logs + 1] = tostring(message) end)
    game.expose("formatStr", function(fmt, ...)
      local args, i = { ... }, 0
      return (tostring(fmt):gsub("{}", function()
        i = i + 1
        return tostring(args[i])
      end))
    end)
  end,
}
