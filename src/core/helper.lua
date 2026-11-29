local Crafting = require("src/requirements/crafting")
local IronmanRequirement = require("src/requirements/ironman")
local Requirement = require("src/requirements/requirement")
local Section = require("src/section")
local Types = require("src/types")

---@class Helper
---@field name string
---@field topStep Step? The active root step. This step can have children (leafs), e.g. with conditional steps
---@field steps Step[]
---@field private _allReqs Requirement[]
---@field private _makersTop Step?
---@field private _makers table<integer, Step>?
---@field private _active {tick: integer, top: Step?, leaf: Step?, reqs: Requirement[], recs: Requirement[], needed: StillNeeded[]?}?
local Helper = {}
Helper.__index = Helper

---@generic T
---@param self T
---@param name any
---@return T
function Helper:new(name)
  local h = setmetatable({}, self)
  h.steps = {}
  h.name = name
  return h
end

---Static helper function to get some basic info to display in
---the UI without having to fully load and parse the helper
---@param _ any
---@return HelperInfo
function Helper.getHelperInfo(_)
  return {
    name = "Unknown",
    alphabeticName = "Unknown",
    state = Types.HelperState.UNKNOWN,
  }
end

function Helper:_consolidateAllReqs()
  -- each requirement once
  local result, seen = {}, {}
  for _, t in ipairs({
    self:getGeneralRequirements(),
    self:getSkillRequirements(),
    self:getItemList("required"),
    self:getItemList("recommended"),
    self:getRewards(),
    self:getWatchedRequirements(),
  }) do
    for _, req in ipairs(t) do
      if not seen[req] then
        seen[req] = true
        result[#result + 1] = req
      end
    end
  end

  self._allReqs = result
end

---@return boolean
function Helper:start() return true end
function Helper:stop() end
function Helper:tick() end

function Helper:getAlphabeticName() return self.name end

function Helper:getPercentComplete() return 0 end

---@return HelperState
function Helper:getState() return Types.HelperState.UNKNOWN end

---@return Requirement[]
function Helper:getGeneralRequirements() return {} end
---@return QuestRequirement[]
function Helper:getQuestRequirements() return {} end
---@return SkillRequirement[]
function Helper:getSkillRequirements() return {} end
---@return ItemRequirement[]
function Helper:getRequiredItems() return {} end
---@return ItemRequirement[]
function Helper:getRecommendedItems() return {} end
---What requireRunes or recommendRunes marked
---@param _which ItemListName
---@return Requirement[]
function Helper:getMarkedItems(_which) return {} end

---Its own items, then the marked ones
---@param which ItemListName
---@return Requirement[]
function Helper:getItemList(which)
  local own = which == "required" and self:getRequiredItems() or self:getRecommendedItems()
  local marked = self:getMarkedItems(which)
  if #marked == 0 then return own end

  ---@type Requirement[]
  local out, listed = { table.unpack(own) }, {}
  for _, req in ipairs(own) do
    listed[req] = true
  end
  for _, req in ipairs(marked) do
    if not listed[req] then out[#out + 1] = req end
  end
  return out
end

---Everything marked :ironman(), skills before items
---@return Requirement[]
function Helper:getIronmanRequirements()
  local out = {}
  for _, list in ipairs({
    self:getGeneralRequirements(),
    self:getSkillRequirements(),
    self:getItemList("required"),
    self:getItemList("recommended"),
  }) do
    local _, ironmen = IronmanRequirement.split(list)
    table.move(ironmen, 1, #ironmen, #out + 1, out)
  end
  return out
end

---@return Requirement[]
function Helper:getCombatRequirements() return {} end
---@return Reward[]
function Helper:getRewards() return {} end
---@return Requirement[]
function Helper:getWatchedRequirements() return {} end
---Requirements that only show or hide sidebar rows
---@return Requirement[]
function Helper:getRowRequirements() return {} end
---Requirements listed on the sidebar's sections
---@return Requirement[]
function Helper:getSectionRequirements() return {} end

---@return Requirement[]
function Helper:getAllRequirements()
  if not self._allReqs then self:_consolidateAllReqs() end
  return self._allReqs
end

---@return boolean
function Helper:isComplete() return false end
---@return string?
function Helper:getCompletionNote() return nil end
---@return string?
function Helper:getWarning() return nil end
---@return boolean
function Helper:isStarted() return false end

---@return string?
function Helper:getReplayAction() return nil end
function Helper:startReplay() end

function Helper:getCurrentLeaf()
  if not self.topStep then return nil end
  local a = self.topStep:getActiveStep()

  return a
end

---This stage's makes() steps by product.
---@return table<integer, Step>
function Helper:getMakers()
  if self._makers == nil or self.topStep ~= self._makersTop then
    self._makersTop, self._makers = self.topStep, self.topStep and Crafting.makersUnder(self.topStep) or {}
  end
  return self._makers
end

---@param list Requirement[]
---@param own table<Requirement, boolean> the leaf's
---@param credit table<ItemRequirement, number>
---@return Requirement[]
local function withoutUsedUp(list, own, credit)
  local out = {}
  for _, r in ipairs(list) do
    local item = r:asItem()
    if own[r] or not item or (credit[item] or 0) < item.qty then out[#out + 1] = r end
  end
  return out
end

---@param path Step[] top first
---@param makers table<integer, Step>
---@return Requirement[] requirements
---@return Requirement[] recommended
local function collect(path, makers)
  local reqs, recs, seen = {}, {}, {}
  for i = #path, 1, -1 do
    for _, r in ipairs(path[i]:getRequirements()) do
      if not seen[r] then
        reqs[#reqs + 1], seen[r] = r, true
      end
    end
    for _, r in ipairs(path[i]:getRecommended()) do
      if not seen[r] then
        recs[#recs + 1], seen[r] = r, true
      end
    end
  end
  if #path < 2 then return reqs, recs end

  local leaf, own = path[#path], {}
  for _, list in ipairs({ leaf:getRequirements(), leaf:getRecommended() }) do
    for _, r in ipairs(list) do
      own[r] = true
    end
  end
  local credit = Crafting.usedUp(Crafting.itemsOf(reqs), makers)
  return withoutUsedUp(reqs, own, credit), withoutUsedUp(recs, own, credit)
end

---Requirements along the active path, leaf first. Worked out once a tick.
---@return Requirement[] requirements
---@return Requirement[] recommended
function Helper:getActiveRequirements()
  local path, step = {}, self.topStep
  while step do
    path[#path + 1] = step
    step = step:getActiveChild()
  end

  local memo, tick, leaf = self._active, Requirement.tick(), path[#path]
  if memo and memo.tick == tick and memo.top == self.topStep and memo.leaf == leaf then return memo.reqs, memo.recs end
  local reqs, recs = collect(path, self:getMakers())
  self._active = { tick = tick, top = self.topStep, leaf = leaf, reqs = reqs, recs = recs }
  return reqs, recs
end

---Items the active path still needs, summed. Shared by the slot and cost rows.
---@return StillNeeded[]
function Helper:getStillNeeded()
  local reqs = self:getActiveRequirements()
  local memo = self._active
  ---@cast memo -nil
  if not memo.needed then memo.needed = Crafting.stillNeeded(Crafting.itemsOf(reqs), self:getMakers()) end
  return memo.needed
end

---@param overlay Overlay
function Helper:render(overlay)
  local leaf = self:getCurrentLeaf()
  if leaf then leaf:render(overlay) end
end

function Helper:getSections()
  local ordered = {}
  local keys = {}

  for k in pairs(self.steps) do
    keys[#keys + 1] = k
  end

  table.sort(keys)

  for _, k in ipairs(keys) do
    ordered[#ordered + 1] = self.steps[k]
  end

  return { Section:new("Walkthrough", ordered, {}, {}) }
end

return Helper
