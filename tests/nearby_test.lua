local test = require("tests/harness")

local FIRE, DOOR = 100, 101

---A scene of locs, each read only in its own frame
---@param t TestContext
---@return table nearby
---@return table scene
local function scene(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local Requirement = t.env.require("src/requirements/requirement")
  local s = { searches = 0, locs = {}, Coords = Coords }
  local handed = {}
  function s.frame(n)
    for _ = 1, n or 1 do
      for _, live in ipairs(handed) do
        live.on = false
      end
      handed = {}
      Requirement.beginTick()
    end
  end
  function s.put(locId, x, z, level)
    local loc =
      { configID = locId, parentConfigID = locId, isHidden = false, isValid = true, coordGrid = Coords.worldPoint(x, z, level or 0) }
    s.locs[#s.locs + 1] = loc
    return loc
  end
  rawset(t.env.LocList, "ByConfigID", function(locId)
    s.searches = s.searches + 1
    local out = {}
    for _, l in ipairs(s.locs) do
      if l.configID == locId then
        local live = { on = true }
        handed[#handed + 1] = live
        out[#out + 1] = setmetatable({}, {
          __index = function(_, k)
            if not live.on then error("a loc from an earlier frame was read") end
            return l[k]
          end,
        })
      end
    end
    return out
  end)
  t.player.coord = Coords.worldPoint(32, 32, 0)
  s.frame()
  return t.env.require("src/game/nearby"), s
end

test("everyone asking shares one search, and it is made again soon", function(t)
  local Nearby, s = scene(t)
  local fire = s.put(FIRE, 30, 30)
  local first = Nearby.locs(FIRE)
  for _ = 1, 10 do
    t:expect(Nearby.locs(FIRE) == first, "the same answer came as another list")
  end
  t:expect(s.searches == 1, ("%d searches for 11 questions"):format(s.searches))
  t:expect(#first == 1 and first[1].x == 30 and first[1].z == 30, "the fire was not where it stands")

  s.frame(60)
  Nearby.locs(FIRE)
  s.searches = 0
  for _ = 1, 50 do
    s.frame()
    Nearby.locs(FIRE)
    Nearby.locs({ FIRE })
  end
  t:expect(s.searches == 10, ("%d searches in 50 frames"):format(s.searches))
  t:expect(Nearby.locs(FIRE) == first, "a list was made again though nothing moved")

  fire.isHidden = true
  s.frame(5)
  t:expect(#Nearby.locs(FIRE) == 0, "a fire that went out was still seen")
  t:expect(first[1].x == 30, "a kept answer changed")
end)

test("many ids take turns, and none waits longer than ten frames", function(t)
  local Nearby, s = scene(t)
  local ids = {}
  for i = 1, 24 do
    ids[i] = 200 + i
    s.put(ids[i], 30, 30)
  end
  t:expect(#Nearby.locs(ids) == 24, "the first answer left some out")
  local most = 0
  for i = 1, 60 do
    s.frame()
    s.searches = 0
    Nearby.locs(ids)
    if i > 20 then most = math.max(most, s.searches) end
  end
  t:expect(most <= 8, ("%d searches in one frame"):format(most))

  for _, loc in ipairs(s.locs) do
    loc.isHidden = true
  end
  for _ = 1, 10 do
    s.frame()
    Nearby.locs(ids)
  end
  t:expect(#Nearby.locs(ids) == 0, ("%d of 24 were still seen after ten frames"):format(#Nearby.locs(ids)))
end)

test("something changing its id is always seen once", function(t)
  local Nearby, s = scene(t)
  local ids = { 201, 202, 203, 204, 205, 206 }
  local lamp = s.put(201, 30, 30)
  for _, locId in ipairs({ 301, 302, 303, 304 }) do
    s.put(locId, 31, 31)
  end
  for i = 1, 120 do
    s.frame()
    lamp.configID = ids[i // 7 % 6 + 1]
    -- others asking first, so the frame is busy
    for locId = 301, 304 do
      Nearby.locs(locId)
    end
    t:expect(#Nearby.locs(ids) == 1, ("frame %d: seen %d times"):format(i, #Nearby.locs(ids)))
  end
end)

test("hidden locs come when asked for", function(t)
  local Nearby, s = scene(t)
  s.put(DOOR, 30, 30).isHidden = true
  t:expect(#Nearby.locs(DOOR) == 0, "a hidden door was seen")
  t:expect(#Nearby.locs(DOOR, { hidden = true }) == 1, "the hidden door was missed")
end)

test("a new world is searched at once", function(t)
  local Nearby, s = scene(t)
  s.put(FIRE, 30, 30)
  Nearby.locs(FIRE)
  s.locs = {}
  t.env.require("src/game/regionmap").invalidate()
  t:expect(#Nearby.locs(FIRE) == 0, "the old world's fire was still seen")
end)

test("a range is a square round the player or a given tile", function(t)
  local Nearby, s = scene(t)
  s.put(DOOR, 30, 30)
  s.put(DOOR, 50, 50)
  t:expect(#Nearby.locs(DOOR) == 2, "without a range the far door was left out")
  t:expect(#Nearby.locs(DOOR, { range = 2 }) == 1, "two tiles across and down was out of range 2")
  t:expect(#Nearby.locs(DOOR, { range = 1 }) == 0, "range 1 reached two tiles")
  local far = Nearby.locs(DOOR, { range = 1, from = s.Coords.worldPoint(51, 49, 0) })
  t:expect(#far == 1 and far[1].x == 50, "the range was not measured from the given tile")
end)

test("a spot is compared with a tile as the quest writes it", function(t)
  local Nearby, s = scene(t)
  t.world.region = true
  -- instance tile 6432,6434 maps back to 32,34
  t.player.coord = t.env.CoordGrid.new(0, 100, 100, 32, 34)
  s.put(DOOR, 6432, 6434)
  local door = Nearby.locs(DOOR)[1]
  t:expect(door.x == 6432, "the door's live tile was changed")
  local tile = Nearby.written(door)
  t:expect(tile and tile.x == 32 and tile.z == 34, "its written tile is " .. tostring(tile))
  t:expect(Nearby.isAt(door, s.Coords.worldPoint(32, 34, 0)), "it was not at its written tile")
  t:expect(not Nearby.isAt(door, s.Coords.worldPoint(33, 34, 0)), "it was at the tile beside it")
  t:expect(not Nearby.isAt(door, s.Coords.worldPoint(32, 34, 1)), "it was at the tile a floor up")
end)

test("npcs come by parent, own id or name, and items by id", function(t)
  local Nearby, s = scene(t)
  local asked = {}
  local function answer(list, method)
    rawset(t.env[list], method, function(key)
      asked[#asked + 1] = method .. " " .. tostring(key)
      return { { isValid = true, uid = 7, configID = 5, coordGrid = s.Coords.worldPoint(31, 32, 0) } }
    end)
  end
  answer("NPCList", "ByParentConfigID")
  answer("NPCList", "ByConfigID")
  answer("NPCList", "ByName")
  answer("ObjStackList", "ByConfigID")
  local npc = Nearby.npcs(4)[1]
  t:expect(npc.uid == 7 and npc.id == 5, "the npc lost its uid or its own id")
  Nearby.npcs(4, { exact = true })
  Nearby.npcsNamed("Nora T. Hagg")
  t:expect(Nearby.piles(9)[1].id == 9, "an item did not keep the id asked for")
  local want = "ByParentConfigID 4, ByConfigID 4, ByName Nora T. Hagg, ByConfigID 9"
  t:expect(table.concat(asked, ", ") == want, "asked " .. table.concat(asked, ", "))
end)

test("the ground under marked tiles is remembered, and read again in time", function(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local Requirement = t.env.require("src/requirements/requirement")
  local reads, ground, loaded = 0, 100, false
  rawset(t.env.World, "GetGroundHeight", function()
    reads = reads + 1
    return loaded and ground or 0, loaded
  end)
  t.player.coord = Coords.worldPoint(32, 32, 0)
  local step = t.env.require("src/steps/detailed"):new({}, "Stand there.")
  for i = 1, 20 do
    step:addTileMarkers(Coords.worldPoint(30 + i, 34, 0))
  end
  local overlay = { boxAlpha = 1, origin = t.player.coord, guideTo = function() end, markTarget = function() end }
  local ShapePool = t.env.require("src/render/shape_pool")
  local function frames(n)
    for _ = 1, n do
      Requirement.beginTick()
      ShapePool.beginFrame()
      step:render(overlay)
    end
  end
  local function heights()
    local seen = {}
    for _, shape in pairs(t.shapes._instances) do
      if shape.visible then seen[shape.translation.y] = (seen[shape.translation.y] or 0) + 1 end
    end
    return seen
  end
  frames(2)
  loaded = true
  frames(40)
  t:expect(heights()[178] == 40, "the marks stayed at the height read before the ground had loaded")
  reads = 0
  frames(100)
  t:expect(reads <= 60, ("%d heights read in 100 frames for 20 tiles"):format(reads))
  ground = 300
  frames(60)
  t:expect(heights()[378] == 40, "the marks missed the ground moving")
  ground = 500
  t.env.require("src/game/regionmap").invalidate()
  frames(1)
  t:expect(heights()[578] == 40, "a new world kept the old heights")
  step:shutDown()
end)

test:run()
