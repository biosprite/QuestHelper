local Requirement = require("src/requirements/requirement")

---@alias BankSeenCache {ids: table<integer, integer>, categories: table<integer, integer>}

---A BankRequirement checks whether we know the status of the player's bank.
---This usually is the case the first time the player opens the bank; from this point
---on we cache the contents and update the contents upon next bank opening
---
---NOTE: this only works when there has been at least 1 item requirement that tried to check the bank,
---as the cache is otherwise still empty
---@class BankRequirement: Requirement
---@field private _seen table<string, boolean>
---@field private _invTypeCfg string
local BankRequirement = setmetatable({
  _seen = {},
}, Requirement)
BankRequirement.__index = BankRequirement

---Init the caches for the bankrequirement; should be called once at startup
---@param invType InvType
function BankRequirement.setSeen(invType) BankRequirement._seen[invType.configName] = true end

---@generic T: BankRequirement
---@param self T
---@param invType InvType?  defaults to config.Inv.BANK
---@return T
function BankRequirement:new(invType, name)
  invType = invType or config.Inv.BANK
  name = name or "Bank"

  if invType.configName ~= config.Inv.BANK and invType.configName ~= config.Inv.METAL_BANK then
    log("[BankRequirement] the invtype is not yet supported since we're not caching anything yet: ", invType.configName)
  end

  local w = Requirement.new(self, formatStr("{} known to QH", name))
  w._invTypeCfg = invType.configName

  return w
end

function BankRequirement:_check() return self._seen[self._invTypeCfg] == true end

return BankRequirement
