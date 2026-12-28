local test = require("tests/harness")

local INVENTORY, DIALOGUE = 1, 2
local LOGS, TINDERBOX, COINS = 1511, 590, 995
local EMPTY = -1

-- an inventory highlight is a layer with a rectangle in it
local PER_SLOT = 2
-- right-click icons go here; none drawn
local OVERLAY = { drawTopIconBubble = function() end }

local function inventoryHighlighter(t) return t.env.require("src/render/invhighlight"):new() end
local function dialogueHighlighter(t) return t.env.require("src/render/widgethighlight"):new({ interfaceIds = { DIALOGUE } }) end

---Progress n frames
---@param t TestContext
---@param n integer
---@param draw fun()
local function frames(t, n, draw)
  local walk = t.env.require("src/render/ifacewalk")
  for i = 1, n do
    t.game.logicTick = t.game.logicTick + 1
    t:step(("frame %d of %d"):format(i, n), function()
      walk.beginTick(t.game.logicTick)
      draw()
    end)
  end
end

---How many client calls draw makes over n frames.
local function callsOver(t, n, draw)
  local before = t.ui.calls.SetPos + t.ui.calls.SetSize + t.ui.calls.MoveToFront
  frames(t, n, draw)
  return t.ui.calls.SetPos + t.ui.calls.SetSize + t.ui.calls.MoveToFront - before
end

--
-- inventory
--

test("inventory: one highlight per wanted slot, however many frames", function(t)
  t.ui:openInventory(INVENTORY, { LOGS, EMPTY, TINDERBOX, LOGS, COINS })
  local hl = inventoryHighlighter(t)
  local draw = function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false }) end

  frames(t, 300, draw)

  local total, visible = t.ui:alive()
  t:expect(total == 2 * PER_SLOT, ("expected a highlight on both log slots, found %d components"):format(total))
  t:expect(visible == total, ("%d of %d highlight components are hidden"):format(total - visible, total))
end)

test("inventory: hiding and showing again reuses the same highlights", function(t)
  t.ui:openInventory(INVENTORY, { LOGS, LOGS })
  local hl = inventoryHighlighter(t)
  local draw = function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false }) end

  frames(t, 10, draw)
  local before = t.ui:alive()
  hl:hideAll()
  local _, visible = t.ui:alive()
  frames(t, 100, draw)

  t:expect(visible == 0, ("%d still visible after hideAll"):format(visible))
  t:expect(t.ui:alive() == before, "showing again created new highlights")
end)

test("inventory: destroy removes every highlight", function(t)
  t.ui:openInventory(INVENTORY, { LOGS, TINDERBOX, LOGS })
  local hl = inventoryHighlighter(t)

  frames(t, 20, function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false, [TINDERBOX] = false }) end)
  hl:destroy()

  t:expect(t.ui:alive() == 0, ("%d components left after destroy"):format(t.ui:alive()))
end)

test("inventory: an item moving through every slot", function(t)
  local slots = {}
  for i = 1, 28 do
    slots[i] = EMPTY
  end
  t.ui:openInventory(INVENTORY, slots)
  local hl = inventoryHighlighter(t)

  for slot = 1, 28 do
    t.ui:setSlot(INVENTORY, slot - 1, EMPTY)
    t.ui:setSlot(INVENTORY, slot, LOGS)
    frames(t, 5, function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false }) end)
  end

  local total, visible = t.ui:alive()
  t:expect(visible == PER_SLOT, ("%d components visible, expected only the slot holding the logs"):format(visible))
  t:expect(total <= 28 * PER_SLOT, ("%d components for 28 slots"):format(total))
end)

test("inventory: the client rebuilding the inventory, 50 times", function(t)
  local hl = inventoryHighlighter(t)

  for _ = 1, 50 do
    t.ui:close(INVENTORY)
    t.ui:openInventory(INVENTORY, { LOGS, TINDERBOX })
    frames(t, 3, function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false }) end)
  end

  t:expect(t.ui:alive() == PER_SLOT, ("%d components alive, expected only the current slot's"):format(t.ui:alive()))
  t:expectNoLog({ "cap hit" })
end)

test("inventory: an unchanged highlight makes no client calls", function(t)
  t.ui:openInventory(INVENTORY, { LOGS, EMPTY, LOGS })
  local hl = inventoryHighlighter(t)
  local draw = function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false }) end

  frames(t, 10, draw)
  local calls = callsOver(t, 100, draw)

  t:expect(calls == 0, ("100 unchanged frames made %d SetPos/SetSize/MoveToFront calls"):format(calls))
end)

