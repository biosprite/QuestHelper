---Work shared out over drawn frames
local test = require("tests/harness")

local NPC_ID = 1234

---A drawn frame and the ticks after it
---@param t TestContext
---@param ticks integer
local function frame(t, ticks)
  t.game.fire("Draw", { timeDeltaSecs = ticks * 0.02 })
  for _ = 1, ticks do
    t.game.logicTick = t.game.logicTick + 1
    t.game.fire("Logic", { logicTick = t.game.logicTick })
  end
end

---Starts Cook's Assistant, with every redraw's dt kept
---@param t TestContext
---@return number[] draws
---@return table q
local function watchDraws(t)
  t:restore("Cook's Assistant")
  t:boot()
  t:login()
  local Overlay, draws = t.env.require("src/render/overlay"), {}
  local beginFrame = Overlay.beginFrame
  Overlay.beginFrame = function(self, dt)
    if dt > 0 then draws[#draws + 1] = dt end
    return beginFrame(self, dt)
  end
  return draws, t:quest("quests/cooks-assistant/cooks-assistant")
end

test("a frame is drawn for once, however many ticks it ran", function(t)
  local draws = watchDraws(t)
  frame(t, 1)
  local before, ticks = #draws, 0
  for i = 1, 12 do
    frame(t, i % 5)
    ticks = ticks + i % 5
  end
  -- two of the twelve ran no tick
  t:expect(#draws - before == 10, ("%d redraws for 10 frames with ticks"):format(#draws - before))
  local seconds = 0
  for i = before + 1, #draws do
    seconds = seconds + draws[i]
  end
  t:expect(math.abs(seconds - ticks * 0.02) < 0.1, ("%.2f s animated in %.2f s"):format(seconds, ticks * 0.02))
end)

test("a client that draws nothing still gets its guidance", function(t)
  local draws = watchDraws(t)
  frame(t, 1)
  local before = #draws
  frame(t, 160)
  t:expect(#draws - before >= 3, ("%d redraws in 160 ticks"):format(#draws - before))
end)

test("an item count is right after one slow frame", function(t)
  local _, q = watchDraws(t)
  local item
  for _, r in ipairs(q:getAllRequirements()) do
    item = item or r:asItem()
  end
  for _ = 1, 5 do
    frame(t, 4)
  end
  for held = 1, 3 do
    t.game.inventory:give("INV", item.ids[1], 1)
    frame(t, 4)
    t:expect(item:inventoryCount() == held, ("%s counted with %d held"):format(tostring(item:inventoryCount()), held))
  end
end)

test("many npcs are outlined a few a frame, and the shapes are used again", function(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local ShapePool = t.env.require("src/render/shape_pool")
  local NpcStep = t.env.require("src/steps/npc")
  t.player.coord = Coords.worldPoint(32, 34, 0)
  local npcs = {}
  for i = 1, 20 do
    npcs[i] = {
      isValid = true,
      uid = i,
      coordGrid = Coords.worldPoint(32 + i, 34, 0),
      position = t.env.Vector3.new((32 + i) * 512 + 256, 0, 34 * 512 + 256),
      aabb = { width = 600, length = 600, maxY = 400 },
    }
  end
  rawset(t.env.NPCList, "ByParentConfigID", function() return npcs end)
  local overlay = { boxAlpha = 1, origin = t.player.coord, guideTo = function() end, markTarget = function() end }

  local function visible()
    local n = 0
    for _, shape in pairs(t.shapes._instances) do
      if shape.visible then n = n + 1 end
    end
    return n
  end
  local function render(step)
    ShapePool.beginFrame()
    step:render(overlay)
  end

  local first = NpcStep:new({}, "Follow them.", NPC_ID):setAllowMultipleHighlights()
  local made = t.shapes.created
  for i = 1, 12 do
    local before = t.shapes.created
    render(first)
    t:expect(t.shapes.created - before <= 4, ("%d shapes made in frame %d"):format(t.shapes.created - before, i))
    if i == 1 then
      local nearest = npcs[1].position.x - 300
      for name, shape in pairs(t.shapes._instances) do
        t:expect(shape.translation.x <= nearest + 512, name .. " was drawn before the nearest npcs")
      end
    end
  end
  t:expect(visible() == 40, ("%d of 40 outlines and fills drawn"):format(visible()))
  t:expect(t.shapes.created - made == 40, ("%d shapes made for 40"):format(t.shapes.created - made))

  first:shutDown()
  t:expect(visible() == 0, "the old step's shapes were still drawn")
  local second = NpcStep:new({}, "Follow them again.", NPC_ID):setAllowMultipleHighlights()
  for _ = 1, 3 do
    render(second)
  end
  t:expect(t.shapes.created - made == 40, "the next step made new shapes with old ones idle")
  t:expect(visible() == 12, ("%d shapes drawn after three frames"):format(visible()))

  second:shutDown()
  for _ = 1, 30 do
    ShapePool.beginFrame()
  end
  t:expect(#t.shapes:leftovers() == 0, ("%d idle shapes were kept"):format(#t.shapes:leftovers()))
end)

test("a zone's shape is used again for the next zone, and goes with the plugin", function(t)
  t:boot()
  t:login()
  local EntitySet = t.env.require("src/render/entity_set")
  local Shapes = t.env.require("src/render/shapes")
  local zones, at = EntitySet.new(), t.env.CoordFine.new(0, 512, 0, 512)
  local function draw(key)
    zones:beginFrame()
    if key then zones:update(key, Shapes.buildTileEntityShape(2, 3), at, 0xFFFFFFFF) end
    zones:endFrame()
    local n = 0
    for _, shape in pairs(t.shapes._entities) do
      if shape.visible then n = n + 1 end
    end
    return n
  end
  local made = t.shapes.created
  t:expect(draw("a") == 1, "the zone was not drawn")
  t:expect(draw(nil) == 0, "the zone stayed after it was let go")
  t:expect(draw("b") == 1, "the next zone was not drawn")
  t:expect(t.shapes.created - made == 1, ("%d shapes made for two zones in turn"):format(t.shapes.created - made))
  draw(nil)
  t:shutdown()
  t:expectNoShapesLeft()
  t:expectNothingSubscribed()
end)

test:run()
