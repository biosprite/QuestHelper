local Container = require("src/ui/overview/core/container")
local RequirementSubsection = require("src/ui/overview/nodes/requirement_subsection")
local RequirementsData = require("src/ui/overview/requirements_data")
local SkillRow = require("src/ui/overview/nodes/skill_row")

---The collapsible panel containing all the meta information about a helper
---@class MetaPanel: ContainerUI
---@field helper Helper
---@field onSelect fun(name: string)
---@field private _items RequirementSubsection
---@field private _recommended RequirementSubsection
---@field private _quests RequirementSubsection
---@field private _rewards RequirementSubsection
---@field private _general RequirementSubsection
---@field private _combat RequirementSubsection
---@field private _skill SkillRequirementRow
local MetaPanel = setmetatable({}, Container)
MetaPanel.__index = MetaPanel

---@param parent ui.ComponentCollection
---@return MetaPanel
function MetaPanel:new(parent, onSelect)
  local m = Container.new(self, parent)
  m.onSelect = onSelect

  m._items = RequirementSubsection:new(m.layer)
  m._recommended = RequirementSubsection:new(m.layer)
  m._quests = RequirementSubsection:new(m.layer, onSelect)
  m._rewards = RequirementSubsection:new(m.layer)
  m._general = RequirementSubsection:new(m.layer)
  m._combat = RequirementSubsection:new(m.layer)
  m._skill = SkillRow:new(m.layer)

  m:addChild(m._quests)
  m:addChild(m._skill)
  m:addChild(m._general)
  m:addChild(m._combat)
  m:addChild(m._items)
  m:addChild(m._recommended)
  --TODO: add a toggle for rewards (or everything?)
  --since it's usually too much to show
  -- m:addChild(m._rewards)

  return m
end

---@param helper Helper?
function MetaPanel:build(helper)
  helper = helper or self.helper
  if not helper then return end

  local questReqs = helper:getQuestRequirements()
  local skillReqs = helper:getSkillRequirements()
  local rewards = helper:getRewards()
  local itemReqs = helper:getRequiredItems()
  local itemRecommended = helper:getRecommendedItems()
  local generalReqs = helper:getGeneralRequirements()
  local combatReqs = helper:getCombatRequirements()

  self._quests:rebuild({ label = "Quest Requirements", rows = RequirementsData.rows(questReqs) })
  self._skill:rebuild({ label = "Skill Requirements", rows = RequirementsData.rows(skillReqs) })
  self._general:rebuild({ label = "General Requirements", rows = RequirementsData.rows(generalReqs) })
  self._items:rebuild({ label = "Items Required", rows = RequirementsData.rows(itemReqs) })
  self._recommended:rebuild({ label = "Items Recommended", rows = RequirementsData.rows(itemRecommended, true) })
  -- self._rewards:rebuild({ label = "Rewards", rows = RequirementsData.rows(rewards), variant = "reward" })
  self._combat:rebuild({ label = "Enemies to Defeat", rows = RequirementsData.rows(combatReqs), variant = "combat" })

  self:restack()

  self.helper = helper
end

function MetaPanel:onRequirementsChanged() self:rebuild() end

return MetaPanel
