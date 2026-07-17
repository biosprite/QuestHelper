---@class Step
---@field helper Helper
---@field text string
---@field coord CoordGrid? -- TODO: Never set on the base class, just here to satisfy types
---@field requirements Requirement[]
---@field recommended Requirement[]
---@field dialogSteps Step[]
---@field substeps Step[]
local Step = {}
Step.__index = Step

---@generic T
---@param self T
---@param helper Helper
---@param text string?
---@return T
function Step:new(helper, text)
  local s = setmetatable({}, { __index = self })

  s.helper = helper
  s.text = text or ""
  s.requirements = {}
  s.recommended = {}
  s.dialogSteps = {}
  s.substeps = {}
  return s
end

function Step:refresh() end

function Step:getActiveText()
  local t = (type(self.text) == "table") and self.text[1] or nil
  if t ~= nil and t ~= "" then return t end
  return nil
end

function Step:addDialogStep(...)
  for _, d in ipairs({ ... }) do
    self.dialogSteps[#self.dialogSteps + 1] = d
  end
  return self
end

function Step:addSubSteps(...)
  for _, s in ipairs({ ... }) do
    self.substeps[#self.substeps + 1] = s
  end
  return self
end

function Step:hideConditioned(...)
  self._hideConds = { ... }
  return self
end
function Step:showConditioned(...)
  self._showConds = { ... }
  return self
end
function Step:withNoHelpHiddenInSidebar(v)
  self._noHelpHidden = (v ~= false)
  return self
end
function Step:doNotAggregate()
  self._noAggregate = true
  return self
end
function Step:named(name)
  if name then self.name = name end
  return self
end
function Step:setName(name)
  if name then self.name = name end
  return self
end

function Step:getName() return self.name or (self.text and self.text[1]) or "" end
function Step:getSteps() return self.substeps end

---@param req Requirement
function Step:addRequirement(req)
  self.requirements[#self.requirements + 1] = req
  return self
end

function Step:addAlternateObjects(...)
  self._altObjects = { ... }
  return self
end
function Step:setTalkerName(name)
  self._talkerName = name
  return self
end
function Step:setExpectedPreviousLine() return self end
function Step:addTeleport(...)
  self._teleports = { ... }
  return self
end
function Step:puzzleWrapStep() return self end
function Step:puzzleWrapStepWithDefaultText() return self end
function Step:setLinePoints(...)
  self._linePoints = { ... }
  return self
end
function Step:addSafeSpots(...)
  self._safeSpots = { ... }
  return self
end
function Step:setHideWorldArrow(v)
  self._hideWorldArrow = (v ~= false)
  return self
end
function Step:setUrlSuffix(s)
  self._urlSuffix = s
  return self
end
function Step:setShowInSidebar(v)
  self._showInSidebar = (v ~= false)
  return self
end
function Step:setOverlayText(s)
  self._overlayText = s
  return self
end

function Step:addRecommended(...)
  for _, r in ipairs({ ... }) do
    self.recommended[#self.recommended + 1] = r
  end
  return self
end

function Step:copy()
  local c = setmetatable({}, getmetatable(self))
  for k, v in pairs(self) do
    c[k] = v
  end
  return c
end

function Step:addDialogStepWithExclusion(dialog) return self:addDialogStep(dialog) end
function Step:addDialogStepWithExclusions(dialog) return self:addDialogStep(dialog) end
function Step:setLockingCondition(cond)
  self._lockingCondition = cond
  return self
end
function Step:setRevalidateObjects(v)
  self._revalidateObjects = (v ~= false)
  return self
end
function Step:setMaxObjectDistance(v)
  self._maxObjectDistance = v
  return self
end
function Step:setMaxRenderDistance(v)
  self._maxRenderDistance = v
  return self
end
function Step:setAllowInCutscene(v)
  self._allowInCutscene = (v ~= false)
  return self
end
function Step:setShouldPassthroughText(v)
  self._passthroughText = (v ~= false)
  return self
end
function Step:setHideMinimapLines(v)
  self._hideMinimapLines = (v ~= false)
  return self
end
function Step:setForceClickboxHighlight(v)
  self._forceClickbox = (v ~= false)
  return self
end
function Step:setMustBeActive(v)
  self._mustBeActive = (v ~= false)
  return self
end
function Step:addHighlightZone(...)
  self._highlightZones = { ... }
  return self
end
Step.setHighlightZone = Step.addHighlightZone
function Step:conditionToHideInSidebar(cond)
  self._hideInSidebarCond = cond
  return self
end
function Step:addWidgetChoice() return self end
function Step:addDialogChange() return self end

function Step:addIcon(itemId)
  self.iconItemId = itemId
  return self
end

function Step:setText(text)
  self.text = type(text) == "table" and text or { text or "" }
  return self
end

function Step:addText(line)
  self.text[#self.text + 1] = line
  return self
end

function Step:withId(id)
  self.id = id
  return self
end

function Step:startUp() end
function Step:shutDown() end

function Step:getActiveStep() return self end

---@param _ Overlay
function Step:render(_) end

function Step:getText() return { self.text } end

-- local function isBuilder(k)
--   return type(k) == "string" and (k:match("^set") or k:match("^add") or k:match("^with") or k:match("^hide") or k:match("^show"))
-- end
-- setmetatable(Step, {
--   __index = function(_, k)
--     if isBuilder(k) then
--       return function(self) return self end
--     end
--     return nil
--   end,
-- })

return Step
