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

test("a category's icon is its lowest item id", function(t)
  local categories = { [700] = 77, [300] = 77, [9000] = 88 }
  rawset(t.env.config.Obj, "FromID", function(objectID) return { category = categories[objectID] or -1 } end)
  local ItemRequirement = t.env.require("src/requirements/item")
  t:expect(ItemRequirement:category("Some", 77):getDisplayItemId() == 300, "category 77 should show item 300")
  t:expect(ItemRequirement:category("Other", 88):getDisplayItemId() == 9000, "category 88 should show item 9000")
  t:expect(ItemRequirement:category("None", 99):getDisplayItemId() == nil, "a category with no items shows none")
end)

test("a quest's state comes from its config", function(t)
  local QuestHelper = t.env.require("src/core/helpers/quest")
  local State = t.env.require("src/types").HelperState
  t:expect(QuestHelper.stateOf({ hasFinishedQuest = true, hasStartedQuest = true }) == State.COMPLETED, "finished")
  t:expect(QuestHelper.stateOf({ hasFinishedQuest = false, hasStartedQuest = true }) == State.IN_PROGRESS, "started")
  t:expect(QuestHelper.stateOf({ hasFinishedQuest = false, hasStartedQuest = false }) == State.NOT_STARTED, "not started")
end)
