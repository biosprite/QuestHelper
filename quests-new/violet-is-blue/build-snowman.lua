local LocStep = require("src/steps/loc")
local snowman = require("quests-new/violet-is-blue/snowman")

---What the snowman in front of you still needs. A started one is read off its state var, which
---names the snowman too; an untouched one has no var, so the loc standing there answers.
---@class BuildSnowman: LocStep
local BuildSnowman = setmetatable({}, { __index = LocStep })
BuildSnowman.__index = BuildSnowman

---@return string? stage, integer? which
function BuildSnowman:nextStage()
  for i, name in ipairs(snowman.STATE_VARS) do
    local v = var.VarPlayer[name]
    if v ~= nil and type(v.value) == "number" then
      local text = snowman.STAGE_TEXT[v.value]
      if text ~= nil then return text, i end
    end
  end
  return nil, nil
end

function BuildSnowman:getActiveText()
  local stage, which = self:nextStage()
  if stage ~= nil then return "Snowman " .. which .. ": " .. stage end

  local here = {}
  for _, e in ipairs(LocStep.resolve(self)) do
    here[e.configID] = true
  end
  for _, s in ipairs(snowman.STAGES) do
    if here[s[1]] then return s[2] end
  end
  return LocStep.getActiveText(self)
end

return BuildSnowman
