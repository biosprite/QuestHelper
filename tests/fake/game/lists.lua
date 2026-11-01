local core = require("tests/fake/game/core")

-- The ShapeList is implemented in ./tests/fake/game/shapes.lua

local function npcList()
  local fns = { Filter = function() return {} end }
  for _, by in ipairs({ "UID", "Name", "Distance", "Config", "ConfigID", "ParentConfig", "ParentConfigID" }) do
    fns["By" .. by] = function() return {} end
  end
  return core.object("NPCList", fns)
end

local function locList()
  local fns = { Filter = function() return {} end }
  for _, by in ipairs({ "Name", "Distance", "Config", "ConfigID", "ParentConfig", "ParentConfigID" }) do
    fns["By" .. by] = function() return {} end
  end
  return core.object("LocList", fns)
end

local function objStackList()
  local fns = { Filter = function() return {} end }
  for _, by in ipairs({ "Name", "Distance", "Config", "ConfigID" }) do
    fns["By" .. by] = function() return {} end
  end
  return core.object("ObjStackList", fns)
end

return {
  install = function(game)
    game.expose("ObjStackList", objStackList())
    game.expose("NPCList", npcList())
    game.expose("LocList", locList())
    game.expose("Inventory", core.lenient())
  end,
}