test("inventory: a lit slot is not searched for every frame", function(t)
  t.ui:openInventory(INVENTORY, { LOGS, EMPTY, TINDERBOX })
  local hl, walk = inventoryHighlighter(t), t.env.require("src/render/ifacewalk")
  local wanted = { [LOGS] = false }
  local draw = function() hl:highlight(OVERLAY, INVENTORY, wanted) end
  frames(t, 10, draw)
  local before = walk.stats().scans
  frames(t, 100, draw)
  t:expect(walk.stats().scans - before <= 2, ("%d walks in 100 unchanged frames"):format(walk.stats().scans - before))

  wanted = { [LOGS] = false, [TINDERBOX] = false }
  frames(t, 1, draw)
  local _, visible = t.ui:alive()
  t:expect(visible == 2 * PER_SLOT, ("%d components visible a frame after a second item was wanted"):format(visible))
end)

test("inventory: a right-click icon is drawn every frame, where the slot is", function(t)
  local iface = t.ui:openInventory(INVENTORY, { EMPTY, LOGS, TINDERBOX })
  local slot, plain = iface._byStatic[0]._dynamics[2], iface._byStatic[0]._dynamics[3]
  slot.xyGlobal, plain.xyGlobal = { x = 100, y = 200 }, { x = 142, y = 200 }
  local hl, drawn = inventoryHighlighter(t), {}
  local overlay = { drawTopIconBubble = function(_, at) drawn[#drawn + 1] = at end }
  local draw = function() hl:highlight(overlay, INVENTORY, { [LOGS] = true, [TINDERBOX] = false }) end
  frames(t, 10, draw)
  t:expect(#drawn == 10, ("%d icons over 10 frames"):format(#drawn))
  t:expect(drawn[10].x == 100 and drawn[10].y == 200, "the bubble should sit on the slot's top left corner")

  -- the window dragged between scans
  slot.xyGlobal = { x = 300, y = 200 }
  frames(t, 1, draw)
  t:expect(drawn[11].x == 300 and drawn[11].y == 200, "the bubble should follow the moved slot")
end)

test("inventory: the overlay draws the right-click bubble", function(t)
  t:boot()
  t:login()
  local area, top = t.env.id.Component.TOPLEVEL_V2__GAME_AREA, t.env.id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP
  t.ui:open(area >> 16, { { staticID = area & 0xFFFF }, { staticID = top & 0xFFFF } })
  rawset(t.env, "Plugin", { resources = {} })
  local iface = t.ui:openInventory(INVENTORY, { EMPTY, LOGS })
  iface._byStatic[0]._dynamics[2].xyGlobal = { x = 100, y = 200 }
  local overlay = t.env.require("src/render/overlay"):new()
  t:expect(overlay:ensureLayer(), "the overlay was not built")
  local icon = {
    SetPos = function(self, x, y)
      self.x, self.y = x, y
    end,
  }
  overlay.topIcons[1] = icon
  local hl = inventoryHighlighter(t)
  local function draw(wanted)
    overlay:beginFrame(0)
    hl:highlight(overlay, INVENTORY, wanted)
    overlay:endFrame()
  end

  frames(t, 1, function() draw({ [LOGS] = true }) end)
  t:expect(icon.hidden == false, "no mouse icon on the slot")
  t:expect(icon.x == 90 and icon.y == 190, "the icon should be centred on the slot's corner")
  frames(t, 1, function() draw({ [LOGS] = false }) end)
  t:expect(icon.hidden == true, "the icon stayed")
end)

test("inventory: an item turning up in another layer is lit within a second", function(t)
  local iface = t.ui:open(INVENTORY, {
    { staticID = 0, dynamics = { { objectID = LOGS } } },
    { staticID = 1, dynamics = { { objectID = EMPTY }, { objectID = EMPTY } } },
  })
  local hl = inventoryHighlighter(t)
  local draw = function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false }) end
  frames(t, 10, draw)
  iface._byStatic[1]._dynamics[2].associatedObjectID = LOGS
  frames(t, 50, draw)
  local _, visible = t.ui:alive()
  t:expect(visible == 2 * PER_SLOT, ("%d components visible with the item in two layers"):format(visible))
end)

test("inventory: a rebuilt inventory is lit on the next frame", function(t)
  local hl = inventoryHighlighter(t)
  local draw = function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false }) end
  t.ui:openInventory(INVENTORY, { LOGS })
  frames(t, 6, draw)
  t.ui:close(INVENTORY)
  t.ui:openInventory(INVENTORY, { EMPTY, LOGS })
  frames(t, 1, draw)
  local _, visible = t.ui:alive()
  t:expect(visible == PER_SLOT, ("%d components visible after the rebuild"):format(visible))
end)

