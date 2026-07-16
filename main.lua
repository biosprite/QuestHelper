-- Quest Helper (RS3) — plugin entry point.

-- Disable all vars, meaning steps will not be automatically advancing
VARS_DISABLED = false

-- TODO: not sure
VARCLIENT_VALUE_ENABLED = true

local Manager = require("src/core/manager")

local manager = Manager.new()

--Load quests etc here

manager.debug = true
manager.widget:setInterfaceId(1188)

manager:register("quest", {
  name = "aTest",
  path = "quests-new/test",
  implementation = "class",
})
manager:register("quest", {
  name = "Cook's Assistant",
  path = "quests-new/cooks-assistant",
  implementation = "class",
})

manager:registerTableQuests(require("src/data/questroster"))

local Containers = require("src/game/containers")
Containers.backpack:setInterfaceId(1473)
Containers.backpack:save()
Containers.toolbelt:setInterfaceId(1944)
Containers.toolbelt:save()

-- if manager.debug then
--   local _log = log
--   log = function(...)
--     _log(...)
--     local parts = {}
--     for i = 1, select("#", ...) do
--       parts[i] = tostring((select(i, ...)))
--     end
--     pcall(function() manager.console:capture(table.concat(parts, " ")) end)
--   end
-- end

manager:start()

log("[quest-helper] loaded")
