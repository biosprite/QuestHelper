local test = require("tests/harness")

local QUEST = test:roster()[1] -- some dummy quest to test the engine with

---@param t TestContext
local function playSession(t)
  t:boot()
  t:login()
  t:tick(100)
  t:logout()
  t:login()
  t:tick(10)
  t:shutdown()
  t:expectNothingSubscribed()
  t:expectNoShapesLeft()
end

test("a member plays a session", playSession)

test("a free to play player plays a session", function(t)
  t.world.members = false
  playSession(t)
end)

test("a session inside a region", function(t)
  t.world.region = true
  playSession(t)
end)

test("the saved quest starts again on login", function(t)
  t:restore(QUEST.name)
  t:boot()
  t:login()
  t:expectLog("started: " .. QUEST.name)
  t:tick(100)
  t:shutdown()
  t:expectNothingSubscribed()
end)

test("the active quest is active again after a restart", function(t)
  t:restore(QUEST.name)
  t:boot()
  t:login()
  t:expect(t:quest(QUEST.path).steps, "the quest did not start on the first boot")
  t:expect(t.saved.activeEntry == QUEST.name, "the plugin did not save the active quest")

  t:shutdown()
  t:expect(t.saved.activeEntry == QUEST.name, "shutting down forgot the active quest")
  t:reboot()
  t:boot()
  t:login()

  t:expect(t:quest(QUEST.path).steps, "the quest was not active again after the restart")
  t:shutdown()
  t:expectNothingSubscribed()
end)

test("logging out pauses the active quest and logging in resumes it", function(t)
  t:restore(QUEST.name)
  t:boot()
  t:login()
  local q = t:quest(QUEST.path)
  t:expect(q._running, "the quest did not start on login")

  t:logout()
  t:expect(not q._running, "the quest still runs after logging out")
  t:login()
  t:expect(q._running, "the quest did not resume after logging in again")

  t:tick(10)
  t:shutdown()
  t:expectNothingSubscribed()
  t:expectNoShapesLeft()
end)

test:run()
