local test = require("tests/harness")

-- one widget class and a plain value
local function library()
  local Widget = {}
  Widget.__index = Widget
  function Widget.new(options) return setmetatable({ onChange = options.onChange, label = "row" }, Widget) end
  return { Widget = Widget, VERSION = 3 }
end

test("release stubs the callbacks of widgets still alive", function(t)
  local Tracker = t.env.require("src/ui/widget_tracker")
  local lib = Tracker.wrap(library())
  local fired = false
  local widget = lib.Widget.new({ onChange = function() fired = true end })

  Tracker.release()
  t:expect(type(widget.onChange) == "function", "a released callback became nil")
  widget.onChange()
  t:expect(not fired, "the old callback still ran after release")
  t:expect(widget.label == "row", "release touched a field that isn't a function")
end)

test("the wrapped library passes everything else through", function(t)
  local Tracker = t.env.require("src/ui/widget_tracker")
  local original = library()
  local lib = Tracker.wrap(original)
  t:expect(lib.VERSION == 3, "a plain value didn't come through")
  t:expect(getmetatable(lib.Widget.new({})) == original.Widget, "a widget lost its class")
end)

test("the tracker doesn't keep a dropped widget alive", function(t)
  local Tracker = t.env.require("src/ui/widget_tracker")
  local lib = Tracker.wrap(library())
  local gone = setmetatable({}, { __mode = "v" })
  gone[1] = lib.Widget.new({ onChange = function() end })

  collectgarbage()
  collectgarbage()
  t:expect(gone[1] == nil, "the tracker held a widget nothing else did")
end)

test("release points our tooltip contexts' position at the origin", function(t)
  local Tracker = t.env.require("src/ui/widget_tracker")
  local Tooltip = {
    registerContext = function(collection, parent, position) return { collection = collection, position = position } end,
    getContext = function() return "kept" end,
  }
  local lib = Tracker.wrap({ Tooltip = Tooltip })
  local context = lib.Tooltip.registerContext("layer", "parent", function() return 40, 50 end)
  t:expect(select(1, context.position()) == 40, "the context lost its position before release")
  t:expect(lib.Tooltip.getContext() == "kept", "other tooltip functions didn't come through")

  Tracker.release()
  local x, y = context.position()
  t:expect(x == 0 and y == 0, "a released context should sit at the origin")
end)
