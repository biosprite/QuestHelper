-- Quest Helper (RS3) — plugin entry point.

local Manager = require("src/core/manager")
local manager = Manager:new()

manager.debug = true

manager:registerQuests(require("src/data/questroster"))

manager:start()

---Client lifecycle hook: runs when the plugin is disabled or reloaded.
function PluginShutdown()
  manager:stop()
end

log("[quest-helper] loaded")
