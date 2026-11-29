local test = require("tests/harness")

---A part that is met or not
---@param t TestContext
---@param text string
---@param met boolean
---@return Requirement
local function part(t, text, met)
  local r = t.env.require("src/requirements/requirement"):new(text)
  r.check = function() return met end
  r.indeterminate = function() return false end
  return r
end

---Rope and bucket, no bucket
---@param t TestContext
---@param logic "AND"|"OR"|"NOR"
---@param name string?
---@return Composite
local function tools(t, logic, name)
  local Logic = t.env.require("src/requirements/logic")
  return Logic[logic](part(t, "Rope", true), part(t, "Bucket", false)):setName(name)
end

---@param t TestContext
local function start(t)
  t:boot()
  t:login()
end

---@param t TestContext
---@param reqs Requirement[]
---@return ReqRow[]
local function rows(t, reqs) return t.env.require("src/ui/overview/requirements_data").rows(reqs) end

test("a named composite lists its parts in the main panel", function(t)
  start(t)
  local row = rows(t, { tools(t, "AND", "Tools") })[1]
  t:expect(row.text == "Tools", "the row is not the composite's name")
  t:expect(row.parts and #row.parts == 2, "the parts were not listed")
  t:expect(row.parts[1].text == "Rope" and row.parts[2].text == "Bucket", "the parts are out of order")
  t:expect(row.parts[1].met == true and row.parts[2].met == false, "the parts lost their own met state")
  t:expect(row.open == true, "an unmet composite starts closed")
end)

test("a met composite starts closed", function(t)
  start(t)
  local row = rows(t, { tools(t, "OR", "Tools") })[1]
  t:expect(row.parts and row.open == false, "a met composite starts open")
end)

test("an unnamed or negated composite stays one line", function(t)
  start(t)
  local Logic = t.env.require("src/requirements/logic")
  local list = rows(t, { tools(t, "AND"), Logic.NOR(part(t, "Rope", false)):setName("No rope") })
  t:expect(#list == 2 and not list[1].parts and not list[2].parts, "split a composite the step panel keeps whole")
end)

test("a dropdown's parts get none of their own", function(t)
  start(t)
  local Logic = t.env.require("src/requirements/logic")
  local outer = Logic.AND(part(t, "Saw", true), tools(t, "AND", "Tools")):setName("Kit")
  local row = rows(t, { outer })[1]
  t:expect(row.parts and #row.parts == 2 and not row.parts[2].parts, "nested a dropdown inside a dropdown")
end)

test("clicking a dropdown in the main panel folds its parts away", function(t)
  start(t)
  local composite = tools(t, "AND", "Tools")
  local drawn, clicks = {}, {}
  local TextLayout = t.env.require("src/ui/text_layout")
  local drawWrapped = TextLayout.drawWrapped
  TextLayout.drawWrapped = function(parent, cfg, x, y, width, text, ...)
    drawn[#drawn + 1] = text
    return drawWrapped(parent, cfg, x, y, width, text, ...)
  end
  local RequirementRow = t.env.require("src/ui/overview/nodes/requirement_row")
  RequirementRow.addOnClick = function(_, fun) clicks[#clicks + 1] = fun end

  local Subsection = t.env.require("src/ui/overview/nodes/requirement_subsection")
  local section = Subsection:new(t.env.ui.Layer.new(), nil, { alwaysOpen = true })
  section:rebuild({ label = "Items Required", rows = rows(t, { composite }) })
  local shown = table.concat(drawn, "|")
  t:expect(shown:find("- Tools", 1, true) and shown:find("Bucket", 1, true), "the open dropdown did not show its parts: " .. shown)
  t:expect(#clicks == 1, ("%d clickable rows, expected the dropdown alone"):format(#clicks))

  drawn = {}
  clicks[1]()
  shown = table.concat(drawn, "|")
  t:expect(shown:find("+ Tools", 1, true) and not shown:find("Bucket", 1, true), "the click did not fold it: " .. shown)
end)
