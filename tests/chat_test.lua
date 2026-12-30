local test = require("tests/harness")

local HOT = "<col=ffffff>Your unfinished item is at full heat: Steel chainbody. Use the anvil."
local SLIGHTLY = "<col=FF0000>Your item has cooled down slightly. It will be slightly harder to work.</col>"
local COLD = "<col=FF0000>Your item has cooled down significantly. It's a lot slower to work.</col>"

---@param t TestContext
---@param line string
local function say(t, line) t.game.fire("ChatMessage", { chatMessage = line, chatType = 109 }) end

---@param t TestContext
---@return integer
local function chatSubs(t)
  local n = 0
  for _, sub in ipairs(t.game.subscribers()) do
    if sub == "ChatMessage:questhelper:chat-requirement" then n = n + 1 end
  end
  return n
end

test("a chat requirement stays met until a clearing line", function(t)
  t:boot()
  local Chat = t.env.require("src/requirements/chat")
  local hot = Chat:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  local once = Chat:new("is at full heat")
  hot:register()
  once:register()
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

  hot:unregister()
  once:unregister()
end)

test("chat requirements share one subscription and only listen while registered", function(t)
  t:boot()
  local Chat = t.env.require("src/requirements/chat")
  local a, b = Chat:new("is at full heat"), Chat:new("is at full heat")

  t:expect(chatSubs(t) == 0, "new() subscribed eagerly")
  say(t, HOT)
  t:expect(not a:_check() and not b:_check(), "unregistered requirement saw chat")

  a:register()
  a:register()
  b:register()
  t:expect(chatSubs(t) == 1, "should share one ChatMessage subscription")

  a:unregister()
  say(t, HOT)
  t:expect(a:_check() and b:_check(), "still-referenced requirement missed chat")

  a:unregister()
  b:unregister()
  t:expect(chatSubs(t) == 0, "left subscribed after unregister")
end)

test("shutting down a quest early leaks no chat listener", function(t)
  t:restore("Doric's Task I (miniquest)")
  t:boot()
  t:login()
  local q = t:quest("quests/dorics-task-i/dorics-task-i")
  t:tick(1)

  say(t, HOT)
  t:expect(q.heated:_check(), "watched chat requirement missed chat")

  t:shutdown()
  t:expectNothingSubscribed()
end)
