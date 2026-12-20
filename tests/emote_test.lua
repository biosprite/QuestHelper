local test = require("tests/harness")

local function markFor(t, rec) return t.env.ui.Interfaces:GetComponent(rec.interfaceID, rec.staticID, 229, rec.dynamicID) end

test("emote finds buttons inside a dynamic layer", function(t)
  t.ui:open(
    1438,
    {
      {
        staticID = 12,
        dynamics = {
          { dynamics = { { dynamicID = 1, opConfig = { opNames = { "Bow" } }, x = 20, y = 40 } } },
        },
      },
    }
  )
  local step = t.env.require("src/steps/emote"):new({}, "Copy Bow", "Bow")
  step:markEmotes(0.5)
  local total, visible = t.ui:alive("Rectangle")
  t:expect(total == 1 and visible == 1, "nested button was not highlighted")
end)

for _, panel in ipairs({ { 590, 11 }, { 1438, 12 } }) do
  test("emote highlights and clears in interface " .. panel[1], function(t)
    local iface = t.ui:open(panel[1], {
      {
        staticID = panel[2],
        dynamics = {
          { opConfig = { opBaseName = "<col=ffffff>Curtsy</col>" }, x = 20, y = 40 },
          { opConfig = { opBaseName = "Cry" }, x = 60, y = 40 },
        },
      },
    })
    local step = t.env.require("src/steps/emote"):new({}, "Copy Curtsy", "Curtsy")
    step:markEmotes(0.5)
    step:markEmotes(0.5)
    local count = 0
    for _, rec in pairs(step._marks) do
      local mark = markFor(t, rec)
      count = count + 1
      t:expect(mark.x == 17 and mark.y == 37, "highlight missed the Curtsy button")
      t:expect(not mark.hidden, "highlight is hidden")
    end
    t:expect(count == 1, "expected one highlight")
    iface:GetComponent(panel[2])._dynamics[1].visibleGlobal = false
    step:markEmotes(0.5)
    for _, rec in pairs(step._marks) do
      local mark = markFor(t, rec)
      t:expect(mark.hidden, "hidden emote retained its highlight")
    end
    t.ui:close(panel[1])
    step:markEmotes(0.5)
  end)
end

test("emote survives layout rebuilds within the same logic tick", function(t)
  local walk = t.env.require("src/render/ifacewalk")
  walk.beginTick(1)
  local step = t.env.require("src/steps/emote"):new({}, "Copy Bow", "Bow")
  for i = 1, 20 do
    local iface =
      t.ui:open(590, { { staticID = 11, dynamics = {
        { opConfig = { opNames = { "Bow" } }, x = i * 10, y = 40 },
      } } })
    step:markEmotes(0.5)
    local rec = next(step._marks) and select(2, next(step._marks))
    local mark = rec and markFor(t, rec)
    t:expect(mark and mark.x == i * 10 - 3, "highlight was not recreated at the new layout position")
    local button = iface:GetComponent(11)._dynamics[1]
    t.ui:close(590)
    -- Simulate freed native handles: any subsequent access must fail the test.
    for _, dead in ipairs({ button, mark }) do
      for key in pairs(dead) do
        rawset(dead, key, nil)
      end
      setmetatable(dead, {
        __index = function() error("read of freed native component") end,
        __newindex = function() error("write to freed native component") end,
      })
    end
    step:clearRender()
  end
  step:shutDown()
end)

for _, names in ipairs({ { [0] = "Bow" }, { [3] = "Bow" }, { "Curtsy", "Bow" } }) do
  test("emote reads sparse or alternate button actions " .. tostring(next(names)), function(t)
    t.ui:open(590, { { staticID = 11, dynamics = {
      { opConfig = { opNames = names, numOpNames = 3 }, x = 20, y = 40 },
    } } })
    local step = t.env.require("src/steps/emote"):new({}, "Copy Bow", "Bow")
    -- Exercise the normal render entry point, rather than only markEmotes.
    step:render({ boxAlpha = 0.5, guideTo = function() end })
    local total, visible = t.ui:alive("Rectangle")
    t:expect(total == 1 and visible == 1, "render did not highlight the Bow action")
    step:clearRender()
    local _, afterClear = t.ui:alive("Rectangle")
    t:expect(afterClear == 0, "clearRender left the emote highlighted")
    step:render({ boxAlpha = 0.5, guideTo = function() end })
    t:expect(t.ui:created() == 1, "render recreated the highlight after clearing")
    step:shutDown()
    t:expect(t.ui:alive("Rectangle") == 0, "shutdown retained a rectangle")
  end)
end
