-- Quest Helper (RS3) — plugin entry point.

local Manager = require("src/core/manager")
local manager = Manager:new()

manager.debug = true

manager:registerQuests(require("src/data/questroster"))

manager:start()

log("[quest-helper] loaded")
