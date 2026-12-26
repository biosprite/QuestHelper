local test = require("tests/harness")

local NPC_ID = 1234

-- zone round source tile 32,34
---@param t TestContext
local function zoneRequirement(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local NpcRequirement = t.env.require("src/requirements/npc")
  local zone = Coords.Zone:new(Coords.worldPoint(28, 30, 0), Coords.worldPoint(36, 38, 0))
  return NpcRequirement:new("The npc", NPC_ID, zone), Coords
end

-- npc and player on one tile
---@param t TestContext
---@param coord CoordGrid
local function npcAt(t, coord)
  t.player.coord = coord
  -- the last answer has run out
  for _ = 1, 5 do
    t.env.require("src/requirements/requirement").beginTick()
  end
  rawset(t.env.NPCList, "ByParentConfigID", function(id) return id == NPC_ID and { { coordGrid = coord } } or {} end)
end

-- instance tile 6432,6434 maps back to 32,34
---@param t TestContext
local function npcInInstance(t)
  t.world.region = true
  npcAt(t, t.env.CoordGrid.new(0, 100, 100, 32, 34))
end

test("an npc in an instance matches a zone in source tiles", function(t)
  local npc = zoneRequirement(t)
  npcInInstance(t)
  t:expect(npc:_check(), "the npc in the instance missed the zone")
end)

test("an npc in an instance still loading doesn't count", function(t)
  local npc = zoneRequirement(t)
  npcInInstance(t)
  rawset(t.env.World, "GetRegionSourceForCoordGrid", function() return nil end)
  t:expect(not npc:_check(), "an unmapped npc counted as inside")
end)

test("outside an instance the npc's own tile is checked", function(t)
  local npc, Coords = zoneRequirement(t)
  npcAt(t, Coords.worldPoint(32, 34, 0))
  t:expect(npc:_check(), "the npc on its own tile missed the zone")

  npcAt(t, Coords.worldPoint(6432, 6434, 0))
  t:expect(not npc:_check(), "an npc far outside matched the zone")
end)

test("a walking npc's outline and arrow keep up, and its shape is made once", function(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  t.player.coord = Coords.worldPoint(32, 34, 0)
  local npc = { isValid = true, uid = 7, coordGrid = t.player.coord, aabb = { width = 600, length = 600, maxY = 400 } }
  rawset(t.env.NPCList, "ByParentConfigID", function() return { npc } end)
  local step = t.env.require("src/steps/npc"):new({}, "Follow them.", NPC_ID)
  local arrow
  local overlay = { boxAlpha = 1, origin = t.player.coord, guideTo = function() end, markTarget = function(_, at) arrow = at end }

  local made = 0
  local ShapeData = t.env.ShapeData
  local new = ShapeData.new
  rawset(ShapeData, "new", function()
    made = made + 1
    return new()
  end)
  for frame = 1, 40 do
    local x, z = 32 * 512 + 256 + frame * 17, 34 * 512 + 256
    npc.position = t.env.Vector3.new(x, 0, z)
    npc.coordGrid = Coords.worldPoint(x // 512, z // 512, 0)
    npc.aabb.maxY = 400 + frame % 12
    step:render(overlay)
    t:expect(arrow.x == x, ("frame %d: the arrow is at %s, the npc at %s"):format(frame, arrow.x, x))
    for name, shape in pairs(t.shapes._instances) do
      t:expect(shape.translation.x == x - 300, ("frame %d: %s is at %s"):format(frame, name, shape.translation.x))
    end
  end
  t:expect(made == 2, ("%d shapes made for one outline and its fill"):format(made))

  rawset(t.env.NPCList, "ByParentConfigID", function() return {} end)
  step:render(overlay)
  for name, shape in pairs(t.shapes._instances) do
    t:expect(not shape.visible, name .. " stayed after the npc went")
  end
end)

-- each read of these makes an object in the client
test("drawing an npc reads its position, tile and box once", function(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local coord = Coords.worldPoint(32, 34, 0)
  local reads = {}
  local fields = {
    coordGrid = coord,
    position = t.env.Vector3.new(32 * 512 + 256, 0, 34 * 512 + 256),
    aabb = { width = 600, length = 600, maxY = 400 },
    isValid = true,
    uid = 7,
  }
  local npc = setmetatable({}, {
    __index = function(_, k)
      reads[k] = (reads[k] or 0) + 1
      return fields[k]
    end,
  })
  t.player.coord = coord
  rawset(t.env.NPCList, "ByParentConfigID", function() return { npc } end)

  local step = t.env.require("src/steps/npc"):new({}, "Talk to them.", NPC_ID)
  local marked = 0
  local overlay = { boxAlpha = 1, markTarget = function() marked = marked + 1 end }
  step:_beginFrames()
  step:_renderNpcs(overlay)
  step:_endFrames()
  t:expect(marked == 1, ("%d arrows for one npc"):format(marked))
  for _, k in ipairs({ "coordGrid", "position", "aabb" }) do
    t:expect(reads[k] == 1, ("%s was read %d times"):format(k, reads[k] or 0))
  end
  step:clearRender()
end)

---Npcs that come and go, drawn each frame
---@param t TestContext
---@param ids integer[]
local function npcScene(t, ids)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local Requirement = t.env.require("src/requirements/requirement")
  t.player.coord = Coords.worldPoint(32, 34, 0)
  local s = { here = {}, searches = 0, marked = 0 }
  rawset(t.env.NPCList, "ByParentConfigID", function(id)
    s.searches = s.searches + 1
    return s.here[id] and { s.here[id] } or {}
  end)
  function s.put(id)
    local x, z = 33 * 512 + 256, 34 * 512 + 256
    s.here[id] = {
      isValid = true,
      uid = id,
      coordGrid = Coords.worldPoint(33, 34, 0),
      position = t.env.Vector3.new(x, 0, z),
      aabb = { width = 600, length = 600, maxY = 400 },
    }
  end
  s.step = t.env.require("src/steps/npc"):new({}, "Talk to them.", ids)
  local overlay = { boxAlpha = 1, origin = t.player.coord, guideTo = function() end, markTarget = function() s.marked = s.marked + 1 end }
  function s.frame()
    Requirement.beginTick()
    s.marked = 0
    s.step:render(overlay)
    return s.marked > 0
  end
  return s
end

test("an npc that turns up is drawn within ten frames", function(t)
  local s = npcScene(t, { 1, 2, 3 })
  for _ = 1, 20 do
    s.frame()
  end
  s.put(2)
  local frames = 0
  repeat
    frames = frames + 1
  until s.frame() or frames > 10
  t:expect(frames <= 10, ("drawn after %d frames"):format(frames))
end)

test("ids with nobody there are not searched every frame", function(t)
  local ids = {}
  for i = 1, 20 do
    ids[i] = i
  end
  local s = npcScene(t, ids)
  s.put(5)
  for _ = 1, 10 do
    s.frame()
  end
  s.searches = 0
  for frame = 1, 30 do
    t:expect(s.frame(), ("frame %d lost the npc that is there"):format(frame))
  end
  local perFrame = s.searches / 30
  t:expect(perFrame < 6, ("%.1f searches a frame for 20 ids and one npc"):format(perFrame))
end)

test("an npc that stays is not read more than on main", function(t)
  local s = npcScene(t, { 1, 2 })
  s.put(1)
  local fields, tiles = s.here[1], 0
  s.here[1] = setmetatable({}, {
    __index = function(_, k)
      if k == "coordGrid" then tiles = tiles + 1 end
      return fields[k]
    end,
  })
  for _ = 1, 50 do
    s.frame()
  end
  t:expect(tiles <= 11, ("its tile was read %d times in 50 frames"):format(tiles))
end)

test("ids swapped by a quest are looked for", function(t)
  local s = npcScene(t, { 1 })
  s.put(1)
  t:expect(s.frame(), "the first npc was not drawn")
  s.step.npcIds = { 9 }
  s.put(9)
  local frames = 0
  repeat
    frames = frames + 1
  until s.frame() or frames > 10
  t:expect(frames <= 10, ("the swapped in npc was drawn after %d frames"):format(frames))
end)

test("a right-click npc has an arrow past fifteen tiles and the mouse up close", function(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local at = t.env.Vector3.new(32 * 512 + 256, 0, 34 * 512 + 256)
  local npc = { isValid = true, uid = 7, coordGrid = Coords.worldPoint(32, 34, 0), position = at }
  rawset(t.env.NPCList, "ByParentConfigID", function() return { npc } end)
  rawset(t.env, "ScreenConvert", { CoordFineToScreen = function() return { x = 100, y = 100 } end })
  rawset(t.env, "HintList", {})

  local shown
  local overlay = t.env.require("src/render/overlay"):new()
  overlay.ensureLayer = function() return true end
  overlay.guideTo = function() end
  overlay.drawArrow = function() shown = "arrow" end
  overlay.drawItemIcon = function(_, _, icon) shown = icon.sprite end
  local step = t.env.require("src/steps/npc"):new({}, "Right-click them.", NPC_ID)
  local function from(tiles)
    t.player.coord = Coords.worldPoint(32 + tiles, 34, 0)
    overlay:beginFrame(0)
    overlay.origin, shown = t.player.coord, nil
    step:render(overlay)
    return shown
  end

  local mouse = t.env.id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT
  t:expect(from(1) == "arrow", "a plain npc has no arrow up close")
  step:setRightClick()
  t:expect(from(15) == mouse, "no mouse fifteen tiles away")
  t:expect(from(16) == "arrow", "no arrow sixteen tiles away")
  t.env.require("src/core/settings").set("arrows", false)
  t:expect(from(16) == mouse, "with arrows off, nothing was drawn sixteen tiles away")
end)

test:run()