test("inventory: an item drawn on the target keeps its right click", function(t)
  t:boot()
  t:login()
  local ItemRequirement, Step = t.env.require("src/requirements/item"), t.env.require("src/steps/step")
  t.game.inventory:give("INV", LOGS)
  local logs = ItemRequirement:new("Logs", LOGS):setHighlightInInventory(true)
  local step = Step:new({}, "Use the logs on the fire.", logs):addIcon(LOGS)
  local wantedFor = t.env.require("src/render/invhighlight").wantedFor
  t:expect(wantedFor(step, { logs })[LOGS] == false, "a left-click item got the right-click icon")
  t:expect(wantedFor(step, {})[LOGS] == false, "the target's item is not lit")
  logs:setRightClick()
  t:expect(wantedFor(step, { logs })[LOGS] == true, "the right-click icon went missing")
end)

test("inventory: with nothing wanted the hidden boxes are left alone", function(t)
  t.ui:openInventory(INVENTORY, { LOGS, LOGS })
  local hl = inventoryHighlighter(t)
  frames(t, 10, function() hl:highlight(OVERLAY, INVENTORY, { [LOGS] = false }) end)
  local none = function() hl:highlight(OVERLAY, INVENTORY, {}) end
  frames(t, 1, none)
  local _, visible = t.ui:alive()
  t:expect(visible == 0, ("%d still visible with nothing wanted"):format(visible))

  local calls = t.ui.calls
  local before = calls.GetComponent + calls.GetInterface
  frames(t, 100, none)
  local made = calls.GetComponent + calls.GetInterface - before
  t:expect(made == 0, ("%d lookups over 100 frames with nothing wanted"):format(made))
end)

--
-- dialogue
--

test("dialogue: one rectangle for the matching option, however many frames", function(t)
  t.ui:openDialogue(DIALOGUE, { "Yes.", "No thanks." })
  local hl = dialogueHighlighter(t)

  frames(t, 300, function() hl:highlightDialogue({ "Yes." }) end)

  t:expect(t.ui:alive("Rectangle") == 1, ("%d rectangles, expected 1"):format(t.ui:alive("Rectangle")))
end)

test("dialogue: the highlight goes when nothing matches", function(t)
  t.ui:openDialogue(DIALOGUE, { "Yes.", "No thanks." })
  local hl = dialogueHighlighter(t)

  frames(t, 10, function() hl:highlightDialogue({ "Yes." }) end)
  frames(t, 1, function() hl:highlightDialogue({}) end)

  t:expect(t.ui:alive("Rectangle") == 0, ("%d rectangles left"):format(t.ui:alive("Rectangle")))
  t:expect(next(hl.byKey) == nil, "the highlighter still tracks a highlight")
end)

test("dialogue: an unchanged highlight makes no client calls", function(t)
  t.ui:openDialogue(DIALOGUE, { "Yes.", "No thanks." })
  local hl = dialogueHighlighter(t)
  local draw = function() hl:highlightDialogue({ "Yes." }) end

  frames(t, 10, draw)
  local calls = callsOver(t, 100, draw)

  t:expect(calls == 0, ("100 unchanged frames made %d SetPos/SetSize/MoveToFront calls"):format(calls))
end)

--
-- walking
--

test("each interface is walked at most once per frame", function(t)
  t.ui:openInventory(INVENTORY, { LOGS })
  t.ui:openDialogue(DIALOGUE, { "Yes." })
  local inventory, dialogue = inventoryHighlighter(t), dialogueHighlighter(t)

  frames(t, 100, function()
    inventory:highlight(OVERLAY, INVENTORY, { [LOGS] = false })
    inventory:highlight(OVERLAY, INVENTORY, { [LOGS] = false })
    dialogue:highlightDialogue({ "Yes." })
  end)

  local scans = t.env.require("src/render/ifacewalk").stats().scans
  t:expect(scans <= 2 * 100, ("%d walks in 100 frames of 2 interfaces"):format(scans))
end)

test("exact dialogue matches full case-sensitive options alongside legacy hints", function(t)
  local Step = t.env.require("src/steps/step")
  local matches = t.env.require("src/render/widgethighlight").matchesAny
  local step = Step:new({}, "Dialogue")
  t:expect(step:addDialogStep("Help him", true) == step, "method is not chainable")
  local choices = step:openDialogSteps()
  t:expect(matches("Help him", choices), "exact option did not match")
  t:expect(matches("<col=ffffff>1.</col> Help him", choices), "UI number or formatting blocked exact match")
  t:expect(not matches("Don't help him", choices), "matched negative option")
  t:expect(not matches("help him", choices), "ignored case")
  t:expect(not matches("Help him!", choices), "ignored punctuation")
  t:expect(not matches("Help him please", choices), "matched suffix")
  t:expect(not matches("Please Help him", choices), "matched prefix")
  step:addDialogStep("other topic")
  t:expect(matches("Ask about OTHER TOPIC now", step:openDialogSteps()), "legacy substring matching changed")
  local numeric = Step:new({}, "Number"):addDialogStep("1", true)
  t:expect(not matches("1. Wrong option", numeric:openDialogSteps()), "exact text became numeric option hint")
  local counted = Step:new({}, "Number first"):addDialogStep("2 coins, please.", true):openDialogSteps()
  t:expect(matches("2 coins, please.", counted), "a number in the answer was taken for the option number")
  t:expect(matches("1. 2 coins, please.", counted), "option number blocked an answer that starts with a number")
  t:expect(not matches("20 coins, please.", counted), "exact hint matched another amount")
end)

