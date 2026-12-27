local test = require("tests/harness")

local HOT = "<col=ffffff>Your unfinished item is at full heat: Steel chainbody. Use the anvil."
local SLIGHTLY = "<col=FF0000>Your item has cooled down slightly. It will be slightly harder to work.</col>"
local COLD = "<col=FF0000>Your item has cooled down significantly. It's a lot slower to work.</col>"

---@param t TestContext
---@param line string
local function say(t, line) t.game.fire("ChatMessage", { chatMessage = line, chatType = 109 }) end

test("a chat requirement stays met until a clearing line", function(t)
  t:boot()
  local Chat = t.env.require("src/requirements/chat")
  local hot = Chat:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  local once = Chat:new("is at full heat")
  local function seen(when, wantHot, wantOnce)
    t:expect(hot:_check() == wantHot, "cleared, " .. when)
    t:expect(once:_check() == wantOnce, "latched, " .. when)
  end

  seen("before any line", false, false)
  say(t, COLD)
  seen("a clearing line first", false, false)
  say(t, HOT)
  seen("hot", true, true)
  say(t, SLIGHTLY)
  say(t, HOT)
  seen("still hot", true, true)
  say(t, COLD)
  seen("cold", false, true)
  say(t, HOT)
  say(t, "You finish smithing: Steel chainbody.")
  seen("finished", false, true)
end)
