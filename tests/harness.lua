-- test("name", function(t) ... end) registers a test, test:run() runs them.
package.path = "./?.lua;" .. package.path
local Changed = require("tests/harness/changed")
local Context = require("tests/harness/context")
local files = require("tests/harness/files")
local loadVocab = require("tests/fake/vocab")
local sandbox = require("tests/fake/sandbox")

---@class QuestFile
---@field name string # the folder name
---@field path string # for require, without .lua

---@class RosterEntry
---@field name string
---@field path string
---@field configName string?

---@class RegisteredTest
---@field name string
---@field fn fun(t: TestContext)

---@class Harness
---@field private _tests RegisteredTest[]
---@field private _collecting boolean under runAll, files only register their tests
---@field private _prefix string?
---@field private _changed ChangedTests? what --changed picked
---@overload fun(name: string, fn: fun(t: TestContext))
local Harness = {}
Harness.__index = Harness

local function parseArgs()
  local filters, showLogs, changed = {}, false, nil
  if type(arg) ~= "table" then arg = { arg } end
  local i = 1
  while arg[i] do
    if arg[i] == "--logs" then
      showLogs = true
    elseif arg[i] == "--changed" then
      i = i + 1
      changed = arg[i]
    else
      filters[#filters + 1] = arg[i]
    end
    i = i + 1
  end
  return filters, showLogs, changed
end

---@param list string a file with one changed path a line
---@return ChangedTests?
local function readChanged(list)
  local paths = {}
  for path in io.lines(list) do
    paths[#paths + 1] = path
  end
  local changed = Changed.pick(paths)
  local names = {}
  for folder in pairs(changed and changed.quests or {}) do
    names[#names + 1] = folder
  end
  table.sort(names)
  print("testing " .. (changed and "only " .. table.concat(names, ", ") or "everything") .. "\n")
  return changed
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

local function preloadVocab()
  for _, name in ipairs(files.list("tests/fake/vocab/")) do
    local t = name:match("^(.+)%.csv$")
    if t then loadVocab(t) end
  end
end

---@param name string
---@param fn fun(t: TestContext)
function Harness:add(name, fn) table.insert(self._tests, { name = self._prefix and (self._prefix .. ": " .. name) or name, fn = fn }) end

---@param test RegisteredTest
---@param showLogs boolean
---@return boolean passed
function Harness:_runOne(test, showLogs)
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

---Runs the registered tests and exits 0 all passed, 1 some failed, 2 none matched.
function Harness:run()
  if self._collecting then return end
  preloadVocab()
  local filters, showLogs = parseArgs()

  local ran, failed = 0, 0
  for _, test in ipairs(self._tests) do
    if selected(test.name, filters) then
      ran = ran + 1
      if not self:_runOne(test, showLogs) then failed = failed + 1 end
    end
  end

  if sandbox.profile then printProfile() end
  if ran == 0 and self._changed then
    print("no test covers these changes")
    os.exit(0)
  elseif ran == 0 then
    print("no test matches " .. table.concat(filters, ", "))
    os.exit(2)
  end
  print(("\n%d run, %d failed"):format(ran, failed))
  os.exit(failed == 0 and 0 or 1)
end

---Runs all quests
function Harness:runAll()
  self._collecting = true
  local _, _, list = parseArgs()
  self._changed = list and readChanged(list)
  for _, name in ipairs(files.list("tests")) do
    if name:match("_test%.lua$") and (not self._changed or self._changed.tests[name]) then
      self._prefix = name:gsub("_test%.lua$", "")
      dofile("tests/" .. name)
    end
  end
  self._collecting, self._prefix = false, nil
  self:run()
end

---Every quests/<folder>/<name>.lua to test.
---@return QuestFile[]
function Harness:quests()
  local found = {}
  for _, folder in ipairs(files.list("quests")) do
    for _, file in ipairs(files.list("quests/" .. folder)) do
      local base = file:match("^(.+)%.lua$")
      if base and self:_covers(folder) then
        found[#found + 1] = {
          name = base == folder and folder or (folder .. "/" .. base),
          path = ("quests/%s/%s"):format(folder, base),
        }
      end
    end
  end
  return found
end

---@private
---@param folder string?
function Harness:_covers(folder) return not self._changed or self._changed.quests[folder] == true end

---The complete entries of src/data/questroster.lua to test.
---@return RosterEntry[]
function Harness:roster()
  local env = sandbox.new()
  local entries = {}
  for _, e in ipairs(sandbox.run(env.require, "src/data/questroster")) do
    if e.complete and e.path and self:_covers(e.path:match("^quests/([^/]+)/")) then
      entries[#entries + 1] = { name = e.name, path = e.path, configName = e.configName }
    end
  end
  return entries
end

-- one harness for the whole run, callable as test("name", fn)
local harness = setmetatable({ _tests = {}, _collecting = false }, {
  __index = Harness,
  __call = function(self, name, fn) self:add(name, fn) end,
}) --[[@as Harness]]

return harness
