local test = require("tests/harness")

local DOOR, OPEN_DOOR, PARENT, FORMLESS = 100, 101, 900, 950

-- locs the fake LocList hands back
---@param t TestContext
local function scene(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  t.player.coord = Coords.worldPoint(32, 32, 0)
  local function loc(id, parent, x, z, level, hidden)
    return { configID = id, parentConfigID = parent, isHidden = hidden or false, isValid = true, coordGrid = Coords.worldPoint(x, z, level) }
  end
  local locs = {
    loc(DOOR, PARENT, 30, 30, 0),
    loc(DOOR, DOOR, 31, 30, 0, true),
    loc(OPEN_DOOR, OPEN_DOOR, 34, 30, 0),
    loc(DOOR, DOOR, 70, 30, 0),
    loc(DOOR, DOOR, 32, 33, 1),
    -- multiloc reading its parent id as configID
    loc(FORMLESS, FORMLESS, 33, 33, 0),
  }
  local asked = {}
  local function by(method, field)
    rawset(t.env.LocList, method, function(id)
      asked[#asked + 1] = { method = method, id = id }
      local out = {}
      for _, l in ipairs(locs) do
        if l[field] == id then out[#out + 1] = l end
      end
      return out
    end)
  end
  by("ByConfigID", "configID")
  by("ByParentConfigID", "parentConfigID")
  rawset(t.env.LocList, "Filter", function()
    asked.filtered = true
    return {}
  end)
  return asked, Coords
end

---@param t TestContext
local function helper(t) return setmetatable({ steps = {} }, { __index = t.env.require("src/core/helpers/quest") }) end

test("a loc step asks by id and keeps visible locs on its level in range", function(t)
  local asked = scene(t)
  local step = t.env.require("src/steps/loc"):new(helper(t), "Open the door", { DOOR, OPEN_DOOR })
  local locs = step:resolve()
  t:expect(#locs == 2, "expected the two near doors on this level, got " .. #locs)
  t:expect(#asked == 2 and not asked.filtered, "expected one ByConfigID per id and no Filter")
  for _, a in ipairs(asked) do
    t:expect(a.method == "ByConfigID", "asked with " .. a.method)
  end
end)

test("the range is a square of tiles", function(t)
  scene(t)
  local LocStep = t.env.require("src/steps/loc")
  local corners = LocStep:new(helper(t), "Open the door", { DOOR, OPEN_DOOR }):setMaxDistance(2)
  t:expect(#corners:resolve() == 2, "the doors two tiles across and two down fell outside range 2")
  local tight = LocStep:new(helper(t), "Open the door", { DOOR, OPEN_DOOR }):setMaxDistance(1)
  t:expect(#tight:resolve() == 0, "range 1 reached two tiles")
end)

test("a multiloc reading its parent id as configID is still found", function(t)
  scene(t)
  local step = t.env.require("src/steps/loc"):new(helper(t), "Search it", FORMLESS)
  t:expect(#step:resolve() == 1, "the step missed the multiloc")
  local LocRequirement = t.env.require("src/requirements/loc")
  t:expect(LocRequirement:new("It", FORMLESS):_check(), "the requirement missed the multiloc")
end)

test("a parent loc step asks by the parent id", function(t)
  local asked = scene(t)
  local step = t.env.require("src/steps/loc"):parent(helper(t), "Open the door", PARENT)
  local locs = step:resolve()
  t:expect(#locs == 1 and locs[1].configID == DOOR, "the parent id missed its door")
  t:expect(asked[1].method == "ByParentConfigID" and asked[1].id == PARENT, "asked by the wrong id")
end)

test("a loc step with coords keeps only the locs on them", function(t)
  local _, Coords = scene(t)
  local step = t.env.require("src/steps/loc"):new(helper(t), "Open the door", { DOOR, OPEN_DOOR })
  step:addCoords({ Coords.worldPoint(34, 30, 0) })
  local locs = step:resolve()
  t:expect(#locs == 1 and locs[1].configID == OPEN_DOOR, "the coords didn't narrow it to the open door")
end)

test("a loc requirement without a range sees the whole scene", function(t)
  local _, Coords = scene(t)
  local LocRequirement = t.env.require("src/requirements/loc")
  local far = LocRequirement:new("Door", DOOR):addCoords({ Coords.worldPoint(70, 30, 0) })
  t:expect(far:_check(), "the far door wasn't found")
  local hiddenOnly = LocRequirement:new("Door", DOOR):addCoords({ Coords.worldPoint(31, 30, 0) })
  t:expect(not hiddenOnly:_check(), "a hidden door counted")
end)

test("a ranged loc requirement measures from the player on any level", function(t)
  local _, Coords = scene(t)
  local LocRequirement = t.env.require("src/requirements/loc")
  local upstairs = LocRequirement:new("Door", DOOR):addRange(10):addCoords({ Coords.worldPoint(32, 33, 1) })
  t:expect(upstairs:_check(), "the door a floor up was left out")
  local far = LocRequirement:new("Door", DOOR):addRange(10):addCoords({ Coords.worldPoint(70, 30, 0) })
  t:expect(not far:_check(), "a door 38 tiles away was within range 10")
end)

test("a loc step looks again every few ticks, and no loc is kept meanwhile", function(t)
  local asked, Coords = scene(t)
  local byId = t.env.LocList.ByConfigID
  local shown, handed = true, {}
  rawset(t.env.LocList, "ByConfigID", function(id)
    local out = {}
    for _, l in ipairs(shown and byId(id) or {}) do
      -- a loc is only good for the frame it was asked for in
      local live = { on = true }
      out[#out + 1] = setmetatable({}, {
        __index = function(_, k)
          if not live.on then error("a loc from an earlier frame was read", 2) end
          if k == "position" then return t.env.Vector3.new(l.coordGrid.x * 512, 0, l.coordGrid.z * 512) end
          if k == "width" or k == "length" then return 1 end
          return l[k]
        end,
      })
      handed[#handed + 1] = live
    end
    return out
  end)
  local step = t.env.require("src/steps/loc"):new(helper(t), "Open the door", { DOOR, OPEN_DOOR })
  local marks
  local overlay =
    { boxAlpha = 1, origin = Coords.worldPoint(32, 32, 0), guideTo = function() end, markTarget = function() marks = marks + 1 end }
  local Requirement = t.env.require("src/requirements/requirement")
  local function frames(n)
    for _ = 1, n do
      Requirement.beginTick()
      marks = 0
      step:render(overlay)
      for _, live in ipairs(handed) do
        live.on = false
      end
    end
  end

  frames(1)
  t:expect(marks == 1, "the door was not marked on the first frame")
  local before = #asked
  frames(50)
  t:expect(marks == 1, "the arrow went while the door stood there")
  t:expect(#asked - before <= 2 * 10, ("%d lookups of two ids in 50 frames"):format(#asked - before))

  shown = false
  frames(5)
  t:expect(marks == 0, "the door was still marked five frames after it went")
  shown = true
  frames(5)
  t:expect(marks == 1, "the door was not marked five frames after it came back")
end)

test("a right-click loc has the mouse in its marker", function(t)
  local _, Coords = scene(t)
  local door = { configID = DOOR, isValid = true, coordGrid = Coords.worldPoint(31, 30, 0), width = 1, length = 1 }
  door.position = t.env.Vector3.new(31 * 512, 0, 30 * 512)
  rawset(t.env.LocList, "ByConfigID", function() return { door } end)
  local icon
  local overlay =
    { boxAlpha = 1, origin = t.player.coord, guideTo = function() end, markTarget = function(_, _, opts) icon = opts.iconItem end }
  local step = t.env.require("src/steps/loc"):new(helper(t), "Right-click the door", DOOR)
  step:render(overlay)
  t:expect(icon == nil, "a plain door had an icon")
  step:setRightClick():render(overlay)
  t:expect(icon and icon.sprite == t.env.id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT, "the door's marker had no mouse in it")
end)

test:run()
