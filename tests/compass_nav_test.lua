local test = require("tests/harness")

local function frame(ShapePool, overlay, fn)
  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  if fn then fn() end
  overlay:endFrame()
end

test("compass ring and chevron shapes build valid double-sided geometry", function(t)
  local Shapes = t.env.require("src/render/shapes")

  local ring = Shapes.buildCompassRing(270, 325, 16, false)
  t:expect(#ring.positions == 32, "expected 2 vertices per ring segment")
  t:expect(#ring.tris == 16 * 12, "expected 2 double-sided tris per ring segment")

  local chev = Shapes.buildChevrons({ { x = 0, y = 0, z = 0, fwdX = 1, fwdZ = 0 } }, nil, 340, 430, 620, 190)
  t:expect(#chev.positions == 4, "expected 4 vertices for directional chevron")
  t:expect(#chev.tris == 12, "expected 2 double-sided tris for chevron")
  t:expect(chev.positions[1].x == 620 and chev.positions[1].z == 0, "chevron tip does not point along +X")
end)

test("3D ground ring pointer renders, reuses shapes across frames, and cleans up", function(t)
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  t:expect(Settings.get("pointerStyle") == "ring", "pointerStyle should default to ring")

  t.player.available = true
  t.player.coord = Coords.worldPoint(100, 100, 0)
  local overlay = Overlay:new()
  overlay:setOrigin(t.player.coord)
  local target = { coord = Coords.worldPoint(120, 100, 0) }

  for _ = 1, 5 do
    frame(ShapePool, overlay, function() overlay:drawNavigationPointer(target) end)
  end

  local instances = t.shapes:alive()
  t:expect(instances == 2, "expected ring + chevron shape instances, got " .. tostring(instances))
  t:expect(t.shapes.created == 2, "unchanged ring/chevron should reuse instances, created=" .. tostring(t.shapes.created))

  -- Moving within 5 tiles releases the shapes
  t.player.coord = Coords.worldPoint(118, 100, 0)
  overlay:setOrigin(t.player.coord)
  frame(ShapePool, overlay, function() overlay:drawNavigationPointer(target) end)

  overlay:clearHints()
  ShapePool.clear()
  t:expect(t.shapes:alive() == 0, "shapes were not cleaned up")
end)

test("2d pointerStyle does not create 3D shape instances", function(t)
  rawset(t.env, "ScreenConvert", { CoordFineToScreen = function() return nil end })
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  Settings.set("pointerStyle", "2d")

  t.player.available = true
  t.player.coord = Coords.worldPoint(100, 100, 0)
  local overlay = Overlay:new()
  overlay:setOrigin(t.player.coord)
  local target = { coord = Coords.worldPoint(120, 100, 0) }

  frame(ShapePool, overlay, function() overlay:drawNavigationPointer(target) end)

  t:expect(t.shapes:alive() == 0, "classic mode should not allocate 3D shapes")
  overlay:destroy()
  ShapePool.clear()
end)

test("3D pointer suppresses edge arrows and shows distance label beside chevron", function(t)
  rawset(t.env, "HintList", {})
  rawset(t.env, "ScreenConvert", {
    CoordFineToScreen = function() return { x = 400, y = 300 } end,
  })
  rawset(t.env, "Camera", {
    IsAvailable = function() return true end,
    GetPosition = function() return t.env.Vector3.new(0, 500, 0) end,
    GetFocusPosition = function() return t.env.Vector3.new(0, 0, 500) end,
  })
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  t.player.available = true
  t.player.coord = Coords.worldPoint(100, 100, 0)

  local overlay = Overlay:new()
  overlay:setOrigin(t.player.coord)
  overlay.layer = true -- pretend layer is built
  overlay.gameAreaW, overlay.gameAreaH = 1280, 720
  local fakeLabel = {
    hidden = true,
    content = "",
    SetPos = function(self, x, y)
      self.x, self.y = x, y
    end,
  }
  overlay.navLabel = fakeLabel
  local edgeCalls = 0
  overlay.farTargetEdge = function() return 100, 100, 0 end
  overlay.drawEdgeArrow = function()
    edgeCalls = edgeCalls + 1
    return true
  end

  -- Far target (> 50 tiles) in ring mode: edge arrow suppressed, nav distance label shown
  local farTarget = Coords.worldPoint(180, 100, 1)
  frame(ShapePool, overlay, function()
    overlay:markTarget(farTarget:ToCoordFine(true))
    overlay:drawNavigationPointer({ coord = farTarget })
  end)

  t:expect(edgeCalls == 0, "edge arrow should be suppressed while 3D pointer is active")
  t:expect(not fakeLabel.hidden, "nav distance label should be visible")
  t:expect(fakeLabel.content == "<col=00FFFF>80 tiles</col>", "unexpected nav label: " .. tostring(fakeLabel.content))

  -- In 2d mode, edge arrow is drawn again
  Settings.set("pointerStyle", "2d")
  frame(ShapePool, overlay, function() overlay:markTarget(farTarget:ToCoordFine(true)) end)
  t:expect(edgeCalls == 1, "edge arrow should be shown in 2d pointerStyle")

  overlay:clearHints()
  ShapePool.clear()
end)

test("due-west chevron heading wraps cleanly without rebuilding and sync moves shapes", function(t)
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  t.player.available = true
  t.player.coord = Coords.worldPoint(200, 100, 0)
  local overlay = Overlay:new()
  overlay:setOrigin(t.player.coord)

  -- Slightly north-of-west, then slightly south-of-west (crossing the +/-pi atan seam).
  local westNorth = { coord = Coords.worldPoint(100, 101, 0) }
  local westSouth = { coord = Coords.worldPoint(100, 99, 0) }
  local setDataCalls = 0
  frame(ShapePool, overlay, function() overlay:drawNavigationPointer(westNorth) end)

  -- Wrap SetShapeData on all active instances to verify no rebuild across the seam.
  for _, inst in ipairs(t.env.ShapeList.GetAllInstances()) do
    local orig = inst.SetShapeData
    inst.SetShapeData = function(self, data)
      setDataCalls = setDataCalls + 1
      return orig(self, data)
    end
  end

  -- 1 tile N vs 1 tile S at 100 tiles W is ~0.57 deg either side of due West, well inside one 1.5 deg bucket.
  frame(ShapePool, overlay, function() overlay:drawNavigationPointer(westSouth) end)
  t:expect(setDataCalls == 0, "crossing due-west seam should not rebuild chevron, got " .. tostring(setDataCalls))

  -- Event.Draw sync shifts shape translations to live player coordinates.
  t.player.coord = Coords.worldPoint(202, 100, 0)
  overlay:syncNavigation()
  for _, inst in ipairs(t.env.ShapeList.GetAllInstances()) do
    t:expect(inst.translation.x == 202 * 512 + 256, "syncNavigation did not update translation.x")
  end

  overlay:clearHints()
  ShapePool.clear()
end)

test("compass ground height caches while stationary and updates when moving", function(t)
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  local heightCalls, groundY, available = 0, 120, false
  rawset(t.env.World, "GetGroundHeight", function()
    heightCalls = heightCalls + 1
    return groundY, available
  end)

  t.player.available = true
  t.player.coord = Coords.worldPoint(100, 100, 0)
  local overlay = Overlay:new()
  overlay:setOrigin(t.player.coord)
  local target = { coord = Coords.worldPoint(120, 100, 0) }

  -- Unloaded height must fall back to pos.y (0) and must not be cached
  frame(ShapePool, overlay, function() overlay:drawNavigationPointer(target) end)
  for _, inst in ipairs(t.env.ShapeList.GetAllInstances()) do
    t:expect(inst.translation.y == 0, "unloaded GetGroundHeight should fall back to pos.y, got " .. tostring(inst.translation.y))
  end
  available = true
  frame(ShapePool, overlay, function() overlay:drawNavigationPointer(target) end)
  for _, inst in ipairs(t.env.ShapeList.GetAllInstances()) do
    t:expect(inst.translation.y == 120, "loaded GetGroundHeight should update translation.y, got " .. tostring(inst.translation.y))
  end
  local callsAfterLoaded = heightCalls

  -- Repeated draw + sync frames at the same position make zero extra GetGroundHeight calls
  for _ = 1, 5 do
    overlay:syncNavigation()
    frame(ShapePool, overlay, function() overlay:drawNavigationPointer(target) end)
  end
  t:expect(
    heightCalls == callsAfterLoaded,
    "stationary compass should cache ground height, extra calls=" .. tostring(heightCalls - callsAfterLoaded)
  )

  -- Moving queries the new ground height
  groundY = 240
  t.player.coord = Coords.worldPoint(101, 100, 0)
  overlay:syncNavigation()
  t:expect(heightCalls == callsAfterLoaded + 1, "moving compass should re-query ground height")
  for _, inst in ipairs(t.env.ShapeList.GetAllInstances()) do
    t:expect(inst.translation.y == 240, "syncNavigation did not update translation.y")
  end

  overlay:clearHints()
  ShapePool.clear()
end)

test("Overlay:destroy does not touch navLabel after destroying its parent layer", function(t)
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")

  local destroyed = false
  local touchedAfterDestroy = false
  local overlay = Overlay:new()
  overlay.layer = { Destroy = function() destroyed = true end }
  overlay.navLabel = setmetatable({}, {
    __newindex = function()
      if destroyed then touchedAfterDestroy = true end
    end,
  })

  overlay:destroy()
  ShapePool.clear()
  t:expect(destroyed, "layer should have been destroyed")
  t:expect(not touchedAfterDestroy, "navLabel must not be mutated after layer:Destroy()")
end)
