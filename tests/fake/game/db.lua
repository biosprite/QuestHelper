local core = require("tests/fake/game/core")

local KINDS = {
  String = function(v) return type(v) == "string" end,
  Bool = function(v) return type(v) == "boolean" end,
  Int = function(v) return math.type(v) == "integer" end,
  Float = function(v) return type(v) == "number" end,
  StructuredData = function(v) return type(v) == "table" end,
}

local function newDB(data)
  local kindOf = {}
  local fields = {
    Delete = function(_, key)
      data[key], kindOf[key] = nil, nil
    end,
  }

  for kind, valid in pairs(KINDS) do
    fields["Get" .. kind] = function(_, key)
      local stored = kindOf[key]
      if stored and stored ~= kind then error(("PersistentDB:Get%s(%q) but it was stored with Set%s"):format(kind, key, stored), 2) end
      return core.copy(data[key])
    end
    fields["Set" .. kind] = function(_, key, value)
      if not valid(value) then error(("PersistentDB:Set%s(%q) got a %s"):format(kind, key, math.type(value) or type(value)), 2) end
      data[key], kindOf[key] = core.copy(value), kind
    end
  end

  return core.object("PersistentDB", fields)
end

return {
  install = function(game)
    game.saved = {}
    game.expose("PersistentDB", newDB(game.saved))
  end,
}
