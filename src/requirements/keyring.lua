---Keyring requirement: check if a key is on a player's (One Small Favour) keyring
---We override the VarRequirement class even though we don't use its result to keep our value up to date
local VarRequirement = require("src/requirements/var")

---@enum (key) KeyChainKey
local KeyChainKey = {
  ["Brass key"] = 0,
  ["Shiny key"] = 1,
  ["Metal key"] = 2,
  ["Wrought iron key"] = 3,
  ["Dusty key"] = 4,
  ["Battered key"] = 5,
  ["Maze key"] = 6,
  ["Crystal-mine key"] = 8,
  ["Ancestral key"] = 9,
  ["Shortcut key"] = 11,
  ["New key"] = 12,
}

local function getKeyPresent(varValue, bit) return ((varValue & (1 << bit)) >> bit) == 1 end

---@class KeyringRequirement: VarRequirement
---@field keyBitPos integer?
local KeyringRequirement = setmetatable({}, VarRequirement)
KeyringRequirement.__index = KeyringRequirement

---@generic T: KeyringRequirement
---@param self T
---@param keyName KeyChainKey
---@return T
function KeyringRequirement:new(keyName)
  local f = VarRequirement.new(self, "FAVOUR_KEYRING", 0, "==", "VarPlayer", keyName .. " on your keyring")
  f.keyBitPos = KeyChainKey[keyName]
  if not f.keyBitPos then log("[KeyringRequirement] specified a non-existent key: " .. keyName) end

  return f
end

function KeyringRequirement:_check()
  if not self.keyBitPos then return false end

  if getKeyPresent(self.value, self.keyBitPos) then return true end
  return false
end

return KeyringRequirement
