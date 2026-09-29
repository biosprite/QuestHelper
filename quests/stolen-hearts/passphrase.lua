local Step = require("src/steps/step")

---@class StolenHeartsPassphraseStep: Step
local StolenHeartsPassphraseStep = setmetatable({}, Step)
StolenHeartsPassphraseStep.__index = StolenHeartsPassphraseStep

local mapping = {
  [0] = "Hamzanama",
  [1] = "Kakolookiyam",
  [2] = "Scheherazade",
  [3] = "Zomorrodnegar",
}

---@param helper Helper
function StolenHeartsPassphraseStep:new(helper)
  local s = Step.new(self, helper, "Watch the cutscene and tell Osman the passphrase (?)")

  local v = var.VarPlayer.OZAN1_LEELA_PASSPHRASE
  if v and v.value then
    local t = mapping[v.value]
    if t then
      s:_setPhrase(t)
      return s
    end
  end

  -- not found (yet)
  Event.VarTransmit.Subscribe("ozan1-passphrase", function(e)
    if e.var.configName == "OZAN1_LEELA_PASSPHRASE" and mapping[e.newValue] then
      s:_setPhrase(mapping[e.newValue])
      Event.VarTransmit.Unsubscribe("ozan1-passphrase")
    elseif e.var.configName == "OZAN_PERM_VARP1" then
      v = var.VarPlayer.OZAN1_LEELA_PASSPHRASE
      if v and v.value and mapping[v.value] then
        s:_setPhrase(mapping[v.value])
        Event.VarTransmit.Unsubscribe("ozan1-passphrase")
      end
    end
  end)

  return s
end

function StolenHeartsPassphraseStep:_setPhrase(t)
  self:setText(formatStr("Tell Osman the passphrase '{}'", t))
  self:addDialogStep(t)
end

function StolenHeartsPassphraseStep:shutDown()
  Event.VarTransmit.Unsubscribe("ozan1-passphrase")
  Step.shutDown(self)
end

return StolenHeartsPassphraseStep
