local core = require("tests/fake/game/core")
local vocab = require("tests/fake/vocab")

local function idTable(name)
  local v = vocab(name)
  if not v then error(("id.%s is not an id table: there is no vocab/%s.csv"):format(name, name), 3) end
  local ids = core.strict("id." .. name, function(key)
    local row = v.byName[key]
    return row and row.id
  end)
  -- pairs gives id, name, as in the game
  getmetatable(ids).__pairs = function()
    return function(_, key)
      local row
      key, row = next(v.byId, key)
      return key, row and row.name
    end, ids, nil
  end
  return ids
end

return {
  install = function(game) game.expose("id", core.cached(idTable)) end,
}
