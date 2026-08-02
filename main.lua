-- Quest Helper (RS3) — plugin entry point.

local Manager = require("src/core/manager")
local manager = Manager:new()

manager.debug = true

manager:registerQuests(require("src/data/questroster"))

local Containers = require("src/game/containers")
Containers.backpack:setInterfaceId(1473)
Containers.backpack:save()
Containers.toolbelt:setInterfaceId(1944)
Containers.toolbelt:save()
Containers.equipment:setInterfaceId(1464)
Containers.equipment:save()

manager:start()

log("[quest-helper] loaded")
