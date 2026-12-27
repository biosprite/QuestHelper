local test = require("tests/harness")

-- every space tried, as measureParagraph used to
local function everySplit(width, text, availableW)
  local lines, leftover, remaining = 1, width(text), text
  while leftover > availableW do
    local last
    for pos in remaining:gmatch("()%s") do
      if width(remaining:sub(1, pos - 1)) <= availableW then last = pos end
    end
    if not last then return lines + 1, leftover end
    remaining = remaining:sub(last + 1)
    leftover, lines = width(remaining), lines + 1
  end
  return lines, leftover
end

test("wrapped text measures the same with fewer width calls", function(t)
  local calls = 0
  rawset(t.env.utils, "CalcTextWidth", function(_, s)
    calls = calls + 1
    return #s * 6
  end)
  local TextLayout = t.env.require("src/ui/text_layout")
  local text = "Speak to the Duke of Lumbridge on the first floor of the castle, then go down to the cellar and "
    .. "search the crates by the stairs"
  for _, w in ipairs({ 40, 90, 150, 300, 2000 }) do
    calls = 0
    local lines, left = TextLayout.measureWrapped(0, text, w)
    local made = calls
    local before = 0
    local wantLines, wantLeft = everySplit(function(s)
      before = before + 1
      return #s * 6
    end, text, w)
    t:expect(
      lines == wantLines and left == wantLeft,
      ("width %d: %d lines, %d left over, want %d and %d"):format(w, lines, left, wantLines, wantLeft)
    )
    t:expect(made <= before, ("width %d: %d width calls, %d before"):format(w, made, before))
  end
end)

---Fakes the item list, some with a category
---@param t TestContext
---@param categories table<integer, integer>
---@param last integer
---@return fun(): integer looked items read since the last call
local function fakeItems(t, categories, last)
  local looked = 0
  rawset(t.env.config.Obj, "FromID", function(objectID)
    looked = looked + 1
    return objectID <= last and { category = categories[objectID] or -1 } or nil
  end)
  return function()
    local n = looked
    looked = 0
    return n
  end
end

test("a category quests use has its icon at once", function(t)
  local looked = fakeItems(t, {}, 5000)
  local hatchet = t.env.require("src/requirements/item"):category("Hatchet", t.env.id.Category.WEAPON_AXE)
  t:expect(hatchet:getDisplayItemId() == t.env.id.Obj.IRON_AXE, "no hatchet icon")
  t.env.require("src/game/category_icons").search()
  t:expect(looked() == 0, "searched for an icon it has")
end)

test("any other category shows its lowest item, looked up over many frames", function(t)
  local looked = fakeItems(t, { [700] = 77, [300] = 77, [9000] = 88 }, 9500)
  local ItemRequirement = t.env.require("src/requirements/item")
  local CategoryIcons = t.env.require("src/game/category_icons")
  local some, other = ItemRequirement:category("Some", 77), ItemRequirement:category("Other", 88)
  local none = ItemRequirement:category("None", 99)

  CategoryIcons.search()
  t:expect(looked() == 0, "read items with no icon wanted")
  t:expect(not some:getDisplayItemId() and not other:getDisplayItemId() and not none:getDisplayItemId(), "an icon before the search")
  t:expect(looked() == 0, "asking for an icon read items")

  local frames, finds, read = 0, 0, 0
  repeat
    if CategoryIcons.search() then finds = finds + 1 end
    read = looked()
    t:expect(read <= 1024, ("read %d items in one frame"):format(read))
    frames = frames + 1
  until read == 0 or frames > 200
  t:expect(read == 0, "still looking long after the last item")
  t:expect(some:getDisplayItemId() == 300, "category 77 should show item 300")
  t:expect(other:getDisplayItemId() == 9000, "category 88 should show item 9000")
  t:expect(none:getDisplayItemId() == nil, "a category with no items shows none")
  t:expect(finds == 2, ("reported %d finds, want 2"):format(finds))
  CategoryIcons.search()
  t:expect(looked() == 0, "asking for a missing icon started the search again")
end)

