local test = require("tests/harness")

test("minimap endpoint hints are cached, replaced and removed independently", function(t)
  local added, removed = {}, {}
  rawset(t.env, "HintList", {
    AddPolygon = function(args)
      local copy = {}
      for k, v in pairs(args) do copy[k] = v end
      added[#added + 1] = copy
      return true
    end,
    RemovePolygon = function(name) removed[#removed + 1] = name end,
  })
  local hints = t.env.require("src/render/native_hints").new()
  local coords = t.env.require("src/coords")
  local a, b = coords.worldPoint(100, 200, 0), coords.worldPoint(100, 216, 0)
  for _ = 1, 10 do
    hints:beginFrame()
    hints:minimapTile("current", a)
    hints:minimapTile("next", b)
    hints:endFrame()
  end
  t:expect(#added == 2 and #removed == 0, "unchanged endpoints were recreated")
  t:expect(added[1].drawOnMiniMap == true and added[1].drawOnWorldMap == false, "wrong map flags")
  t:expect(#added[1].polygon == 8 and added[1].polygon[5] == 1, "marker is not a tile square")
  hints:beginFrame()
  hints:minimapTile("current", b)
  hints:endFrame()
  t:expect(#added == 3 and #removed == 2, "old endpoint or obsolete preview was not removed")
  hints:beginFrame()
  hints:endFrame()
  t:expect(#removed == 3, "endpoint survived leaving the route")
end)

test("minimap endpoint hints tolerate clients without polygon support", function(t)
  rawset(t.env, "HintList", {})
  local hints = t.env.require("src/render/native_hints").new()
  hints:beginFrame()
  t:expect(hints:minimapTile("end", t.env.require("src/coords").worldPoint(100, 200, 0)) == false, "missing API was accepted")
  hints:endFrame()
end)


test("addRoute minimap endpoints require an explicit per-step opt-in", function(t)
  local DetailedStep = t.env.require("src/steps/detailed")
  local NpcStep = t.env.require("src/steps/npc")
  local LocStep = t.env.require("src/steps/loc")
  local coords = t.env.require("src/coords")
  local a, b = coords.worldPoint(100, 200, 0), coords.worldPoint(100, 216, 0)
  local steps = {
    DetailedStep:new({}, "Ordinary route"),
    NpcStep:new({}, "NPC route", 1),
    LocStep:new({}, "Object route", 1),
  }
  local markers, routes = 0, 0
  local overlay = {
    drawRoute = function() routes = routes + 1 end,
    drawMinimapTile = function(_, _, coord)
      markers = markers + 1
      t:expect(coord == b, "marker is not the route endpoint")
    end,
  }
  for _, step in ipairs(steps) do
    step:addRoute(a, b)
    step._drawnRoute = function(_, route) return { pts = route, guides = {} } end
    t:expect(step._routeEndsOnMinimap == false, "ordinary step enabled endpoints by default")
    step:_renderExtras(overlay)
  end
  t:expect(routes == 3 and markers == 0, "addRoute implicitly created minimap endpoints")
  steps[1]:showRouteEndsOnMinimap()
  for _, step in ipairs(steps) do step:_renderExtras(overlay) end
  t:expect(routes == 6 and markers == 1, "opt-in affected another step")
  local later = DetailedStep:new({}, "Another quest's route"):addRoute(a, b)
  later._drawnRoute = steps[1]._drawnRoute
  later:_renderExtras(overlay)
  t:expect(markers == 1, "opt-in leaked into a newly created step")
end)


test("multiple addRoute tables keep separate opt-in endpoints and preserve existing forms", function(t)
  local DetailedStep = t.env.require("src/steps/detailed")
  local coords = t.env.require("src/coords")
  local a, b, c, d = coords.worldPoint(100, 200, 0), coords.worldPoint(100, 216, 0), coords.worldPoint(104, 220, 0), coords.worldPoint(110, 224, 0)
  local first, second, third = { a, b }, { b, c }, { c, d }
  local step = DetailedStep:new({}, "Multiple routes")
  t:expect(step:addRoute(first, second, third) == step, "addRoute stopped being chainable")
  t:expect(#step.routes == 3, "multiple route tables were dropped or merged")
  first[2] = d
  t:expect(step.routes[1][2] == b, "route table was retained instead of copied")
  local markers, drawn = {}, {}
  step._drawnRoute = function(_, route) return { pts = route, guides = {} } end
  local overlay = {
    drawRoute = function(_, route) drawn[#drawn + 1] = route end,
    drawMinimapTile = function(_, key, coord) markers[key] = coord end,
  }
  step:_renderExtras(overlay)
  t:expect(#drawn == 3 and next(markers) == nil, "multiple tables implicitly enabled endpoint markers")
  step:showRouteEndsOnMinimap():_renderExtras(overlay)
  t:expect(markers["route-end:1"] == b and markers["route-end:2"] == c and markers["route-end:3"] == d, "separate route endpoints missing")
  local legacy = DetailedStep:new({}, "Existing forms")
  legacy:addRoute(a, b, true):addRoute({ a, b }, true):addRoute({ b, c }, false)
  t:expect(#legacy.routes == 3 and legacy.routes[1][1] == a and legacy.routes[1][2] == b, "legacy coordinates changed")
  t:expect(legacy.routes[1].pathArrows and legacy.routes[2].pathArrows and not legacy.routes[3].pathArrows, "single-route arrow flags changed")
  legacy:addRoute({ a, b }, { b, c }, true)
  t:expect(legacy.routes[4].pathArrows and legacy.routes[5].pathArrows, "trailing flag did not apply to each route")
  legacy:addPathGuide()
  t:expect(legacy.routes[5].guides ~= nil or legacy.routes[5].pathGuides ~= nil, "path guide missing from last route")
end)
