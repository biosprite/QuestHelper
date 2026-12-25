local test = require("tests/harness")

local IFACE = 1092

---@param t TestContext
local function render(t)
  t:boot()
  t:login()
  local step = t.env.require("src/steps/widget"):new({}, "Click this.", (IFACE << 16) | 16, "static")
  t:step("render", function() step:_renderContent() end)
end

test("a closed interface is not reported", function(t)
  render(t)
  t:expectNoLog({ "[WidgetStep]" })
end)

test("a component missing from an open interface is reported", function(t)
  t.ui:open(IFACE, { { staticID = 0 } })
  render(t)
  t:expectLog("[WidgetStep] component id")
end)

test("an empty id list holds no ids", function(t)
  local step = t.env.require("src/steps/widget"):new({}, "Wait.", {}, "static")
  t:expect(#step.staticIds == 0, "an empty list became an entry")
end)

test("a lone dynamic entry is still wrapped", function(t)
  local entry = { interfaceId = 1092, staticId = 16, categoryId = 0, dynamicId = 0 }
  local step = t.env.require("src/steps/widget"):new({}, "Click.", entry, "dynamic")
  t:expect(step.dynamicPairs[1] == entry, "the entry was not wrapped")
end)

--
-- dynamic components
--

local STATIC = 16
local BUTTON = { x = 7, y = 9, width = 30, height = 12 }

---@param t TestContext
---@param slots table[]
---@return table interface
local function openSlots(t, slots) return t.ui:open(IFACE, { { staticID = STATIC, dynamics = slots } }) end

---@param t TestContext
---@param entries DynamicEntry|DynamicEntry[]
local function dynamicStep(t, entries)
  t:boot()
  t:login()
  return t.env.require("src/steps/widget"):new({}, "Click.", entries, "dynamic")
end

local function entry(dynamicId) return { interfaceId = IFACE, staticId = STATIC, categoryId = 0, dynamicId = dynamicId } end

local function draw(t, step, frames)
  for i = 1, frames or 1 do
    t:step(("frame %d"):format(i), function() step:_renderContent() end)
  end
end

---@return table[] boxes the rectangles hung off the static
local function boxesIn(iface)
  local found = {}
  iface:GetComponent(STATIC):IterateDynamicComponents(function(c)
    if c._kind == "Rectangle" then found[#found + 1] = c end
  end)
  return found
end

local function expectOver(t, box, slot)
  t:expect(box ~= nil, "no box was drawn")
  local over = box.x == slot.x and box.y == slot.y and box.width == slot.width and box.height == slot.height
  t:expect(over, ("box at %d,%d %dx%d"):format(box.x, box.y, box.width, box.height))
end

test("a dynamic entry with no category looks in category 0", function(t)
  local iface = openSlots(t, { BUTTON })
  draw(t, dynamicStep(t, { interfaceId = IFACE, staticId = STATIC, dynamicId = 0 }))
  expectOver(t, boxesIn(iface)[1], BUTTON)
end)

test("a dynamic component gets one box however many frames", function(t)
  local iface = openSlots(t, { BUTTON })
  draw(t, dynamicStep(t, entry(0)), 300)

  local boxes = boxesIn(iface)
  t:expect(#boxes == 1, ("%d boxes, expected 1"):format(#boxes))
  expectOver(t, boxes[1], BUTTON)
  t:expect(boxes[1].fill == true, "the box is not filled")
  t:expect(boxes[1].clickthrough == true, "the box would block the click it asks for")
end)

test("each dynamic entry gets its own box", function(t)
  local other = { x = 50, y = 9, width = 30, height = 12 }
  local iface = openSlots(t, { BUTTON, other })
  draw(t, dynamicStep(t, { entry(0), entry(1) }), 3)

  local boxes = boxesIn(iface)
  t:expect(#boxes == 2, ("%d boxes, expected 2"):format(#boxes))
  expectOver(t, boxes[1], BUTTON)
  expectOver(t, boxes[2], other)
end)

test("a dynamic inside a dynamic gets a box", function(t)
  local icon = { categoryID = 4, dynamicID = 2, x = 1, y = 1, width = 22, height = 22 }
  local iface = openSlots(t, { { categoryID = 4, x = 112, width = 24, height = 24, dynamics = { icon } } })
  local step = dynamicStep(t, { interfaceId = IFACE, staticId = STATIC, categoryId = 4, dynamicId = 2 })
  draw(t, step, 30)

  local box
  iface:GetComponent(STATIC)._dynamics[1]:IterateDynamicComponents(function(c)
    if c._kind == "Rectangle" then box = c end
  end)
  expectOver(t, box, icon)
  t:expect(t.ui:created() == 1, ("%d boxes made, expected 1"):format(t.ui:created()))
end)

test("a rebuilt interface gets a fresh box", function(t)
  openSlots(t, { BUTTON })
  local step = dynamicStep(t, entry(0))
  draw(t, step, 3)

  t.ui:close(IFACE)
  draw(t, step, 3)
  local moved = { x = 70, y = 3, width = 20, height = 20 }
  local iface = openSlots(t, { moved })
  draw(t, step, 3)

  t:expect(t.ui:alive("Rectangle") == 1, ("%d rectangles, expected 1"):format(t.ui:alive("Rectangle")))
  expectOver(t, boxesIn(iface)[1], moved)
end)

test("a component that goes away takes its box with it", function(t)
  local iface = openSlots(t, { BUTTON })
  local step = dynamicStep(t, entry(0))
  draw(t, step, 2)

  iface:GetComponent(STATIC)._dynamics[1]:Destroy()
  draw(t, step, 2)

  t:expect(t.ui:alive("Rectangle") == 0, "the box outlived its component")
end)

test("shutting the step down removes its boxes", function(t)
  openSlots(t, { BUTTON })
  local step = dynamicStep(t, entry(0))
  draw(t, step, 2)

  t:step("shutDown", function() step:shutDown() end)

  t:expect(t.ui:alive("Rectangle") == 0, "a box is left after shutDown")
end)

test("a box that cannot be found again is not remade every frame", function(t)
  local iface = openSlots(t, { BUTTON })
  local real = t.ui._getComponent
  t.ui._getComponent = function(state, a, b, category, dynamic)
    if category and category ~= 0 then return nil end
    return real(state, a, b, category, dynamic)
  end

  draw(t, dynamicStep(t, entry(0)), 30)

  t:expect(t.ui:created() == 1, ("%d boxes made, expected 1"):format(t.ui:created()))
  t:expect(#boxesIn(iface) == 0, "the unfindable box was left behind")
  t:expectLog("[WidgetStep] a box cannot be found again by id")
end)

--
-- static components
--

local PANEL, CHOICE = 1, 2

---A panel with one static button in it
---@param t TestContext
---@param spot table
---@return table interface
local function openPanel(t, spot)
  return t.ui:open(IFACE, {
    { staticID = PANEL },
    { staticID = CHOICE, parent = PANEL, x = spot.x, y = spot.y, width = spot.width, height = spot.height },
  })
end

local function staticStep(t)
  t:boot()
  t:login()
  return t.env.require("src/steps/widget"):new({}, "Click.", (IFACE << 16) | CHOICE, "static")
end

local function boxesInPanel(iface)
  local boxes = {}
  iface:GetComponent(PANEL):IterateDynamicComponents(function(c) boxes[#boxes + 1] = c end)
  return boxes
end

test("a static component gets one box however many frames", function(t)
  local iface = openPanel(t, BUTTON)
  draw(t, staticStep(t), 300)

  local boxes = boxesInPanel(iface)
  t:expect(#boxes == 1, ("%d boxes, expected 1"):format(#boxes))
  expectOver(t, boxes[1], BUTTON)
  t:expect(boxes[1].fill == true, "the box is not filled")
  t:expect(boxes[1].clickthrough == true, "the box would block the click it asks for")
end)

for _, framesClosed in ipairs({ 0, 3 }) do
  test(("a static box comes back after %d frames closed"):format(framesClosed), function(t)
    openPanel(t, BUTTON)
    local step = staticStep(t)
    draw(t, step, 3)

    t.ui:close(IFACE)
    if framesClosed > 0 then draw(t, step, framesClosed) end
    local moved = { x = 70, y = 3, width = 20, height = 20 }
    local iface = openPanel(t, moved)
    draw(t, step, 3)

    t:expect(#boxesInPanel(iface) == 1, ("%d boxes, expected 1"):format(#boxesInPanel(iface)))
    expectOver(t, boxesInPanel(iface)[1], moved)
  end)
end

test("shutting the step down removes its static boxes", function(t)
  openPanel(t, BUTTON)
  local step = staticStep(t)
  draw(t, step, 2)

  t:step("shutDown", function() step:shutDown() end)

  t:expect(t.ui:alive("Rectangle") == 0, "a box is left after shutDown")
end)

--
-- components at an interface's root
--

local WINDOW, ARROW = 0, 13
local ARROW_SPOT = { x = 22, y = 196, width = 32, height = 32 }

---Opens IFACE inside a toplevel slot
---@return table interface, table slot
local function openHosted(t)
  local slot = t.ui:open(1477, { { staticID = 136 } }):GetComponent(136)
  local iface = t.ui:open(IFACE, {
    { staticID = WINDOW, xyGlobal = { x = 400, y = 200 } },
    { staticID = ARROW, x = 422, y = 396, width = 32, height = 32, xyGlobal = { x = 422, y = 396 } },
  })
  iface:GetComponent(WINDOW).parent = slot
  iface:GetComponent(ARROW).parent = slot
  return iface, slot
end

local function rootStep(t, layer)
  t:boot()
  t:login()
  local step = t.env.require("src/steps/widget"):new({}, "Click.", (IFACE << 16) | ARROW, "static")
  if layer then step:setBoxLayer(layer) end
  return step
end

---@return table[] boxes in the window layer
local function boxesInWindow(iface)
  local boxes = {}
  iface:GetComponent(WINDOW):IterateDynamicComponents(function(c) boxes[#boxes + 1] = c end)
  return boxes
end

test("a root component boxes in the step's layer", function(t)
  local iface, slot = openHosted(t)
  draw(t, rootStep(t, (IFACE << 16) | WINDOW), 3)

  local boxes = boxesInWindow(iface)
  t:expect(#boxes == 1, ("%d boxes in the window, expected 1"):format(#boxes))
  expectOver(t, boxes[1], ARROW_SPOT)
  t:expect(boxes[1].clickthrough == true, "the box would block the click it asks for")
  t:expect(#slot._dynamics == 0, "a box went in the host slot")
  t:expectNoLog({ "[WidgetStep]" })
end)

test("the layer can be given by name", function(t)
  local iface = openHosted(t)
  draw(t, rootStep(t, "THAS_LODESTONE_MAP__MAIN_LAYER"), 3)

  local boxes = boxesInWindow(iface)
  t:expect(#boxes == 1, ("%d boxes in the window, expected 1"):format(#boxes))
  expectOver(t, boxes[1], ARROW_SPOT)
end)

test("a root component with no layer is reported once", function(t)
  openHosted(t)
  draw(t, rootStep(t), 30)

  local said = 0
  for _, line in ipairs(t.game.logs) do
    if line:find("is at its interface's root", 1, true) then said = said + 1 end
  end
  t:expect(said == 1, ("reported %d times, expected once"):format(said))
end)

test:run()
