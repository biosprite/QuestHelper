local test = require("tests/harness")

local SMITHING, WINDOW_WIDTH, KNOB = 37, 197, 9
local MAKE, MINUS, PLUS = "5,404", "0,7", "223,7"

---Opens smithing with a greataxe picked
---@param t TestContext
---@param chosen integer the amount the slider shows
---@param most integer the amount the bars make
local function openSmithing(t, chosen, most)
  local sprite, C = t.env.id.Sprite, t.env.id.Component
  local at = most > 1 and (WINDOW_WIDTH - KNOB) * (chosen - 1) // (most - 1) or WINDOW_WIDTH - KNOB
  t:setVar("SMITHING_QUANTITY_SELECTED", chosen)
  t.ui:open(SMITHING, {
    { staticID = 1000 },
    {
      staticID = C.MS_SMITHING_MAKEX__ACCORDION_CONTENT_LAYER_5 & 0xFFFF,
      parent = 1000,
      dynamics = {
        { x = 5, y = 5, width = 46, height = 46, sprite = sprite.AIF_MAKE_X_AVAILABLE_2 },
        { x = 12, y = 12, objectID = t.env.id.Obj.NECRONIUM_2H_GREATAXE },
      },
    },
    { staticID = C.MS_SMITHING_MAKEX__INFO_MAKE_BUTTON & 0xFFFF, parent = 1000, x = 5, y = 404, width = 274, height = 27 },
    {
      staticID = C.MS_SMITHING_MAKEX__SLIDER_BUILD & 0xFFFF,
      parent = 1000,
      width = 284,
      height = 30,
      dynamics = {
        { categoryID = 0, dynamicID = 0, x = 0, y = 7, width = 16, height = 16, sprite = sprite.RS3_BTN_DECREASE_ACTIVE_SMALL },
        { categoryID = 0, dynamicID = 7, x = 223, y = 7, width = 16, height = 16, sprite = sprite.RS3_BTN_INCREASE_ACTIVE_SMALL },
        { categoryID = 0, dynamicID = 18, x = 21, y = 6, width = WINDOW_WIDTH, height = 19 },
        { categoryID = 0, dynamicID = 19, x = 21 + at, y = 6, width = KNOB, height = 19 },
      },
    },
  })
end

---@param t TestContext
---@param amount integer?
---@return string
local function boxed(t, amount)
  local hl = t.env.require("src/render/makehighlight"):new()
  t:step("highlight", function() hl:highlight({ [t.env.id.Obj.NECRONIUM_2H_GREATAXE] = true }, {}, 0.02, amount) end)
  return t.ui:boxes()
end

for _, case in ipairs({
  { "too few lights the plus", 1, 5, 5, PLUS },
  { "the right amount lights Make", 5, 5, 5, MAKE },
  { "too many lights the minus", 5, 6, 4, MINUS },
  { "bars for fewer light Make at the most they allow", 3, 3, 5, MAKE },
  { "bars for one light Make", 1, 1, 5, MAKE },
  { "a step with no amount leaves the slider alone", 1, 5, nil, MAKE },
}) do
  test("smithing: " .. case[1], function(t)
    openSmithing(t, case[2], case[3])
    local got = boxed(t, case[4])
    t:expect(got == case[5], ("boxed %s, wanted %s"):format(got, case[5]))
  end)
end

test("the amount left goes down as they are made", function(t)
  local Step = t.env.require("src/steps/step")
  local step = Step:new({}, "Make five."):makeAmount(5, "PNR_ITEMS_MADE")
  for made, left in pairs({ [0] = 5, [2] = 3, [5] = 1 }) do
    t:setVar("PNR_ITEMS_MADE", made)
    t:expect(step:amountToMake() == left, ("%d made leaves %d"):format(made, left))
  end
  t:expect(Step:new({}, "Make four."):makeAmount(4):amountToMake() == 4, "a fixed amount stays")
  t:expect(Step:new({}, "Make it."):amountToMake() == nil, "no amount named")
end)
