local IfaceWalk = require("src/render/ifacewalk")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
-- Replaces the default "Choose an option" header with "your" to specify that it is indeed the players choice.
local function recolourTheHeader()
  for _, iface in ipairs({ id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }) do
    IfaceWalk.walk(iface, function(comp)
      local text = comp.content
      if type(text) ~= "string" then return end
      local verb, an, option = text:match("^(%a+) (%a+) (%a+)")
      if an == nil or an:lower() ~= "an" or option:lower() ~= "option" then return end
      local your = an == "AN" and "YOUR" or an == "An" and "Your" or "your"
      pcall(function() comp.content = verb .. " <col=990000>" .. your .. "</col>" .. text:sub(#verb + #an + 2) end)
    end)
  end
end

---@class ChoiceNpcStep: NpcStep
local ChoiceNpcStep = setmetatable({}, { __index = NpcStep })
ChoiceNpcStep.__index = ChoiceNpcStep

function ChoiceNpcStep:offerTheChoice() recolourTheHeader() end

---@return nil
function ChoiceNpcStep:updateDetection()
  NpcStep.updateDetection(self)
  self:offerTheChoice()
end

---@class ChoiceLocStep: LocStep
local ChoiceLocStep = setmetatable({}, { __index = LocStep })
ChoiceLocStep.__index = ChoiceLocStep

function ChoiceLocStep:offerTheChoice() recolourTheHeader() end

---@return nil
function ChoiceLocStep:updateDetection()
  LocStep.updateDetection(self)
  self:offerTheChoice()
end

return { npc = ChoiceNpcStep, loc = ChoiceLocStep }
