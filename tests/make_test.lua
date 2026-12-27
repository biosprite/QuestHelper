local test = require("tests/harness")

local SMITHING, WINDOW, INFO = 37, 0, 1
local UNPICKED, PICKED = "AIF_MAKE_X_AVAILABLE_0", "AIF_MAKE_X_AVAILABLE_2"
local BUTTONS = { "BASE", "1", "2" }

---@param name string
---@return integer
local function part(t, name) return t.env.id.Component["MS_SMITHING_MAKEX__" .. name] & 0xFFFF end

---Opens smithing with one product showing
---@param t TestContext
---@param shown string the item its slot shows
---@param picked boolean
local function openSmithing(t, shown, picked)
  local env = t.env
  local slot = {
    { x = 5, y = 5, width = 46, height = 46, sprite = env.id.Sprite[picked and PICKED or UNPICKED] },
    { x = 12, y = 12, objectID = env.id.Obj[shown] },
  }
  local parts = {
    { staticID = 1000 },
    { staticID = part(t, "ACCORDION_CONTENT_LAYER"), parent = 1000 },
    { staticID = part(t, "ACCORDION_CONTENT_LAYER_5"), parent = 1000, dynamics = slot },
    { staticID = part(t, "INFO_MAKE_BUTTON"), parent = 1000, x = 5, y = 404, width = 274, height = 27 },
  }
  for i, name in ipairs(BUTTONS) do
    parts[#parts + 1] =
      { staticID = part(t, "INFO_UPGRADE_" .. name .. "_BUTTON"), parent = 1000, x = 100 * i, y = 60, width = 30, height = 20 }
  end
  t.ui:open(SMITHING, parts)
end

---Where every box is drawn
---@param t TestContext
---@param wanted string
---@param materials table<integer, boolean>?
---@return string
local function boxed(t, wanted, materials)
  local hl = t.env.require("src/render/makehighlight"):new()
  t:step("highlight", function() hl:highlight({ [t.env.id.Obj[wanted]] = true }, materials or {}, 0.02) end)
  return t.ui:boxes()
end

test("the wanted quality is picked before Make", function(t)
  openSmithing(t, "IRON_FULL_HELM", false)
  t:expect(boxed(t, "IRON_FULL_HELM_UPGRADE_1") == "5,5", "the helm's slot, while it shows the base one")
end)

test("a picked item at the wrong quality boxes the right button", function(t)
  openSmithing(t, "IRON_FULL_HELM", true)
  t:expect(boxed(t, "IRON_FULL_HELM_UPGRADE_1") == "200,60", "the + 1 button")
end)

test("the base item is found when the window is left on + 1", function(t)
  openSmithing(t, "IRON_FULL_HELM_UPGRADE_1", true)
  t:expect(boxed(t, "IRON_FULL_HELM") == "100,60", "the base button")
end)

test("the right quality picked boxes Make", function(t)
  openSmithing(t, "IRON_FULL_HELM_UPGRADE_1", true)
  t:expect(boxed(t, "IRON_FULL_HELM_UPGRADE_1") == "5,404", "the Make button")
end)

test("another item at any quality is left alone", function(t)
  openSmithing(t, "IRON_FULL_HELM", true)
  t:expect(boxed(t, "BRONZE_DAGGER") == "", "nothing is boxed")
end)

test("a set made of finished pieces boxes its bar", function(t)
  local env, bars = t.env, {}
  for i, bar in ipairs({ "MITHRIL_BAR", "ADAMANTITE_BAR" }) do
    bars[#bars + 1] = { x = 51 * i, y = 5, width = 46, height = 46, sprite = env.id.Sprite[UNPICKED] }
    bars[#bars + 1] = { x = 51 * i + 7, y = 12, objectID = env.id.Obj[bar] }
  end
  t.ui:open(SMITHING, {
    { staticID = 1000 },
    { staticID = part(t, "INGREDIENT_SELECTION_LAYER"), parent = 1000, x = 1, y = 1, width = 224, height = 436 },
    { staticID = part(t, "ACCORDION_CONTENT_LAYER"), parent = 1000, dynamics = bars },
    { staticID = part(t, "INFO_MAKE_BUTTON"), parent = 1000, x = 5, y = 404, width = 274, height = 27 },
  })
  local Step = env.require("src/steps/step")
  local step = Step:new({}, "Make the set."):makes(env.id.Obj.ADAMANT_BURIAL_SET):listedUnder(env.id.Obj.ADAMANTITE_BAR)
  local materials = env.require("src/render/makehighlight").materialsOf(step)
  t:expect(boxed(t, "ADAMANT_BURIAL_SET", materials) == "102,5", "the adamant bar alone")
end)
