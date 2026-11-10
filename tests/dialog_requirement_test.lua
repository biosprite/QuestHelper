local test = require("tests/harness")

---@param t TestContext
---@param ifaceId integer
---@param text string
local function showBox(t, ifaceId, text)
  t:boot()
  t:login()
  t.ui:open(ifaceId, { { staticID = 2 }, { staticID = 3, parent = 2, content = text } })
end

---@param t TestContext
---@param substrings string[]
local function message(t, substrings) return t.env.require("src/requirements/dialog"):message(substrings, true, true) end

test("a line in the message box is read", function(t)
  showBox(t, 1186, "The old man looks away from you.")
  t:expect(message(t, { "looks away from you" }):_check(), "the message box line was missed")
end)

test("a line in the item box is read", function(t)
  showBox(t, 1189, "You find a fragment of cloth under the bed. It looks like<br>it's been torn from a larger piece")
  t:expect(message(t, { "it looks like it's been torn" }):_check(), "the item box line was missed")
end)

test("a message check costs one lookup per box", function(t)
  showBox(t, 1189, "You find a fragment of cloth under the bed.")
  local req = message(t, { "a line that is not on screen" })
  local calls = t.ui.calls
  local before = calls.GetComponent + calls.GetInterface
  req:_check()
  local spent = calls.GetComponent + calls.GetInterface - before
  t:expect(spent == 2, ("%d lookups, expected 2"):format(spent))
end)

test("text elsewhere on screen is not a message", function(t)
  showBox(t, 1477, "You find a fragment of cloth under the bed.")
  t:expect(not message(t, { "fragment of cloth" }):_check(), "the whole screen was read as a message")
end)

test:run()
