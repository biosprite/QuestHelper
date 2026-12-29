local core = require("tests/fake/game/core")

---Add, Has and Remove for one kind of hint, kept by name
---@param required string[]
local function hintKind(required)
  local shown = {}
  local function add(args)
    for _, key in ipairs(required) do
      if args[key] == nil then return false end
    end
    shown[args.name] = true
    return true
  end
  local function has(name) return shown[name] == true end
  local function remove(name)
    local was = has(name)
    shown[name] = nil
    return was
  end
  return add, has, remove
end

return {
  install = function(game)
    local fns = {}
    fns.AddArrow, fns.HasArrow, fns.RemoveArrow = hintKind({ "name" })
    fns.AddPolygon, fns.HasPolygon, fns.RemovePolygon = hintKind({ "name", "coordGrid", "polygon" })
    fns.AddTrail, fns.HasTrail, fns.RemoveTrail = hintKind({ "name", "level", "route", "modelID" })
    game.expose("HintList", core.object("HintList", fns))
  end,
}
