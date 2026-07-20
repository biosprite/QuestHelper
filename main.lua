-- Quest Helper (RS3) — plugin entry point.

local Manager = require("src/core/manager")
local manager = Manager:new()

manager.debug = true
manager.widget:setInterfaceId(1188)

manager:registerQuests(require("src/data/questroster"))

local Containers = require("src/game/containers")
Containers.backpack:setInterfaceId(1473)
Containers.backpack:save()
Containers.toolbelt:setInterfaceId(1944)
Containers.toolbelt:save()

manager:start()

log("[quest-helper] loaded")
