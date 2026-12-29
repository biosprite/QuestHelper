local files = require("tests/harness/files")

-- these two walk every quest
local QUEST_TESTS = { ["quests_test.lua"] = true, ["quest_activation_test.lua"] = true }

---@class ChangedTests
---@field quests table<string, boolean> quest folders to test
---@field tests table<string, boolean> files in tests/ to run

local M = {}

local function read(path)
  local file = assert(io.open(path, "r"))
  local text = file:read("a")
  file:close()
  return text
end

local function mentions(text, quests)
  for folder in text:gmatch("quests/([%w_-]+)/") do
    if quests[folder] then return true end
  end
  return false
end

---Every quest folder's code, by folder
local function questCode()
  local code = {}
  for _, folder in ipairs(files.list("quests")) do
    local parts = {}
    for _, name in ipairs(files.list("quests/" .. folder)) do
      if name:match("%.lua$") then parts[#parts + 1] = read("quests/" .. folder .. "/" .. name) end
    end
    code[folder] = table.concat(parts, "\n")
  end
  return code
end

---Adds quests loading a picked quest's files
local function addUsers(quests)
  local code = questCode()
  local added = true
  while added do
    added = false
    for folder, text in pairs(code) do
      if not quests[folder] and mentions(text, quests) then
        quests[folder] = true
        added = true
      end
    end
  end
end

---Picks the tests for some changed files
---@param paths string[]
---@return ChangedTests? # nil for all tests
function M.pick(paths)
  local picked = { quests = {}, tests = { ["quests_test.lua"] = true, ["quest_activation_test.lua"] = true } }
  for _, path in ipairs(paths) do
    local folder = path:match("^quests/([^/]+)/")
    local test = path:match("^tests/([^/]+_test%.lua)$")
    if folder then
      picked.quests[folder] = true
    elseif test and not QUEST_TESTS[test] then
      picked.tests[test] = true
    elseif path ~= "src/data/questroster.lua" and not path:match("%.md$") and not path:match("^resources/") then
      return nil
    end
  end

  addUsers(picked.quests)
  for _, name in ipairs(files.list("tests")) do
    if name:match("_test%.lua$") and mentions(read("tests/" .. name), picked.quests) then picked.tests[name] = true end
  end
  return picked
end

return M
