-- Base QuestStep.
local Class = require("lib/class")

---@class QuestStep
local QuestStep = Class()

function QuestStep:init(helper, text)
  self.helper = helper
  self.text = type(text) == "table" and text or { text or "" }
  self.requirements = {}
  self.recommended = {}
  self.dialogSteps = {}
  self.substeps = {}
  self.iconItemId = nil
  self.conditionToHide = nil
  self.id = nil
end

function QuestStep:refresh() end

function QuestStep:getActiveText()
  local t = (type(self.text) == "table") and self.text[1] or nil
  if t ~= nil and t ~= "" then return t end
  return nil
end

function QuestStep:addDialogStep(...)
  for _, d in ipairs({ ... }) do
    self.dialogSteps[#self.dialogSteps + 1] = d
  end
  return self
end
QuestStep.addDialogSteps = QuestStep.addDialogStep

function QuestStep:addSubSteps(...)
  for _, s in ipairs({ ... }) do
    self.substeps[#self.substeps + 1] = s
  end
  return self
end

function QuestStep:hideConditioned(...)
  self._hideConds = { ... }
  return self
end
function QuestStep:showConditioned(...)
  self._showConds = { ... }
  return self
end
function QuestStep:withNoHelpHiddenInSidebar(v)
  self._noHelpHidden = (v ~= false)
  return self
end
function QuestStep:doNotAggregate()
  self._noAggregate = true
  return self
end
function QuestStep:named(name)
  if name then self.name = name end
  return self
end
function QuestStep:setName(name)
  if name then self.name = name end
  return self
end

function QuestStep:getName() return self.name or (self.text and self.text[1]) or "" end
function QuestStep:getSteps() return self.substeps end
function QuestStep:addRequirement(req)
  self.requirements[#self.requirements + 1] = req
  return self
end
function QuestStep:addAlternateObjects(...)
  self._altObjects = { ... }
  return self
end
function QuestStep:setTalkerName(name)
  self._talkerName = name
  return self
end
function QuestStep:setExpectedPreviousLine(...) return self end
function QuestStep:addTeleport(...)
  self._teleports = { ... }
  return self
end
function QuestStep:puzzleWrapStep(...) return self end
function QuestStep:puzzleWrapStepWithDefaultText(...) return self end
function QuestStep:setLinePoints(...)
  self._linePoints = { ... }
  return self
end
function QuestStep:addSafeSpots(...)
  self._safeSpots = { ... }
  return self
end
function QuestStep:setHideWorldArrow(v)
  self._hideWorldArrow = (v ~= false)
  return self
end
function QuestStep:setUrlSuffix(s)
  self._urlSuffix = s
  return self
end
function QuestStep:setShowInSidebar(v)
  self._showInSidebar = (v ~= false)
  return self
end
function QuestStep:setOverlayText(s)
  self._overlayText = s
  return self
end

function QuestStep:addRecommended(...)
  for _, r in ipairs({ ... }) do
    self.recommended[#self.recommended + 1] = r
  end
  return self
end

function QuestStep:copy()
  local c = setmetatable({}, getmetatable(self))
  for k, v in pairs(self) do
    c[k] = v
  end
  return c
end

function QuestStep:addDialogStepWithExclusion(dialog) return self:addDialogStep(dialog) end
function QuestStep:addDialogStepWithExclusions(dialog) return self:addDialogStep(dialog) end
function QuestStep:setLockingCondition(cond)
  self._lockingCondition = cond
  return self
end
function QuestStep:setRevalidateObjects(v)
  self._revalidateObjects = (v ~= false)
  return self
end
function QuestStep:setMaxObjectDistance(v)
  self._maxObjectDistance = v
  return self
end
function QuestStep:setMaxRenderDistance(v)
  self._maxRenderDistance = v
  return self
end
function QuestStep:setAllowInCutscene(v)
  self._allowInCutscene = (v ~= false)
  return self
end
function QuestStep:setShouldPassthroughText(v)
  self._passthroughText = (v ~= false)
  return self
end
function QuestStep:setHideMinimapLines(v)
  self._hideMinimapLines = (v ~= false)
  return self
end
function QuestStep:setForceClickboxHighlight(v)
  self._forceClickbox = (v ~= false)
  return self
end
function QuestStep:setMustBeActive(v)
  self._mustBeActive = (v ~= false)
  return self
end
function QuestStep:addHighlightZone(...)
  self._highlightZones = { ... }
  return self
end
QuestStep.setHighlightZone = QuestStep.addHighlightZone
function QuestStep:conditionToHideInSidebar(cond)
  self._hideInSidebarCond = cond
  return self
end
function QuestStep:addWidgetChoice(...) return self end
function QuestStep:addDialogChange(...) return self end

function QuestStep:addIcon(itemId)
  self.iconItemId = itemId
  return self
end

function QuestStep:setText(text)
  self.text = type(text) == "table" and text or { text or "" }
  return self
end

function QuestStep:addText(line)
  self.text[#self.text + 1] = line
  return self
end

function QuestStep:withId(id)
  self.id = id
  return self
end

function QuestStep:startUp() end
function QuestStep:shutDown() end

function QuestStep:getActiveStep() return self end

function QuestStep:render(_overlay) end

function QuestStep:getText() return self.text end

local function isBuilder(k)
  return type(k) == "string"
    and (
      k:match("^set")
      or k:match("^add")
      or k:match("^with")
      or k:match("^hide")
      or k:match("^show")
    )
end
setmetatable(QuestStep, {
  __index = function(_, k)
    if isBuilder(k) then
      return function(self) return self end
    end
    return nil
  end,
})

return QuestStep
