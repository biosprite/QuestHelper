-- Quest Helper (RS3) — plugin entry point.

-- Disable all vars, meaning steps will not be automatically advancing
VARS_DISABLED = false

-- TODO: not sure
VARCLIENT_VALUE_ENABLED = true

local QuestManager = require("lib/core/questmanager")

local manager = QuestManager.new()

manager:loadRoster(require("lib/data/questroster"))

manager.debug = true

manager.widget:setInterfaceId(1188)

local Containers = require("lib/game/containers")
Containers.backpack:setInterfaceId(1473)
Containers.backpack:save()
Containers.toolbelt:setInterfaceId(1944)
Containers.toolbelt:save()

if manager.debug then
  local _log = log
  log = function(...)
    _log(...)
    local parts = {}
    for i = 1, select("#", ...) do
      parts[i] = tostring((select(i, ...)))
    end
    pcall(function() manager.console:capture(table.concat(parts, " ")) end)
  end
end

manager:start()

log("[quest-helper] loaded " .. #manager.quests .. " quest helper(s)")

return { ok = true }
