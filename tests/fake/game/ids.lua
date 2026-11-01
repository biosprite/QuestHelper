local core = require("tests/fake/game/core")
local vocab = require("tests/fake/vocab")

local function idTable(name)
  local v = vocab(name)
  if not v then error(("id.%s is not an id table: there is no vocab/%s.csv"):format(name, name), 3) end
  return core.strict("id." .. name, function(key)
    local row = v.byName[key]
    return row and row.id
  end)
end

return {
  install = function(game) game.expose("id", core.cached(idTable)) end,
}
