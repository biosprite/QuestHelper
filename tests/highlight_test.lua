local test = require("tests/harness")

local INVENTORY, DIALOGUE = 1, 2
local LOGS, TINDERBOX, COINS = 1511, 590, 995
local EMPTY = -1

-- an inventory highlight is a layer with a rectangle in it
local PER_SLOT = 2
-- right-click icons go here; none drawn
local OVERLAY = { drawTopIcon = function() end }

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

test:run()
