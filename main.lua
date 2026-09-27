local Settings = require("src/core/settings")
Settings.load()
require("src/core/gear_preferences").load()
local BankFilter = require("src/game/bankfilter")
local Manager = require("src/core/manager")
local manager = Manager:new()
local bankFilter = BankFilter.new(function() return manager.activeHelper end)

manager.debug = true

manager:registerMultiple(require("src/data/questroster"))

---Client lifecycle hook: runs when the plugin is disabled or reloaded.
---Defined before start() so a failure in there still leaves a teardown hook.
function PluginShutdown()
  bankFilter:stop()
  manager:stop()
end

manager:start()
bankFilter:start()

log("[quest-helper] loaded")
