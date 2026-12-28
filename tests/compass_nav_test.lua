local test = require("tests/harness")

test("compass ring and chevron shapes build valid double-sided geometry", function(t)
  local Shapes = t.env.require("src/render/shapes")

  local ring = Shapes.buildCompassRing(270, 325, 16, false)
  t:expect(#ring.positions == 32, "expected 2 vertices per ring segment")
  t:expect(#ring.tris == 16 * 12, "expected 2 double-sided tris per ring segment")

  local chev = Shapes.buildCompassChevron(1, 0, 340, 430, 620, 190)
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
    ShapePool.beginFrame()
    overlay:beginFrame(0.05)
    overlay:drawNavigationPointer(target)
    overlay:endFrame()
  end

  local instances = t.shapes:alive()
  t:expect(instances == 2, "expected ring + chevron shape instances, got " .. tostring(instances))
  t:expect(t.shapes.created == 2, "unchanged ring/chevron should reuse instances, created=" .. tostring(t.shapes.created))

  -- Moving within 5 tiles releases the shapes
  t.player.coord = Coords.worldPoint(118, 100, 0)
  overlay:setOrigin(t.player.coord)
  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  overlay:drawNavigationPointer(target)
  overlay:endFrame()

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

  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  overlay:drawNavigationPointer(target)
  overlay:endFrame()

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
  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  overlay:markTarget(farTarget:ToCoordFine(true))
  overlay:drawNavigationPointer({ coord = farTarget })
  overlay:endFrame()

  t:expect(edgeCalls == 0, "edge arrow should be suppressed while 3D pointer is active")
  t:expect(not fakeLabel.hidden, "nav distance label should be visible")
  t:expect(fakeLabel.content == "<col=00FFFF>80 tiles</col>", "unexpected nav label: " .. tostring(fakeLabel.content))

  -- In 2d mode, edge arrow is drawn again
  Settings.set("pointerStyle", "2d")
  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  overlay:markTarget(farTarget:ToCoordFine(true))
  overlay:endFrame()
  t:expect(edgeCalls == 1, "edge arrow should be shown in 2d pointerStyle")

  overlay:clearHints()
  ShapePool.clear()
end)
