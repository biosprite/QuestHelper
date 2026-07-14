-- ObjectStep: highlight a scenery object (a "loc") to interact with.
local Class = require("lib/class")
local DetailedQuestStep = require("lib/steps/detailedqueststep")

local ObjectStep = Class(DetailedQuestStep)

function ObjectStep:init(helper, locIds, coord, text, ...)
  ObjectStep.super.init(self, helper, coord, text, ...)
  self.locIds = type(locIds) == "table" and locIds or { locIds }
end

function ObjectStep:addAlternateObjects(...)
  for _, id in ipairs({ ... }) do
    self.locIds[#self.locIds + 1] = id
  end
  return self
end

return ObjectStep