test("a category's icon shows in the open list once found", function(t)
  local quest = test:roster()[1]
  fakeItems(t, { [1349] = 77 }, 5000)
  t.env.require("src/core/settings").keepAssistanceSettings()
  t:restore(quest.name)
  local hatchet = t.env.require("src/requirements/item"):category("Hatchet", 77)
  rawset(t:quest(quest.path), "getItemList", function(_, kind) return kind == "required" and { hatchet } or {} end)
  t:boot()
  t:login()

  local UI = t.env.require("src/ui/main")
  UI:setWindowVisible("main", true)
  local function shown() return UI.overview.contentRoot._metaPanel._items._drawn.rows[1] end
  t:expect(shown().text == "Hatchet" and shown().item == nil, "want the row without its icon first")
  t:tick(1)
  t:expect(shown().item == 1349, "the icon did not show")
end)

test("a quest's state comes from its config", function(t)
  local QuestHelper = t.env.require("src/core/helpers/quest")
  local State = t.env.require("src/types").HelperState
  t:expect(QuestHelper.stateOf({ hasFinishedQuest = true, hasStartedQuest = true }) == State.COMPLETED, "finished")
  t:expect(QuestHelper.stateOf({ hasFinishedQuest = false, hasStartedQuest = true }) == State.IN_PROGRESS, "started")
  t:expect(QuestHelper.stateOf({ hasFinishedQuest = false, hasStartedQuest = false }) == State.NOT_STARTED, "not started")
end)

test("the map marker is only redrawn while the map is open", function(t)
  local added, removed = 0, 0
  rawset(t.env, "HintList", {
    AddPolygon = function()
      added = added + 1
      return true
    end,
    RemovePolygon = function() removed = removed + 1 end,
  })
  t.env.var.VarClient.WORLDMAP_ZOOM.value = 100
  local hints = t.env.require("src/render/native_hints").new()
  local coord = t.env.CoordGrid.new(0, 50, 50, 32, 34)
  local function draw(open)
    for _ = 1, 100 do
      hints:beginFrame(0.02)
      hints:worldMapTarget("map", coord, open)
      hints:endFrame()
    end
  end
  -- an outline and eight facets
  draw(false)
  t:expect(added == 9 and removed == 0, ("closed: %d added, %d removed over 100 frames"):format(added, removed))
  draw(true)
  t:expect(added > 9, "the marker stopped pulsing on an open map")
  t:expect(added - removed == 9, ("%d polygons left on the map"):format(added - removed))
end)

-- the client makes a new object for each parent read
test("the menu over a window does not climb it without a journal open", function(t)
  local QuestMenu = t.env.require("src/game/questmenu")
  local Subquests = t.env.require("src/game/subquests")
  local climbs = 0
  local function part(depth)
    return setmetatable({ interfaceID = 1473, staticID = depth }, {
      __index = function(_, k)
        if k ~= "parent" then return nil end
        climbs = climbs + 1
        return depth > 0 and part(depth - 1) or nil
      end,
    })
  end
  local menu = QuestMenu:new()
  menu.subquests = Subquests.new({}, {}, {})
  local hovered, reads = part(12), 0
  local entry = setmetatable({ actionEntryType = 1 }, {
    __index = function(_, k)
      if k ~= "componentData" then return nil end
      reads = reads + 1
      return { component = hovered }
    end,
  })
  t:expect(menu:_resolve(entry) == nil, "a backpack slot was taken for a quest")
  t:expect(climbs == 0, ("%d parents read"):format(climbs))
  t:expect(reads == 1, ("the entry's component was read %d times"):format(reads))
end)

test("an item count is right on the very next frame", function(t)
  t:restore("Cook's Assistant")
  t:boot()
  t:login()
  local q = t:quest("quests/cooks-assistant/cooks-assistant")
  local item
  for _, r in ipairs(q:getAllRequirements()) do
    item = item or r:asItem()
  end
  local UI, refreshes = t.env.require("src/ui/main"), 0
  local refresh = UI.onRequirementsChanged
  UI.onRequirementsChanged = function(...)
    refreshes = refreshes + 1
    return refresh(...)
  end
  local function frame()
    t.game.logicTick = t.game.logicTick + 1
    t.game.fire("Logic", { logicTick = t.game.logicTick })
  end
  for _ = 1, 20 do
    frame()
  end
  for held = 1, 3 do
    t.game.inventory:give("INV", item.ids[1], 1)
    refreshes = 0
    frame()
    t:expect(item:inventoryCount() == held, ("%s counted with %d held"):format(tostring(item:inventoryCount()), held))
    frame()
    t:expect(refreshes > 0, ("the windows were not told of item %d"):format(held))
  end
  t.game.inventory:clear("INV")
  frame()
  t:expect(item:inventoryCount() == 0, "dropped items were still counted")
end)

