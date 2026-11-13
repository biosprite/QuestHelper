local Container = require("src/ui/overview/core/container")
local RequirementsData = require("src/ui/overview/requirements_data")
local SectionNode = require("src/ui/overview/nodes/section_node")
local Style = require("src/ui/style")

---@param step Step
---@return string
local function stepText(step)
  for _, line in ipairs(step:getText()) do
    if line ~= "" then return line end
  end
  return ""
end

---@param step Step?
---@param leaf Step?
---@return boolean
local function stepIsCurrent(step, leaf)
  if not step or not leaf then return false end
  if step == leaf then return true end
  if step:getActiveStep() == leaf then return true end

  for _, sub in ipairs(step:getSubSteps()) do
    if sub == leaf or (sub.getActiveStep and sub:getActiveStep() == leaf) then return true end
  end

  return false
end

---@param sections Section[]
---@param top Step?
---@param leaf Step?
---@return integer? currentSectionIdx
---@return integer? currentStepIdx # 1-based index into the flattened step sequence across all sections
local function findCurrentRaw(sections, top, leaf)
  local active, current = {}, top
  while current and not active[current] do
    active[current] = true
    current = current:_activeBranch()
  end

  local overviewStep = top and top.overviewStep
  if overviewStep then
    local stepNb = 0
    for si, section in ipairs(sections) do
      for _, step in ipairs(section.steps) do
        stepNb = stepNb + 1
        if step == overviewStep then return si, stepNb end
      end
    end
  end

  local activeStepNb = 0
  for si, section in ipairs(sections) do
    for _, step in ipairs(section.steps) do
      activeStepNb = activeStepNb + 1
      if active[step] then return si, activeStepNb end
    end
  end

  -- shared routing conditionals make several rows resolve
  -- to the same leaf, so resolution alone would highlight the first of them
  local stepNb = 0
  for si, s in ipairs(sections) do
    for _, st in pairs(s.steps) do
      stepNb = stepNb + 1
      if st == top or st == leaf then return si, stepNb end
    end
  end
  stepNb = 0

  for si, s in ipairs(sections) do
    for _, st in pairs(s.steps) do
      stepNb = stepNb + 1
      if stepIsCurrent(st, leaf) then return si, stepNb end
    end
  end

  return nil, nil
end

---@param step Step
---@return boolean
local function isShown(step) return step:isVisible() and stepText(step) ~= "" end