test("exact dialogue highlights only the intended row and clears normally", function(t)
  local step = t.env.require("src/steps/step"):new({}, "Agree"):addDialogStep("Help him", true)
  t.ui:openDialogue(DIALOGUE, { "1. Help him", "2. Don't help him", "3. help him", "4. Help him later" })
  local hl = dialogueHighlighter(t)
  frames(t, 10, function() hl:highlightDialogue(step:openDialogSteps()) end)
  t:expect(t.ui:alive("Rectangle") == 1, "exact option highlighted multiple rows")
  frames(t, 1, function() hl:highlightDialogue({}) end)
  t:expect(t.ui:alive("Rectangle") == 0, "exact option highlight did not clear")
end)

test("puzzle wrappers forward exact dialogue hints to their solving step", function(t)
  local Step = t.env.require("src/steps/step")
  local solver = Step:new({}, "Solver")
  local wrapper = t.env.require("src/steps/puzzle_wrapper"):new({}, solver)
  wrapper:addDialogStep("Help him", true)
  t:expect(solver.dialogSteps[1].exact == true and solver.dialogSteps[1].text == "Help him", "exact dialogue was lost in wrapper")
end)

test("exact dialogue flag is optional and preserves every legacy call form", function(t)
  local Step = t.env.require("src/steps/step")
  local matches = t.env.require("src/render/widgethighlight").matchesAny
  for _, step in ipairs({
    Step:new({}, "Default"):addDialogStep("Yes"),
    Step:new({}, "False"):addDialogStep("Yes", false),
    Step:new({}, "Nil"):addDialogStep("Yes", nil),
  }) do
    t:expect(matches("oh YES please", step:openDialogSteps()), "legacy substring matching changed")
    t:expect(#step.dialogSteps == 1 and type(step.dialogSteps[1]) == "string", "optional flag became a dialogue choice")
  end
  local multiple = Step:new({}, "Legacy multiple"):addDialogStep("Yes", "No", "Accept Quest")
  t:expect(#multiple.dialogSteps == 3 and matches("NO thanks", multiple:openDialogSteps()), "legacy multiple-string call broke")
  local exact = Step:new({}, "Exact"):addDialogStep("Help him", true)
  t:expect(matches("<col=ffffff>1.</col> Help him", exact:openDialogSteps()), "exact hint did not match visible numbered option")
  for _, other in ipairs({ "Don't help him", "help him", "Help him later", "Please Help him" }) do
    t:expect(not matches(other, exact:openDialogSteps()), "exact hint matched " .. other)
  end
  local literal = Step:new({}, "Literal"):addDialogStep("Buy 12 logs?", true)
  t:expect(matches("Buy 12 logs?", literal:openDialogSteps()), "punctuation was treated as pattern syntax")
  t:expect(not matches("Buy 12 logs", literal:openDialogSteps()), "punctuation was ignored")
  local multipleExact = Step:new({}, "Multiple exact"):addDialogStep("Help him", "Yes!", true)
  t:expect(matches("Yes!", multipleExact:openDialogSteps()), "multiple exact options failed")
  t:expect(not matches("Yes! Please", multipleExact:openDialogSteps()), "exact option matched a suffix")
  local wrapper = t.env.require("src/steps/puzzle_wrapper"):new({}, Step:new({}, "Solve"))
  wrapper:addDialogStep("Help him", true)
  t:expect(
    matches("Help him", wrapper.solvingStep:openDialogSteps()) and not matches("Don't help him", wrapper.solvingStep:openDialogSteps()),
    "wrapper lost exact-match flag"
  )
end)

test("the quest accept button lights for exact and normal hints", function(t)
  local Step = t.env.require("src/steps/step")
  local WidgetHighlight = t.env.require("src/render/widgethighlight")
  -- the button part is a container with no text
  t.ui:open(t.env.id.Interface.QUEST_JOURNAL, { { staticID = 408 }, { staticID = 409, parent = 408, width = 200, height = 30 } })
  local function lit(step) return WidgetHighlight.acceptButton(step:openDialogSteps()) ~= nil end
  t:expect(lit(Step:new({}, "Normal"):addDialogStep("Accept Quest")), "normal hint missed the accept button")
  t:expect(lit(Step:new({}, "Exact"):addDialogStep("Accept Quest", true)), "exact hint missed the accept button")
  t:expect(not lit(Step:new({}, "Other"):addDialogStep("Help him", true)), "another answer lit the accept button")
end)

test:run()