test("an inventory is looked up once a tick", function(t)
  local Container, Requirement = t.env.require("src/game/container"), t.env.require("src/requirements/requirement")
  local Inventory, LOGS = t.env.Inventory, 1511
  local find, finds = Inventory.Find, 0
  rawset(Inventory, "Find", function(inv)
    finds = finds + 1
    return find(inv)
  end)
  local bank = Container:new("BANK")
  for _ = 1, 10 do
    t:expect(bank:count(LOGS) == nil, "a closed bank gave a count")
  end
  t:expect(finds == 1, ("%d lookups of a closed bank in a tick"):format(finds))

  t.game.inventory:open("BANK", 100)
  t.game.inventory:give("BANK", LOGS, 3)
  Requirement.beginTick()
  finds = 0
  for _ = 1, 10 do
    t:expect(bank:count(LOGS) == 3, "the open bank was not counted")
  end
  t:expect(finds == 1, ("%d lookups for 10 counts in a tick"):format(finds))
  Requirement.beginTick()
  bank:count(LOGS)
  t:expect(finds == 2, "the next tick did not look again")

  t.game.inventory:close("BANK")
  t:expect(bank:count(LOGS) == nil, "the closed bank was still counted")
  t.game.inventory:open("BANK", 100)
  t.game.inventory:give("BANK", LOGS, 7)
  Requirement.beginTick()
  t:expect(bank:count(LOGS) == 7, "the reopened bank kept its old count")
end)

