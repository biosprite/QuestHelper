local test = require("tests/harness")

local ITEM_ID = 526

-- zone round source tile 32,34
---@param t TestContext
local function zoneRequirement(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local GroundItemRequirement = t.env.require("src/requirements/grounditem")
  local zone = Coords.Zone:new(Coords.worldPoint(28, 30, 0), Coords.worldPoint(36, 38, 0))
  return GroundItemRequirement:new(ITEM_ID, zone), Coords
end

-- item and player on one tile
---@param t TestContext
---@param coord CoordGrid
local function itemAt(t, coord)
  t.player.coord = coord
  -- the last answer has run out
  for _ = 1, 5 do
    t.env.require("src/requirements/requirement").beginTick()
  end
  rawset(t.env.ObjStackList, "ByConfigID", function(id) return id == ITEM_ID and { { isValid = true, coordGrid = coord } } or {} end)
end

-- instance tile 6432,6434 maps back to 32,34
---@param t TestContext
local function itemInInstance(t)
  t.world.region = true
  itemAt(t, t.env.CoordGrid.new(0, 100, 100, 32, 34))
end

test("an item in an instance matches a zone in source tiles", function(t)
  local item = zoneRequirement(t)
  itemInInstance(t)
  t:expect(item:_check(), "the item in the instance missed the zone")
end)

test("an item in an instance still loading doesn't count", function(t)
  local item = zoneRequirement(t)
  itemInInstance(t)
  rawset(t.env.World, "GetRegionSourceForCoordGrid", function() return nil end)
  t:expect(not item:_check(), "an unmapped item counted as inside")
end)

test("outside an instance the item's own tile is checked", function(t)
  local item, Coords = zoneRequirement(t)
  itemAt(t, Coords.worldPoint(32, 34, 0))
  t:expect(item:_check(), "the item on its own tile missed the zone")

  itemAt(t, Coords.worldPoint(6432, 6434, 0))
  t:expect(not item:_check(), "an item far outside matched the zone")
end)

test("without a zone any item counts", function(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local GroundItemRequirement = t.env.require("src/requirements/grounditem")
  itemAt(t, Coords.worldPoint(6432, 6434, 0))
  t:expect(GroundItemRequirement:new(ITEM_ID):_check(), "an item with no zone given was missed")
end)

---A pile on the ground
---@param t TestContext
---@param x integer
---@param z integer
---@param level integer
---@param ... integer item ids, top first
local function pile(t, x, z, level, ...)
  local ids = { ... }
  return {
    isValid = true,
    coordGrid = t.env.require("src/coords").worldPoint(x, z, level),
    HasObjID = function(_, id)
      for _, held in ipairs(ids) do
        if held == id then return true end
      end
      return false
    end,
  }
end

-- player on tile 32,34
---@param t TestContext
---@return DetailedStep
local function dropStep(t)
  t:boot()
  t:login()
  t.player.coord = t.env.require("src/coords").worldPoint(32, 34, 0)
  return t.env.require("src/steps/detailed"):new({}, "Pick it up")
end

test("a step finds the nearest dropped item it wants", function(t)
  local step = dropStep(t):addGroundItems(ITEM_ID)
  local near = pile(t, 35, 34, 0, 995, ITEM_ID)
  local piles = { pile(t, 33, 34, 0, 995), pile(t, 33, 35, 1, ITEM_ID), pile(t, 40, 34, 0, ITEM_ID), near }
  rawset(t.env.ObjStackList, "ByDistance", function() return piles end)
  t:expect(step:groundItemTile(nil) == near, "the nearest wanted pile was not found")

  near.isValid = false
  t:expect(step:groundItemTile(nil) == piles[3], "a pile that is gone was still picked")
end)

test("a step finds a dropped item it requires until you hold it", function(t)
  local step = dropStep(t)
  local item = t.env.require("src/requirements/item"):new("Bones", ITEM_ID)
  step:addRequirements(item)
  local bones = pile(t, 33, 34, 0, ITEM_ID)
  rawset(t.env.ObjStackList, "ByDistance", function() return { pile(t, 32, 34, 0, 995), bones } end)
  t:expect(step:groundItemTile(nil) == bones, "the missing item was not found")

  t.game.inventory:give("INV", ITEM_ID, 1)
  t:expect(step:groundItemTile(nil) == nil, "an item already held was still looked for")
end)

test("an item lying on a requirement's tile counts as had", function(t)
  dropStep(t)
  local Coords = t.env.require("src/coords")
  local piles = { pile(t, 33, 34, 0, ITEM_ID), pile(t, 35, 34, 0, ITEM_ID), pile(t, 33, 34, 1, ITEM_ID) }
  rawset(t.env.ObjStackList, "ByConfigID", function(id)
    local out = {}
    for _, p in ipairs(piles) do
      if p:HasObjID(id) then out[#out + 1] = p end
    end
    return out
  end)
  local item = t.env.require("src/requirements/item"):new("Bones", ITEM_ID):addTile(Coords.worldPoint(33, 34, 0))
  t:expect(item:totalCount() == 1, ("counted %s"):format(tostring(item:totalCount())))
end)

test("a dropped item lights and goes within five frames, and is not kept", function(t)
  local step = dropStep(t)
  step:addGroundItems(ITEM_ID)
  local Coords = t.env.require("src/coords")
  local there, handed, asked = true, {}, 0
  rawset(t.env.ObjStackList, "ByDistance", function()
    asked = asked + 1
    if not there then return {} end
    local fields = pile(t, 33, 34, 0, ITEM_ID)
    fields.position = t.env.Vector3.new(33 * 512 + 256, 0, 34 * 512 + 256)
    fields.aabb = { minX = 16900, minY = 0, minZ = 17400, maxX = 17100, maxY = 90, maxZ = 17600 }
    local live = { on = true }
    handed[#handed + 1] = live
    return {
      setmetatable({}, {
        __index = function(_, k)
          if not live.on then error("a pile from an earlier frame was read", 2) end
          return fields[k]
        end,
      }),
    }
  end)
  local marks
  local overlay =
    { boxAlpha = 1, origin = Coords.worldPoint(32, 34, 0), guideTo = function() end, markTarget = function() marks = marks + 1 end }
  local function frames(n)
    for _ = 1, n do
      marks = 0
      step:render(overlay)
      for _, live in ipairs(handed) do
        live.on = false
      end
    end
  end

  frames(51)
  t:expect(marks == 1, "the pile is not marked")
  t:expect(asked <= 11, ("%d searches in 51 frames"):format(asked))
  there = false
  frames(5)
  t:expect(marks == 0, "the pile was still marked five frames after it went")
  step:clearRender()
end)

test:run()
