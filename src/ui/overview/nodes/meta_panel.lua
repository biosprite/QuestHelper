local Container = require("src/ui/overview/core/container")
local IronmanRequirement = require("src/requirements/ironman")
local RequirementSubsection = require("src/ui/overview/nodes/requirement_subsection")
local RequirementsData = require("src/ui/overview/requirements_data")
local Settings = require("src/core/settings")
local SkillRow = require("src/ui/overview/nodes/skill_row")

---The collapsible panel containing all the meta information about a helper
---@class MetaPanel: ContainerUI
---@field helper Helper
---@field onSelect fun(name: string)
---@field private _items RequirementSubsection
---@field private _recommended RequirementSubsection
---@field private _ironman RequirementSubsection
---@field private _wasIronman boolean?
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
  m._ironman = RequirementSubsection:new(m.layer)
  m._quests = RequirementSubsection:new(m.layer, onSelect, { alwaysOpen = true })
  m._rewards = RequirementSubsection:new(m.layer)
  m._general = RequirementSubsection:new(m.layer)
  m._combat = RequirementSubsection:new(m.layer)
  m._skill = SkillRow:new(m.layer)

  m:addChild(m._quests)
  m:addChild(m._general)
  m:addChild(m._skill)
  m:addChild(m._items)
  m:addChild(m._recommended)
  m:addChild(m._ironman)
  m:addChild(m._combat)
  m:addChild(m._rewards)

  return m
end

---@param helper Helper?
---@param changedOnly boolean?
function MetaPanel:build(helper, changedOnly)
  helper = helper or self.helper
  if not helper then return end

  -- the :ironman() ones get their own section
  local forEveryone = IronmanRequirement.forEveryone
  local questReqs = helper:getQuestRequirements()
  local skillReqs = forEveryone(helper:getSkillRequirements())
  local rewards = helper:getRewards()
  local itemReqs = forEveryone(helper:getItemList("required"))
  local itemRecommended = forEveryone(helper:getItemList("recommended"))
  local generalReqs = forEveryone(helper:getGeneralRequirements())
  local combatReqs = helper:getCombatRequirements()

  self._quests:rebuild({ label = "Quest Requirements", rows = RequirementsData.rows(questReqs) }, changedOnly)
  self._skill:rebuild({ label = "Skill Requirements", rows = RequirementsData.rows(skillReqs) }, changedOnly)
  self._general:rebuild({ label = "General Requirements", rows = RequirementsData.rows(generalReqs) }, changedOnly)
  self._items:rebuild({ label = "Items Required", rows = RequirementsData.rows(itemReqs) }, changedOnly)
  self._recommended:rebuild({ label = "Items Recommended", rows = RequirementsData.rows(itemRecommended) }, changedOnly)

  -- ironmen, or everyone with the setting on
  local ironman = IronmanRequirement._check()
  local flipped = helper ~= self.helper or ironman ~= self._wasIronman
  if flipped then self._ironman.opened = ironman end
  self._wasIronman = ironman
  local ironmanRows = {}
  if ironman or Settings.get("ironmanForAll") then
    ironmanRows = RequirementsData.rows(helper:getIronmanRequirements(), false, { skillNames = true })
  end
  self._ironman:rebuild({ label = "Ironman Requirements", rows = ironmanRows }, changedOnly and not flipped)
  self._combat:rebuild({ label = "Enemies to Defeat", rows = RequirementsData.rows(combatReqs), variant = "combat" }, changedOnly)
  self._rewards:rebuild({ label = "Rewards", rows = RequirementsData.rows(rewards, true), variant = "reward" }, changedOnly)

  self:restack()

  self.helper = helper
end

---@param refreshText boolean? rebuilds every list, changed or not
function MetaPanel:onRequirementsChanged(refreshText) self:build(nil, not refreshText) end

return MetaPanel
