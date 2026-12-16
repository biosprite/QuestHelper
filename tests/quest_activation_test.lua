---Difference with quests_test.lua is that this one actually activates the quests and sets each step as active for a few ticks
local StepCost = require("tests/harness/cost")
local test = require("tests/harness")

-- for one frame; the garbage counts the fake game's too
local MS_LIMIT, KB_LIMIT = 3, 250
local WARNINGS = { "invalid top step", "failed to start entry", "no named entry" }

local function sortedKeys(steps)
  local keys = {}
  for key in pairs(steps) do
    keys[#keys + 1] = key
  end
  table.sort(keys, function(a, b)
    if type(a) == "number" and type(b) == "number" then return a < b end
    return tostring(a) < tostring(b)
  end)
  return keys
end

local function hasMethod(v, name)
  local ok, f = pcall(function() return v[name] end)
  return ok and type(f) == "function"
end

local function isStep(v) return type(v) == "table" and hasMethod(v, "startUp") and hasMethod(v, "shutDown") end

local function collectSteps(value, out, depth)
  if type(value) ~= "table" or depth > 3 then return end
  if isStep(value) then
    out[value] = true
    return
  end
  for _, v in pairs(value) do
    collectSteps(v, out, depth + 1)
  end
end

local function children(step)
  local found = {}
  for key, v in pairs(step) do
    if key ~= "helper" and key ~= "parent" then collectSteps(v, found, 1) end
  end
  return found
end

---Makes step the quest's top step
local function activate(q, step)
  if q.topStep then q.topStep:shutDown() end
  q.topStep = step
  step:startUp()
end

local function stepNames(q)
  local names = {}
  for name, v in pairs(q) do
    if type(name) == "string" and name ~= "topStep" and isStep(v) then names[v] = name end
  end
  return names
end

---Ticks the active step, which must stay cheap
local function tick(t, name)
  local frames = t.game.LOGIC_PER_SERVER_TICK
  local function run() t:step(name .. ": tick", t.game.tick, 1) end
  local ms, kb = t.cost:measure(frames, run)
  if ms <= MS_LIMIT and kb <= KB_LIMIT then return end

  -- the first frames load things
  ms, kb = t.cost:measure(frames, run)
  if ms > MS_LIMIT then
    t:fail(("costs the client %.1f ms a frame, the limit is %g\n%s"):format(ms, MS_LIMIT, t.cost:explain(frames, run)))
  elseif kb > KB_LIMIT then
    t:fail(("makes %.0f KB of garbage a frame, the limit is %g"):format(kb, KB_LIMIT))
  end
end

---Starts every step starting from 'step', ticks it.
local function activateBranches(t, q, step, label, names, seen)
  local list = {}
  for child in pairs(children(step)) do
    if not seen[child] then list[#list + 1] = { step = child, name = names[child] or (label .. " > ?") } end
  end
  table.sort(list, function(a, b) return a.name < b.name end)

  for _, child in ipairs(list) do
    seen[child.step] = true
    t:step("start " .. child.name, activate, q, child.step)
    tick(t, child.name)
    activateBranches(t, q, child.step, child.name, names, seen)
  end
end

for _, entry in ipairs(test:roster()) do
  test(entry.name, function(t)
    t.cost = StepCost.watch(t)
    t:restore(entry.name)
    t:boot()
    t:login()

    local q = t:quest(entry.path)
    t:expect(q.steps, "the quest did not start on login")
    local names, seen = stepNames(q), {}

    if q.masterQuestVar then
      for _, key in ipairs(sortedKeys(q.steps)) do
        t:setProgress(q, key)
        t:expect(q.topStep, ("progress %s shows no step"):format(tostring(key)))

        local top = q.topStep
        local name = names[top] or ("progress " .. tostring(key))
        tick(t, name)
        seen[top] = true
        activateBranches(t, q, top, name, names, seen)
      end
    end

    t:shutdown()
    t:expectNothingSubscribed()
    t:expectNoShapesLeft()
    t:expectNoLog(WARNINGS)
  end)
end

test:run()
