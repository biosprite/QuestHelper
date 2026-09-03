local Manager = require("src/core/manager")
local manager = Manager:new()

manager.debug = true

manager:registerQuests(require("src/data/questroster"))

---Client lifecycle hook: runs when the plugin is disabled or reloaded.
---Defined before start() so a failure in there still leaves a teardown hook.
function PluginShutdown()
  manager:stop()
end

manager:start()

log("[quest-helper] loaded")
