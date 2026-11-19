local test = require("tests/harness")

local ROSTER = test:roster()
local QUEST, OTHER = ROSTER[1], ROSTER[2]

---@param t TestContext
local function api(t) return t.env.require("main") end

---@param t TestContext
---@return integer
local function idOf(t, entry) return t.env.config.Quest[entry.configName].id end

test("listQuests gives every guided quest's id and name", function(t)
  t:boot()
  local listed = {}
  for _, q in ipairs(api(t).listQuests()) do
    listed[q.id] = q.name
  end
  for _, e in ipairs(ROSTER) do
    t:expect(listed[idOf(t, e)] == e.name, ("%s is missing or misnamed"):format(e.name))
  end
end)

test("a quest is found by its id only, and an unknown one is refused", function(t)
  t:boot()
  t:login()
  local qh = api(t)
  t:expect(qh.hasQuest(idOf(t, QUEST)), "not found by id")
  t:expect(not qh.hasQuest(QUEST.configName), "found by configName")
  t:expect(not qh.hasQuest(-1), "an unknown id was found")
  t:expect(not qh.openQuest(-1), "an unknown id was accepted")
  t:tick(1)
  t:expect(t.saved.activeEntry == nil, "a quest was started anyway")
end)

test("openQuest switches to the quest", function(t)
  t:restore(OTHER.name)
  t:boot()
  t:login()
  t:expect(api(t).openQuest(idOf(t, QUEST)), "the request was refused")
  t:tick(1)
  t:expect(t:quest(QUEST.path)._running, "the quest is not running")
  t:expect(not t:quest(OTHER.path)._running, "the previous quest still runs")
end)

test("openQuest from the lobby opens the quest once in game", function(t)
  t:boot()
  t:expect(api(t).openQuest(idOf(t, QUEST)), "the request was refused")
  t:login()
  t:tick(1)
  t:expect(t:quest(QUEST.path)._running, "the quest did not start once in game")
end)

test("openQuest on the active quest keeps its progress and shows the overview", function(t)
  t.env.require("src/core/settings").keepAssistanceSettings()
  t:restore(QUEST.name)
  t:boot()
  t:login()
  local UI = t.env.require("src/ui/main")
  t:expect(not UI.mainVisible, "the overview was already open")
  local q = t:quest(QUEST.path)
  local top = q.topStep
  api(t).openQuest(idOf(t, QUEST))
  t:tick(1)
  t:expect(q._running and q.topStep == top, "the active quest was restarted")
  t:expect(UI.mainVisible, "the overview was not shown")
end)

test("a handle kept after Quest Helper shuts down answers no", function(t)
  t:boot()
  t:login()
  local qh = api(t)
  local id = idOf(t, QUEST)
  t:shutdown()
  t:expect(not qh.hasQuest(id), "hasQuest still says yes")
  t:expect(#qh.listQuests() == 0, "listQuests still lists quests")
  t:expect(not qh.openQuest(id), "openQuest still accepts requests")
end)

test("a second openQuest before the first opens replaces it", function(t)
  t:boot()
  local qh = api(t)
  t:expect(qh.openQuest(idOf(t, OTHER)), "the first request was refused")
  t:expect(qh.openQuest(idOf(t, QUEST)), "the second request was refused")
  t:login()
  t:tick(1)
  t:expect(t:quest(QUEST.path)._running, "the latest quest did not open")
  t:expect(not t:quest(OTHER.path)._running, "the replaced request opened")
end)
