local sandbox = require("tests/fake/sandbox")

---What a test receives: one fresh plugin world and the steps to drive it.
---@class TestContext
---@field env table # the plugin's globals, e.g. t.env.id.Obj.LOGS
---@field game FakeGame
---@field world FakeWorld
---@field player FakePlayer
---@field shapes FakeShapes
---@field saved table<string, any> # the PersistentDB contents
---@field ui FakeInterfaces
---@field current string? # the step running now, named when the test fails
---@field cost StepCost? # set by the tests that price a step
local Context = {}
Context.__index = Context

---@return TestContext
function Context.new()
  math.randomseed(1)
  local env, game = sandbox.new()
  local t = setmetatable({ env = env }, Context)
  t:_use(game)
  return t
end

function Context:_use(game)
  self.game, self.world, self.player, self.saved, self.ui = game, game.world, game.player, game.saved, game.interfaces
  self.shapes = game.shapes
end

---Runs f as a named step, under the time limit.
---@param name string
---@param f function
function Context:step(name, f, ...)
  self.current = name
  return sandbox.run(f, ...)
end

---@param message string
function Context:fail(message) error(message, 0) end

---@param ok any
---@param message string
function Context:expect(ok, message)
  if not ok then self:fail(message) end
end

--
-- the plugin's lifecycle
--

function Context:boot() self:step("boot", self.env.require, "main") end
function Context:login() self:step("login", self.game.setGameState, "GAME") end
function Context:logout() self:step("logout", self.game.setGameState, "LOGIN") end

---@param n integer? # server ticks; each is its own step, so a failure names the tick
function Context:tick(n)
  n = n or 1
  for i = 1, n do
    self:step(("tick %d of %d"):format(i, n), self.game.tick, 1)
  end
end

---@param name string # a VarPlayer name from the vocab
function Context:setVar(name, value) self:step(("setVar %s = %s"):format(name, tostring(value)), self.game.setVar, name, value) end

function Context:shutdown()
  self.current = "shutdown"
  local shutdown = rawget(self.env, "PluginShutdown")
  self:expect(type(shutdown) == "function", "main.lua defines no PluginShutdown")
  self:step("shutdown", shutdown)
end

---A new plugin instance on the same saved data, as after restarting the client. Shut down first.
function Context:reboot()
  local saved = self.saved
  local env, game = sandbox.new()
  for k, v in pairs(saved) do
    game.saved[k] = v
  end
  self.env = env
  self:_use(game)
  self.current = "reboot"
end

---Saves a quest as the active one, so booting restores it the way the plugin does.
---@param name string # as in the roster
function Context:restore(name)
  self.saved.activeEntry = name
  self.saved.activeEntryType = "quest"
end

--
-- checks
--

---@param text string # found anywhere in a log line
function Context:expectLog(text)
  self.current = ("expectLog %q"):format(text)
  for _, line in ipairs(self.game.logs) do
    if line:find(text, 1, true) then return end
  end
  self:fail(("no log line contains %q"):format(text))
end

---@param texts string[] # e.g. warnings that do not crash
function Context:expectNoLog(texts)
  self.current = "expectNoLog"
  for _, line in ipairs(self.game.logs) do
    for _, text in ipairs(texts) do
      if line:find(text, 1, true) then self:fail(("log has %q: %s"):format(text, line)) end
    end
  end
end

function Context:expectNothingSubscribed()
  self.current = "expectNothingSubscribed"
  local left = self.game.subscribers()
  self:expect(#left == 0, "still subscribed: " .. table.concat(left, ", "))
end

function Context:expectNoShapesLeft()
  self.current = "expectNoShapesLeft"
  local left = self.shapes:leftovers()
  self:expect(#left == 0, "still alive: " .. table.concat(left, ", "))
end

---The quest object the plugin itself uses, once it is loaded.
---@param path string
---@return table
function Context:quest(path)
  local q = self:step("load " .. path, self.env.require, path)
  return q
end

---Sets a quest's master var and sends the VarTransmit
---@param q table from t:quest
---@param value integer
function Context:setProgress(q, value)
  local v = q.masterQuestVar and q.masterQuestVar.varPlayer
  self:expect(v, ("%s has no master var"):format(tostring(q.name)))
  local old = v.value
  v.value = value
  self:step(("progress %d"):format(value), self.game.fire, "VarTransmit", { var = v, oldValue = old, newValue = value })
end

return Context
