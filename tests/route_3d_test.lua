local test = require("tests/harness")

test("3D route ribbon and chevron shapes build valid double-sided geometry", function(t)
  local Shapes = t.env.require("src/render/shapes")

  local origin = { x = 1000, y = 100, z = 2000 }
  local strip = {
    { x = 1000, y = 100, z = 2000 },
    { x = 1512, y = 110, z = 2000 },
    { x = 2024, y = 120, z = 2000 },
  }
  local ribbon = Shapes.buildRouteRibbon({ strip }, origin, 30)
  t:expect(#ribbon.positions == 6, "expected 2 vertices per strip point, got " .. tostring(#ribbon.positions))
  t:expect(#ribbon.tris == 2 * 12, "expected 2 double-sided quads (24 indices), got " .. tostring(#ribbon.tris))
  t:expect(ribbon.positions[1].x == 0 and ribbon.positions[1].y == 0 and ribbon.positions[1].z == 30, "left edge should offset along +Z")
  t:expect(ribbon.positions[2].x == 0 and ribbon.positions[2].y == 0 and ribbon.positions[2].z == -30, "right edge should offset along -Z")

  local chev = Shapes.buildRouteChevrons({
    { x = 1000, y = 104, z = 2000, fwdX = 1, fwdZ = 0 },
  }, origin, -100, -20, 120, 130)
  t:expect(#chev.positions == 4, "expected 4 vertices per chevron")
  t:expect(#chev.tris == 12, "expected 2 double-sided tris per chevron")
  t:expect(chev.positions[1].x == 120 and chev.positions[1].y == 4 and chev.positions[1].z == 0, "chevron tip offset mismatch")
end)

test("3D ground route renders ribbon and chevrons, reuses shapes across frames, and cleans up", function(t)
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  t:expect(Settings.get("routeStyle") == "3d", "routeStyle should default to 3d")
  t:expect(Settings.get("routeColour") == 0x00FFFFFF, "routeColour should default to cyan")

  local heightCalls = 0
  rawset(t.env.World, "GetGroundHeight", function()
    heightCalls = heightCalls + 1
    return 120, true
  end)

  local overlay = Overlay:new()
  overlay:setOrigin(Coords.worldPoint(100, 100, 0))
  local route = {
    Coords.worldPoint(100, 100, 0),
    Coords.worldPoint(106, 100, 0),
    Coords.worldPoint(106, 106, 0),
  }

  for _ = 1, 5 do
    ShapePool.beginFrame()
    overlay:beginFrame(0.05)
    overlay:drawRoute(route, nil, true)
    overlay:endFrame()
  end

  t:expect(t.shapes:alive() == 2, "expected ribbon + chevron instances, got " .. tostring(t.shapes:alive()))
  t:expect(t.shapes.created == 2, "unchanged route should reuse instances, created=" .. tostring(t.shapes.created))

  local callsAfterWarmup = heightCalls
  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  overlay:drawRoute(route, nil, true)
  overlay:endFrame()
  t:expect(heightCalls == callsAfterWarmup, "cached 3D route should not re-query ground heights")

  -- Stopping drawRoute releases instances on endFrame
  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  overlay:endFrame()
  overlay:clearHints()
  ShapePool.clear()
  t:expect(t.shapes:alive() == 0, "route shapes were not cleaned up")
end)

test("3D ground route without guides allocates only the ribbon instance", function(t)
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  local overlay = Overlay:new()
  overlay:setOrigin(Coords.worldPoint(100, 100, 0))
  local route = { Coords.worldPoint(100, 100, 0), Coords.worldPoint(105, 100, 0) }

  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  overlay:drawRoute(route)
  overlay:endFrame()

  t:expect(t.shapes:alive() == 1, "expected only ribbon instance without guides, got " .. tostring(t.shapes:alive()))
  overlay:clearHints()
  ShapePool.clear()
end)

test("2d routeStyle does not create 3D shape instances", function(t)
  rawset(t.env, "ScreenConvert", { CoordGridToScreen = function() return nil end })
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  Settings.set("routeStyle", "2d")

  local overlay = Overlay:new()
  overlay:setOrigin(Coords.worldPoint(100, 100, 0))
  local route = { Coords.worldPoint(100, 100, 0), Coords.worldPoint(108, 100, 0) }

  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  overlay:drawRoute(route, nil, true)
  overlay:endFrame()

  t:expect(t.shapes:alive() == 0, "2d routeStyle should not allocate 3D shapes")
  overlay:destroy()
  ShapePool.clear()
end)
