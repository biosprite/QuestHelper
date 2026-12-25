local test = require("tests/harness")

local function markFor(t, rec) return t.env.ui.Interfaces:GetComponent(rec.interfaceID, rec.staticID, 229, rec.dynamicID) end

test("emote preserves a fixed destination and its requirements", function(t)
  local coord = t.env.require("src/coords").worldPoint(32, 34, 0)
  local req = t.env.require("src/requirements/requirement"):new("A light source")
  local step = t.env.require("src/steps/emote"):new({}, "Bow here", "Bow", coord, req)
  t:expect(step.coord == coord, "fixed destination was lost")
  t:expect(step.requirements[1] == req, "constructor requirement was lost")
  t:expect(not step._entityDestination, "coordinate target became an entity destination")
  step:shutDown()
end)

test("emote highlights its moving npc and the emote button together", function(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  t.player.coord = Coords.worldPoint(32, 34, 0)
  local npc = { isValid = true, uid = 7, coordGrid = t.player.coord, aabb = { width = 600, length = 600, maxY = 400 } }
  rawset(t.env.NPCList, "ByParentConfigID", function(id) return id == 1234 and { npc } or {} end)
  t.ui:open(590, { { staticID = 11, dynamics = { { opConfig = { opBaseName = "Goblin Bow" } } } } })
  local step = t.env.require("src/steps/emote"):new({}, "Bow near them", "Goblin Bow", 1234)
  local arrow
  local overlay = { boxAlpha = 1, origin = t.player.coord, guideTo = function() end, markTarget = function(_, at) arrow = at end }
  for frame = 1, 12 do
    local x = 32 * 512 + 256 + frame * 17
    npc.position = t.env.Vector3.new(x, 0, 34 * 512 + 256)
    npc.coordGrid = Coords.worldPoint(x // 512, 34, 0)
    step:render(overlay)
    t:expect(arrow and arrow.x == x, "NPC marker did not follow its live position")
  end
  local _, visible = t.ui:alive("Rectangle")
  t:expect(visible > 0, "emote button was not highlighted alongside the NPC")
  step:clearRender()
  step:shutDown()
  t:expect(t.ui:alive("Rectangle") == 0, "shutdown retained highlights")
end)

test("emote finds buttons inside a dynamic layer", function(t)
  t.ui:open(1438, {
    {
      staticID = 12,
      dynamics = {
        { dynamics = { { dynamicID = 1, opConfig = { opNames = { "Bow" } }, x = 20, y = 40 } } },
      },
    },
  })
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
