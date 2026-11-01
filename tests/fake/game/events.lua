local core = require("tests/fake/game/core")

---One event: subscribers by key, called in the order they subscribed.
local function newChannel()
  local order, fns = {}, {}

  local channel = core.object("event", {
    Subscribe = function(key, fn)
      if fns[key] == nil then order[#order + 1] = key end
      fns[key] = fn
    end,
    Unsubscribe = function(key)
      fns[key] = nil
      for i, k in ipairs(order) do
        if k == key then
          table.remove(order, i)
          break
        end
      end
    end,
  })

  local function fire(e)
    for _, key in ipairs({ table.unpack(order) }) do
      if fns[key] then fns[key](e) end
    end
  end

  return channel, fire, order
end

return {
  install = function(game)
    local channels = {}

    game.expose(
      "Event",
      core.cached(function(name)
        local channel, fire, order = newChannel()
        channels[name] = { fire = fire, order = order }
        return channel
      end)
    )

    function game.fire(name, e)
      if channels[name] then channels[name].fire(e) end
    end

    function game.subscribers()
      local left = {}
      for name, c in pairs(channels) do
        for _, key in ipairs(c.order) do
          left[#left + 1] = name .. ":" .. tostring(key)
        end
      end
      table.sort(left)
      return left
    end
  end,
}
