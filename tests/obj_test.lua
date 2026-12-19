local test = require("tests/harness")

local BONES, ASHES = 526, 592

-- piles the fake ObjStackList hands back
---@param t TestContext
local function scene(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local Requirement = t.env.require("src/requirements/requirement")
  t.player.coord = Coords.worldPoint(32, 32, 0)
  local s = { piles = {}, asked = 0, marks = 0, handed = {} }
  function s.put(objId, x, z, level)
    local pile = { ids = { [objId] = true }, coordGrid = Coords.worldPoint(x, z, level or 0) }
    s.piles[#s.piles + 1] = pile
    return pile
  end
  rawset(t.env.ObjStackList, "ByConfigID", function(objId)
    s.asked = s.asked + 1
    local out = {}
    for _, p in ipairs(s.piles) do
      if p.ids[objId] and not p.gone then
        -- reading it next frame errors
        local live = { on = true }
        s.handed[#s.handed + 1] = live
        out[#out + 1] = setmetatable({}, {
          __index = function(_, k)
            if not live.on then error("a pile from an earlier frame was read", 2) end
            if k == "isValid" then return true end
            if k == "aabb" then
              local c = p.coordGrid
              return { minX = c.x * 512, minY = 0, minZ = c.z * 512, width = 100, height = 50, length = 100, maxY = 50 }
            end
            return p[k]
          end,
        })
      end
    end
    return out
  end)
  rawset(t.env.ObjStackList, "Filter", function() error("a ground item step ran a Lua filter") end)
  local overlay = {
    boxAlpha = 1,
    origin = t.player.coord,
    guideTo = function() end,
    markTarget = function(_, at)
      s.marks, s.at = s.marks + 1, at
    end,
  }
  function s.frames(step, n)
    for _ = 1, n do
      Requirement.beginTick()
      s.marks = 0
      step:render(overlay)
      for _, live in ipairs(s.handed) do
        live.on = false
      end
    end
  end
  s.helper = setmetatable({ steps = {} }, { __index = t.env.require("src/core/helpers/quest") })
  s.ObjStep = t.env.require("src/steps/obj")
  return s
end

test("a ground item step marks the nearest pile it wants", function(t)
  local s = scene(t)
  s.put(BONES, 40, 32)
  s.put(ASHES, 34, 32)
  s.put(BONES, 33, 32, 1)
  s.put(BONES, 80, 32)
  local step = s.ObjStep:new(s.helper, "Pick them up.", { BONES, ASHES })
  s.frames(step, 1)
  t:expect(s.marks == 1, ("%d arrows"):format(s.marks))
  t:expect(s.at and s.at.x // 512 == 34, "the arrow is not over the nearest pile on this floor")
end)

test("a ground item step looks every few frames and draws from what it saw", function(t)
  local s = scene(t)
  local bones = s.put(BONES, 34, 32)
  local step = s.ObjStep:new(s.helper, "Pick them up.", BONES)
  s.frames(step, 1)
  s.asked = 0
  s.frames(step, 50)
  t:expect(s.marks == 1, "the arrow went while the bones lay there")
  t:expect(s.asked <= 12, ("%d searches in 50 frames"):format(s.asked))

  bones.gone = true
  s.frames(step, 10)
  t:expect(s.marks == 0, "the bones were still marked ten frames after they went")
  bones.gone = false
  s.frames(step, 10)
  t:expect(s.marks == 1, "the bones were not marked ten frames after they came back")
end)

test:run()