test("a walk repeated next tick sees the interface as it is now", function(t)
  local INVENTORY, LOGS, COINS = 1, 1511, 995
  local walk = t.env.require("src/render/ifacewalk")
  local function objects(tick)
    walk.beginTick(tick)
    local found = {}
    walk.walk(INVENTORY, function(comp) found[#found + 1] = comp.associatedObjectID end)
    return table.concat(found, ",")
  end
  t.ui:openInventory(INVENTORY, { LOGS, COINS, LOGS })
  local full = objects(1)
  t:expect(objects(1) == full, "the same tick walked differently")
  t.ui:close(INVENTORY)
  t:expect(objects(2) == "", "a closed interface still had components")
  t.ui:openInventory(INVENTORY, { COINS })
  t:expect(objects(3) == tostring(COINS), "the shorter interface kept old components: " .. objects(3))
end)

test("a list is only rebuilt when it reads differently", function(t)
  local Node = t.env.require("src/ui/overview/core/node")
  local builds = 0
  local node = Node:new(t.env.ui.Layer.new())
  node.build = function() builds = builds + 1 end
  local function data(met) return { label = "Items", rows = { { text = "Rope", met = met }, { text = "Bucket" } } } end
  node:rebuild(data(false))
  node:rebuild(data(false), true)
  t:expect(builds == 1, "the same rows were built again")
  node:rebuild(data(true), true)
  t:expect(builds == 2, "a changed row was not built")
  node:rebuild(data(nil), true)
  t:expect(builds == 3, "a row losing its answer was not built")
  node:rebuild(data(nil))
  t:expect(builds == 4, "a full rebuild was skipped")
end)

test("the sidebar catches up when its window opens", function(t)
  t.env.require("src/core/settings").keepAssistanceSettings()
  t:restore("Cook's Assistant")
  t:boot()
  t:login()
  local UI = t.env.require("src/ui/main")
  local refreshes = {}
  UI.overview.onRequirementsChanged = function(_, refreshText) refreshes[#refreshes + 1] = tostring(refreshText) end
  UI:setWindowVisible("main", false)
  UI:onRequirementsChanged()
  UI:onRequirementsChanged()
  t:expect(#refreshes == 0, "a closed sidebar was rebuilt")
  UI:setWindowVisible("main", true)
  t:expect(table.concat(refreshes, ",") == "true", "opening it refreshed " .. table.concat(refreshes, ","))
  UI:onRequirementsChanged()
  t:expect(#refreshes == 2, "an open sidebar was not refreshed")
end)

test("branches shared by many steps are searched once for what they make", function(t)
  local Crafting = t.env.require("src/requirements/crafting")
  local looked = 0
  local function step(children, product)
    return {
      products = product and { [product] = true },
      getChildSteps = function()
        looked = looked + 1
        return children
      end,
    }
  end
  local far, near = step({}, 1), step({}, 1)
  local layer = { far }
  -- 45,000 ways down to 450 steps
  for _ = 1, 3 do
    local above = {}
    for i = 1, 150 do
      above[i] = step(layer)
    end
    layer = above
  end
  layer[#layer + 1] = near
  local at = os.clock()
  local makers = Crafting.makersUnder(step(layer))
  local seconds = os.clock() - at
  t:expect(makers[1] == near, "a farther step was taken over the nearest one")
  t:expect(looked == 453, ("453 steps were looked at %d times"):format(looked))
  t:expect(seconds < 1, ("searching 453 steps took %.1f seconds"):format(seconds))
end)

test("the windows are redrawn once for a step change, and only where it shows", function(t)
  t:restore("Cook's Assistant")
  t.saved["ui-visible"] = { main = true, detail = true }
  t:boot()
  t:login()
  local UI, Detail = t.env.require("src/ui/main"), t.env.require("src/ui/detail")
  local StepList = t.env.require("src/ui/overview/nodes/step_list")
  local StepRow = t.env.require("src/ui/overview/nodes/step_row")
  local function frame()
    t.game.logicTick = t.game.logicTick + 1
    t.game.fire("Logic", { logicTick = t.game.logicTick })
  end
  for _ = 1, 10 do
    frame()
  end

  local redraws, builds = 0, 0
  local onStepChanged = UI.overview.onStepChanged
  UI.overview.onStepChanged = function(...)
    redraws = redraws + 1
    return onStepChanged(...)
  end
  local buildBody = Detail.buildBody
  Detail.buildBody = function(...)
    builds = builds + 1
    return buildBody(...)
  end
  for _ = 1, 5 do
    UI:onStepChanged()
  end
  t:expect(redraws == 0, "a window was redrawn before the next frame")
  frame()
  frame()
  t:expect(redraws == 1, ("the sidebar was redrawn %d times"):format(redraws))
  t:expect(builds == 0, "the step window was rebuilt for the same step")

  local rows = {}
  for i = 1, 30 do
    rows[i] = { text = "Step " .. i, status = i == 3 and "current" or "todo" }
  end
  local built, build = 0, StepRow.build
  StepRow.build = function(self)
    built = built + 1
    self.height = 10
  end
  local list = StepList:new(t.env.ui.Layer.new())
  list:rebuild(rows, true)
  t:expect(built == 30 and list.height == 300, ("%d rows built, %d high"):format(built, list.height))
  local after = {}
  for i = 1, 28 do
    after[i] = { text = rows[i].text, status = i == 4 and "current" or "todo" }
  end
  built = 0
  list:rebuild(after, true)
  t:expect(built == 2, ("%d rows rebuilt for the step left and the one reached"):format(built))
  t:expect(list.height == 280, ("%d high with two rows gone"):format(list.height))
  StepRow.build = build
end)

test("the sidebar shows a section's new steps after a step change", function(t)
  t:restore("Cook's Assistant")
  t.saved["ui-visible"] = { main = true, detail = true }
  t:boot()
  t:login()
  local SectionsList = t.env.require("src/ui/overview/nodes/section_list")
  local SectionNode = t.env.require("src/ui/overview/nodes/section_node")
  local shown = {}
  SectionNode.build = function(_, data) shown[data.header] = #data.steps end
  local function step(text, visible)
    local s = { visible = visible ~= false }
    s.getText = function() return { text } end
    s.isVisible = function() return s.visible end
    s.getActiveStep = function() return s end
    s._activeBranch = function() return s end
    s.getSubSteps = function() return {} end
    return s
  end
  local first, second, later = step("One"), step("Two"), step("Three", false)
  local sections = {
    { header = "Start", steps = { first, second }, requirements = {}, recommended = {} },
    { header = "End", steps = { step("Four"), later }, requirements = {}, recommended = {} },
  }
  local helper = { topStep = first, getSections = function() return sections end }
  helper.getCurrentLeaf = function() return helper.topStep end
  local list = SectionsList:new(t.env.ui.Layer.new())
  list:build(helper)
  t:expect(shown.Start == 2 and shown.End == 1, "the sections were not built")
  later.visible, helper.topStep = true, second
  list:onStepChanged()
  t:expect(shown.End == 2, ("the last section shows %d of its 2 steps"):format(shown.End))
end)
