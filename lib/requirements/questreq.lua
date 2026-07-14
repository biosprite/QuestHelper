-- Quest-prerequisite requirement: "player has completed <quest>".
local Class = require("lib/class")
local Requirement = require("lib/requirements/requirement")

---@class (exact) QuestRequirement: Requirement
---@field super Requirement
---@field new fun(...): QuestRequirement
---@field questName string
local QuestRequirement = Class(Requirement)

local provider = nil

function QuestRequirement.setStateProvider(fn) provider = fn end

function QuestRequirement.getStateProvider() return provider end

function QuestRequirement:init(questName, text)
  QuestRequirement.super.init(self, text or questName)
  self.questName = questName
end

function QuestRequirement:state()
  if provider == nil then return "unknown" end
  local ok, s = pcall(provider, self.questName)
  return (ok and s) or "unknown"
end

function QuestRequirement:check() return self:state() == "complete" end

function QuestRequirement:indeterminate() return self:state() == "unknown" end

return QuestRequirement
