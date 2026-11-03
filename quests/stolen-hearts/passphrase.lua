local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")

---@class StolenHeartsPassphraseStep: Step
---@field passphrase VarRequirement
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
  s.passphrase = VarRequirement:new("OZAN1_LEELA_PASSPHRASE")
  return s
end

function StolenHeartsPassphraseStep:startUp()
  self.passphrase:register()
  local phrase = mapping[self.passphrase.value]
  if phrase then
    self:setText(formatStr("Tell Osman the passphrase '{}'", phrase))
    self:setDialogSteps({ phrase })
  end
  Step.startUp(self)
end

function StolenHeartsPassphraseStep:shutDown()
  self.passphrase:unregister()
  Step.shutDown(self)
end

return StolenHeartsPassphraseStep
