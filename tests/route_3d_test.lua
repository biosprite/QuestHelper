local test = require("tests/harness")

local function frame(ShapePool, overlay, fn)
  ShapePool.beginFrame()
  overlay:beginFrame(0.05)
  if fn then fn() end
  overlay:endFrame()
end

test("3D route ribbon and chevron shapes build valid double-sided geometry", function(t)
  local Shapes = t.env.require("src/render/shapes")

  local origin = { x = 1000, y = 100, z = 2000 }
  local strip = {
    { x = 1000, y = 100, z = 2000 },
    { x = 1512, y = 110, z = 2000 },
    { x = 1512, y = 120, z = 2512 },
  }
  local ribbon = Shapes.buildRouteRibbon({ strip }, origin, 30)
  t:expect(#ribbon.positions == 6, "expected 2 vertices per strip point, got " .. tostring(#ribbon.positions))
  t:expect(#ribbon.tris == 2 * 12, "expected 2 double-sided quads (24 indices), got " .. tostring(#ribbon.tris))
  t:expect(ribbon.positions[1].x == 0 and ribbon.positions[1].y == 0 and ribbon.positions[1].z == 30, "left edge should offset along +Z")
  t:expect(ribbon.positions[2].x == 0 and ribbon.positions[2].y == 0 and ribbon.positions[2].z == -30, "right edge should offset along -Z")
  -- 90-degree left turn (+X to +Z): miter offset is (-30, +30) on the left edge, (+30, -30) on the right.
  t:expect(
    math.abs(ribbon.positions[3].x - (512 - 30)) < 1e-6 and math.abs(ribbon.positions[3].z - 30) < 1e-6,
    "90-degree corner left miter mismatch"
  )

  local combined = Shapes.buildRouteRibbon(
    { strip },
    origin,
    30,
    { { x = 1000, y = 104, z = 2000, fwdX = 1, fwdY = 0.5, fwdZ = 0 } },
    -100,
    -20,
    120,
    130
  )
  t:expect(#combined.positions == 10, "expected ribbon (6) + chevron (4) vertices in one mesh, got " .. tostring(#combined.positions))
  t:expect(#combined.tris == 36, "expected ribbon (24) + chevron (12) indices in one mesh, got " .. tostring(#combined.tris))

  local chev = Shapes.buildChevrons({
    { x = 1000, y = 104, z = 2000, fwdX = 1, fwdY = 0.5, fwdZ = 0 },
  }, origin, -100, -20, 120, 130)
  t:expect(#chev.positions == 4, "expected 4 vertices per chevron")
  t:expect(#chev.tris == 12, "expected 2 double-sided tris per chevron")
  t:expect(chev.positions[1].x == 120 and chev.positions[1].y == 64 and chev.positions[1].z == 0, "chevron tip offset mismatch")
  t:expect(chev.positions[2].y == -46 and chev.positions[4].y == -46, "chevron wing slope pitch mismatch")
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
    frame(ShapePool, overlay, function() overlay:drawRoute(route, nil, true) end)
  end

  t:expect(t.shapes:alive() == 1, "expected single combined ribbon + chevron instance, got " .. tostring(t.shapes:alive()))
  t:expect(t.shapes.created == 1, "unchanged route should reuse instance, created=" .. tostring(t.shapes.created))

  local callsAfterWarmup = heightCalls
  frame(ShapePool, overlay, function() overlay:drawRoute(route, nil, true) end)
  t:expect(heightCalls == callsAfterWarmup, "cached 3D route should not re-query ground heights")

  -- Stopping drawRoute releases instances on endFrame
  frame(ShapePool, overlay)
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

  frame(ShapePool, overlay, function() overlay:drawRoute(route) end)

  t:expect(t.shapes:alive() == 1, "expected only ribbon instance without guides, got " .. tostring(t.shapes:alive()))
  overlay:clearHints()
  ShapePool.clear()
end)

test("incomplete 3D route re-samples when player changes level or 8x8 bucket", function(t)
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  local loaded = false
  local heightCalls = 0
  rawset(t.env.World, "GetGroundHeight", function(_, x)
    heightCalls = heightCalls + 1
    -- Middle tile unloaded until `loaded` becomes true
    if not loaded and x >= 105 * 512 then return 0, false end
    return 100, true
  end)

  local overlay = Overlay:new()
  overlay:setOrigin(Coords.worldPoint(100, 100, 0))
  local route = {
    Coords.worldPoint(100, 100, 0),
    Coords.worldPoint(102, 100, 0),
    Coords.worldPoint(106, 100, 0),
  }

  frame(ShapePool, overlay, function() overlay:drawRoute(route) end)
  local afterFirst = heightCalls

  -- Same 8x8 bucket and same level: stays cached
  overlay:setOrigin(Coords.worldPoint(101, 100, 0))
  frame(ShapePool, overlay, function() overlay:drawRoute(route) end)
  t:expect(heightCalls == afterFirst, "incomplete route should stay cached in same bucket and level")

  -- Same 8x8 bucket, different level: must invalidate incomplete cache
  loaded = true
  overlay:setOrigin(Coords.worldPoint(101, 100, 1))
  frame(ShapePool, overlay, function() overlay:drawRoute(route) end)
  t:expect(heightCalls > afterFirst, "incomplete route should re-sample after changing level")

  overlay:clearHints()
  ShapePool.clear()
end)

test("long leg crossing unloaded terrain renders loaded ribbon and chevrons", function(t)
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  -- Simulate a 108-tile leg (like Underground Pass) where only tiles within 48 tiles of player are loaded.
  local playerZ = 4722
  rawset(t.env.World, "GetGroundHeight", function(_, _, z)
    if math.abs(z / 512 - playerZ) > 48 then return 0, false end
    return 100, true
  end)

  local overlay = Overlay:new()
  overlay:setOrigin(Coords.worldPoint(2172, playerZ, 1))
  local route = { Coords.worldPoint(2172, 4722, 1), Coords.worldPoint(2171, 4614, 1) }

  -- From the north endpoint: south endpoint is 108 tiles away (unloaded), yet ribbon + chevrons still render.
  frame(ShapePool, overlay, function() overlay:drawRoute(route, nil, true) end)
  t:expect(t.shapes:alive() == 1, "expected combined route shape on partially loaded long leg, got " .. tostring(t.shapes:alive()))

  -- From the midpoint: BOTH endpoints are 54 tiles away (unloaded), yet loaded middle still renders ribbon + chevrons.
  playerZ = 4668
  overlay:setOrigin(Coords.worldPoint(2171, playerZ, 1))
  frame(ShapePool, overlay, function() overlay:drawRoute(route, nil, true) end)
  t:expect(
    t.shapes:alive() == 1,
    "expected combined route shape at midpoint with both endpoints unloaded, got " .. tostring(t.shapes:alive())
  )

  overlay:clearHints()
  ShapePool.clear()
end)

test("incomplete 3D route appears automatically without moving once new area finishes loading", function(t)
  local Settings = t.env.require("src/core/settings")
  local Overlay = t.env.require("src/render/overlay")
  local ShapePool = t.env.require("src/render/shape_pool")
  local Coords = t.env.require("src/coords")

  Settings.load()
  local loaded = false
  local heightCalls = 0
  rawset(t.env.World, "GetGroundHeight", function()
    heightCalls = heightCalls + 1
    if not loaded then return 0, false end
    return 100, true
  end)

  local overlay = Overlay:new()
  overlay:setOrigin(Coords.worldPoint(2336, 9794, 0))
  local route = { Coords.worldPoint(2336, 9794, 0), Coords.worldPoint(2336, 9803, 0) }

  -- First frame right after entering new area: terrain not ready yet
  frame(ShapePool, overlay, function() overlay:drawRoute(route, nil, true) end)
  t:expect(t.shapes:alive() == 0, "expected no shapes while terrain is unloaded")

  -- Terrain finishes loading while player stands completely still on the arrival tile
  loaded = true
  for _ = 1, 10 do
    frame(ShapePool, overlay, function() overlay:drawRoute(route, nil, true) end)
  end
  t:expect(t.shapes:alive() == 1, "route should appear automatically once terrain finishes loading")

  -- Once fully loaded, steady-state frames do zero height probes
  local settledCalls = heightCalls
  for _ = 1, 20 do
    frame(ShapePool, overlay, function() overlay:drawRoute(route, nil, true) end)
  end
  t:expect(heightCalls == settledCalls, "fully loaded route must not keep probing ground heights")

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

  frame(ShapePool, overlay, function() overlay:drawRoute(route, nil, true) end)

  t:expect(t.shapes:alive() == 0, "2d routeStyle should not allocate 3D shapes")
  overlay:destroy()
  ShapePool.clear()
end)