---If the current step is hidden in the sidebar (e.g. puzzle phases with solvers off),
---move the highlight to the nearest visible step
---@param sections Section[]
---@param sectionIdx integer?
---@param stepIdx integer?
---@return integer? sectionIdx
---@return integer? stepIdx
local function snapToVisible(sections, sectionIdx, stepIdx)
  if not stepIdx then return sectionIdx, stepIdx end

  local flat = {}
  for si, section in ipairs(sections) do
    for _, st in ipairs(section.steps) do
      flat[#flat + 1] = { si, st }
    end
  end

  if flat[stepIdx] and isShown(flat[stepIdx][2]) then return sectionIdx, stepIdx end

  for i = stepIdx + 1, #flat do
    if isShown(flat[i][2]) then return flat[i][1], i end
  end
  for i = math.min(stepIdx - 1, #flat), 1, -1 do
    if isShown(flat[i][2]) then return flat[i][1], i end
  end
  return sectionIdx, stepIdx
end

local function findCurrent(sections, top, leaf)
  local si, idx = findCurrentRaw(sections, top, leaf)
  return snapToVisible(sections, si, idx)
end

---Builds the SectionNodeData for one section given the already-computed
---current section/step indices.
---This will be called every time any change happened in the helper, so ensure
---it's not too compute heavy. Only when a change is detected afterwards will the actual
---rebuild take place.
---@param section Section
---@param sectionIdx integer
---@param stepIdxOffset integer flattened step index of this section's first step, minus 1
---@param curSectionIdx integer?
---@param curStepIdx integer?
---@param showRequirements boolean
---@return SectionNodeData
local function buildSectionData(section, sectionIdx, stepIdxOffset, curSectionIdx, curStepIdx, showRequirements)
  local status = Style.SectionStatus.NORMAL
  local active = false

  if curSectionIdx then
    if sectionIdx < curSectionIdx then
      status = Style.SectionStatus.DONE
    elseif sectionIdx == curSectionIdx then
      status = Style.SectionStatus.CURRENT
      active = true
    end
  end

  local steps = {}
  local stepIdx = stepIdxOffset
  for _, st in ipairs(section.steps) do
    stepIdx = stepIdx + 1
    local txt = stepText(st)
    if txt == "" or not st:isVisible() then goto continue end

    local stepStatus = Style.StepStatus.TODO
    if curStepIdx and stepIdx < curStepIdx then
      stepStatus = Style.StepStatus.DONE
    elseif stepIdx == curStepIdx then
      stepStatus = Style.StepStatus.CURRENT
    end
    steps[#steps + 1] = { text = txt, status = stepStatus }

    ::continue::
  end

  return {
    header = section.header,
    status = status,
    showRequirements = showRequirements,
    itemsNeeded = showRequirements and RequirementsData.rows(section.requirements) or {},
    recommended = showRequirements and RequirementsData.rows(section.recommended, true) or {},
    steps = steps,
    sectionActive = active or not curSectionIdx,
  }
end

---@param sections Section[]
---@param stepIdx integer?
---@return integer? sectionIdx which section's steps contain the given flattened step index
local function sectionIndexForStepIdx(sections, stepIdx)
  if not stepIdx then return nil end
  local offset = 0
  for si, section in ipairs(sections) do
    offset = offset + #section.steps
    if stepIdx <= offset then return si end
  end
  return nil
end

---The collection of all sections, in turn with their steps and reqs
---@class SectionsList: ContainerUI
---@field private _helper Helper
---@field private _sections Section[]
---@field private _sectionNodes SectionNode[]
---@field private _sectionStatus SectionStatus[]
---@field private _curStepIdx integer?
local SectionsList = setmetatable({}, Container)
SectionsList.__index = SectionsList

---@param parent ui.ComponentCollection
---@return SectionsList
function SectionsList:new(parent)
  local s = Container.new(self, parent)
  s._sectionNodes = {}
  s._sectionStatus = {}
  return s
end

---Full rebuild, call when the helper itself changes (e.g. new quest selected).
---@param helper Helper
function SectionsList:build(helper)
  self._helper = helper
  self._sections = helper:getSections()
  self:clearChildren()
  self._sectionNodes = {}
  self._sectionStatus = {}

  if #self._sections == 0 then
    self:restack()
    return
  end

  local showRequirements = #self._sections > 1
  local leaf = helper:getCurrentLeaf()
  local curSectionIdx, curStepIdx = findCurrent(self._sections, helper.topStep, leaf)
  if helper.isComplete and helper:isComplete() then
    curSectionIdx, curStepIdx = #self._sections + 1, math.maxinteger
  end

  local stepOffset = 0
  for si, section in ipairs(self._sections) do
    local data = buildSectionData(section, si, stepOffset, curSectionIdx, curStepIdx, showRequirements)
    stepOffset = stepOffset + #section.steps

    local node = SectionNode:new(self.layer)
    self:addChild(node)
    node:rebuild(data)

    self._sectionNodes[si] = node
    self._sectionStatus[si] = data.status
  end

  self._curStepIdx = curStepIdx
  self:restack()
end

---@return boolean sectionChanged
function SectionsList:onStepChanged()
  if not self._helper then return false end

  local showRequirements = #self._sections > 1
  local leaf = self._helper:getCurrentLeaf()
  local curSectionIdx, curStepIdx = findCurrent(self._sections, self._helper.topStep, leaf)
  if self._helper.isComplete and self._helper:isComplete() then
    curSectionIdx, curStepIdx = #self._sections + 1, math.maxinteger
  end

  local prevStepSection = sectionIndexForStepIdx(self._sections, self._curStepIdx)
  local newStepSection = sectionIndexForStepIdx(self._sections, curStepIdx)

  local stepOffset = 0
  for si, section in ipairs(self._sections) do
    local data = buildSectionData(section, si, stepOffset, curSectionIdx, curStepIdx, showRequirements)
    stepOffset = stepOffset + #section.steps

    local statusChanged = data.status ~= self._sectionStatus[si]
    local containsStepBoundary = si == prevStepSection or si == newStepSection

    if statusChanged or containsStepBoundary then
      self._sectionNodes[si]:rebuild(data)
      self._sectionStatus[si] = data.status
    end
  end

  self._curStepIdx = curStepIdx

  self:restack()
  return newStepSection ~= nil and newStepSection ~= prevStepSection
end

---Requirement state feeds the item rows, so every section showing them has to be rebuilt.
---@param refreshText boolean?
---@return nil
function SectionsList:onRequirementsChanged(refreshText)
  if not self._helper then return end

  local showRequirements = #self._sections > 1
  if not showRequirements and not refreshText then return end

  local leaf = self._helper:getCurrentLeaf()
  local curSectionIdx, curStepIdx = findCurrent(self._sections, self._helper.topStep, leaf)
  if self._helper.isComplete and self._helper:isComplete() then
    curSectionIdx, curStepIdx = #self._sections + 1, math.maxinteger
  end

  local stepOffset = 0
  for si, section in ipairs(self._sections) do
    local data = buildSectionData(section, si, stepOffset, curSectionIdx, curStepIdx, showRequirements)
    stepOffset = stepOffset + #section.steps

    self._sectionNodes[si]:rebuild(data)
    self._sectionStatus[si] = data.status
  end

  self:restack()
end

---Find the active section and tell it to scroll
---@param scroll table
---@param y integer
---@param height integer
---@return nil
function SectionsList:scrollToActive(scroll, y, height)
  local si = sectionIndexForStepIdx(self._sections, self._curStepIdx)
  if si then self._sectionNodes[si]:scrollToActive(scroll, y + self.layer.y, height) end
end

return SectionsList
