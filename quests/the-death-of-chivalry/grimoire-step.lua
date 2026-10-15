local DetailedStep = require("src/steps/detailed")
local IfaceWalk = require("src/render/ifacewalk")

---Reading the grimoire is what puts the player's own three words on screen, so the page is scraped
---while the step is up rather than once: the book can be opened and closed at any point.
---@class GrimoireStep: DetailedStep
local GrimoireStep = setmetatable({}, DetailedStep)
GrimoireStep.__index = GrimoireStep

---The three words are per player and only ever on the grimoire's open page, so the chant steps read
---it through here too. Only believed at three, or a half-drawn book overwrites it.
---@param helper TheDeathOfChivalry
function GrimoireStep.readPage(helper)
  local seen, phrases = {}, {}
  IfaceWalk.walk(id.Interface.OWEN1_SPELLBOOK2, function(comp)
    local text = comp.content
    if type(text) ~= "string" or not text:find("^%u%l+ %u%l+ %u%l+$") or seen[text] then return end
    seen[text] = true
    phrases[#phrases + 1] = text
  end)
  if #phrases == 3 then helper.incantation = phrases end
end

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param ... Requirement
---@return T
function GrimoireStep:new(helper, text, ...) return DetailedStep.new(self, helper, text, nil, ...) end

function GrimoireStep:readThePage()
  GrimoireStep.readPage(self.helper --[[@as TheDeathOfChivalry]])
end

function GrimoireStep:updateDetection()
  DetailedStep.updateDetection(self)
  self:readThePage()
end

return GrimoireStep
