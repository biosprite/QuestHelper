-- test("name", function(t) ... end) registers a test, test.run() runs them.
package.path = "./?.lua;" .. package.path
local Context = require("tests/harness/context")
local files = require("tests/harness/files")
local loadVocab = require("tests/fake/vocab")
local sandbox = require("tests/fake/sandbox")

local tests = {}
local collecting, prefix = false, nil

local function parseArgs()
  local filters, showLogs = {}, false
  for _, a in ipairs(arg) do
    if a == "--logs" then
      showLogs = true
    else
      filters[#filters + 1] = a
    end
  end
  return filters, showLogs
end

local function selected(name, filters)
  if #filters == 0 then return true end
  for _, f in ipairs(filters) do
    if name:find(f, 1, true) then return true end
  end
  return false
end

local function printLogs(logs, all)
  local from = all and 1 or math.max(1, #logs - 9)
  for i = from, #logs do
    print("      | " .. logs[i])
  end
end

local function printProfile()
  local rows, total = {}, 0
  for where, n in pairs(sandbox.profile) do
    rows[#rows + 1] = { where = where, n = n }
    total = total + n
  end
  table.sort(rows, function(a, b) return a.n > b.n end)
  print("\nbusiest lines (share of samples):")
  for i = 1, math.min(20, #rows) do
    print(("  %5.1f%%  %s"):format(rows[i].n * 100 / total, rows[i].where))
  end
end

---@return boolean passed
local function runOne(test, showLogs)
  local t = Context.new()
  local ok, err = pcall(test.fn, t)
  if ok and #t.game.forbidden > 0 then
    ok, err = false, t.game.forbidden[1]
  end

  if ok then
    print("ok    " .. test.name)
  else
    local message = tostring(err):gsub("\n", "\n      ")
    print(("FAIL  %s\n      during %s: %s"):format(test.name, t.current or "setup", message))
  end
  if showLogs or not ok then printLogs(t.game.logs, showLogs) end
  return ok
end

---Runs the registered tests and exits: 0 all passed, 1 some failed, 2 none matched.
local function run()
  if collecting then return end

  --load vocab outside of timed so it doesn't count towards profiled
  for _, name in ipairs(files.list("tests/fake/vocab/")) do
    local t = name:match("^(.+)%.csv$")
    if t then loadVocab(t) end
  end

  local filters, showLogs = parseArgs()

  local ran, failed = 0, 0
  for _, test in ipairs(tests) do
    if selected(test.name, filters) then
      ran = ran + 1
      if not runOne(test, showLogs) then failed = failed + 1 end
    end
  end

  if sandbox.profile then printProfile() end
  if ran == 0 then
    print("no test matches " .. table.concat(filters, ", "))
    os.exit(2)
  end
  print(("\n%d run, %d failed"):format(ran, failed))
  os.exit(failed == 0 and 0 or 1)
end

---Loads every tests/*_test.lua, then runs all their tests as one suite.
local function runAll()
  collecting = true
  for _, name in ipairs(files.list("tests")) do
    if name:match("_test%.lua$") then
      prefix = name:gsub("_test%.lua$", "")
      dofile("tests/" .. name)
    end
  end
  collecting, prefix = false, nil
  run()
end

---@class QuestFile
---@field name string the folder name
---@field path string

---Every quests/<name>/<name>.lua.
---@return QuestFile[]
local function quests()
  local found = {}
  for _, name in ipairs(files.list("quests")) do
    local path = ("quests/%s/%s"):format(name, name)
    if files.exists(path .. ".lua") then found[#found + 1] = { name = name, path = path } end
  end
  return found
end

---@class RosterEntry
---@field name string
---@field path string
---@field configName string?

---The complete entries of src/data/questroster.lua.
---@return RosterEntry[]
local function roster()
  local env = sandbox.new()
  local entries = {}
  for _, e in ipairs(sandbox.run(env.require, "src/data/questroster")) do
    if e.complete and e.path then entries[#entries + 1] = { name = e.name, path = e.path, configName = e.configName } end
  end
  return entries
end

---@class Harness
---@field run fun() # runs this file's tests and exits
---@field runAll fun() # runs every tests/*_test.lua and exits
---@field quests fun(): QuestFile[]
---@field roster fun(): RosterEntry[]
---@overload fun(name: string, fn: fun(t: TestContext))
local Harness = setmetatable({ run = run, runAll = runAll, quests = quests, roster = roster }, {
  __call = function(_, name, fn) tests[#tests + 1] = { name = prefix and (prefix .. ": " .. name) or name, fn = fn } end,
}) --[[@as Harness]]

return Harness
