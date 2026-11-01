local test = require("tests/harness")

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
  t:restore("Creature of Fenkenstrain")
  t:boot()
  t:login()
  t:expectLog("started: Creature of Fenkenstrain")
  t:tick(100)
  t:shutdown()
  t:expectNothingSubscribed()
  t:expectNoShapesLeft()
end)

test.run()
