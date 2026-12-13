local WidgetTracker = require("src/ui/widget_tracker")
prettyui = WidgetTracker.wrap(prettyui)

require("src/core/settings").load()
require("src/core/gear_preferences").load()
local APIHost = require("src/core/api")
local BankFilter = require("src/game/bankfilter")
local Manager = require("src/core/manager")
local manager = Manager:new()
local bankFilter = BankFilter.new(function() return manager.activeHelper end)

manager.debug = true

manager:registerMultiple(require("src/data/questroster"))

---Client lifecycle hook: runs when the plugin is disabled or reloaded.
function PluginShutdown()
  APIHost.stop()
  bankFilter:stop()
  manager:stop()
  WidgetTracker.release()
end

manager:start()
bankFilter:start()
APIHost.start(manager)

log("[quest-helper] loaded")

return APIHost.API
