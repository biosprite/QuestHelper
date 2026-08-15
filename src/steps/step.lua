---@class Step
---@field helper Helper
---@field text string[]
---@field coord CoordGrid? -- TODO: Never set on the base class, just here to satisfy types
---@field requirements Requirement[]
---@field recommended Requirement[]
---@field dialogSteps string[]
---@field substeps Step[]
---@field visibleWhen Requirement?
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
  if type(text) ~= "table" then
    s.text = { text }
  else
    s.text = text or {}
  end
  s.requirements = {}
  s.recommended = {}
  s.dialogSteps = {}
  s.substeps = {}
  return s
end

function Step:refresh() end

---The single line shown in the current-step panel; nil when the step has no text.
---(self.text is always a table, and the panel needs a string.)
---@return string?
function Step:getActiveText()
  for _, line in ipairs(self.text) do
    if line ~= nil and line ~= "" then return line end
  end
  return nil
end

function Step:getRequirements() return self.requirements end

function Step:getRecommended() return self.recommended end

---Add a dialog option to this step. The text is substring-matched, so a substring can be given.
---@param ... string
---@return Step
function Step:addDialogStep(...)
  for _, d in ipairs({ ... }) do
    self.dialogSteps[#self.dialogSteps + 1] = d
  end
  return self
end

---Substeps are used for the UI. Sometimes we don't want to add a ConditionalStep to the UI, since
---if a child is active, this ConditionalStep will still be shown as the active one in the sidebar.
---An example would be a master quest var which does not change often, where most logic is done in the
---ConditionalStep. We want to add multiple steps in the overview, otherwise there'd be only a few broad steps.
---To do this, don't add the ConditionalStep to the Sections, instead using a child. Then, any child step
---that does not deserve its own UI entry gets added as a substep to the child, such that the child stays
---'active' in the UI.
---@param ... Step[]
---@return Step
function Step:addSubSteps(...)
  for _, s in ipairs({ ... }) do
    self.substeps[#self.substeps + 1] = s
  end
  return self
end

---Hide a step from the UI in case the given requirements are met
---@param ... Requirement
---@return Step
function Step:hideConditioned(...)
  self._hideConds = { ... }
  return self
end

---Show a step in the UI, overriding the hide condition if set.
function Step:showConditioned(...)
  self._showConds = { ... }
  return self
end

function Step:getSubSteps() return self.substeps end

---Add a requirement to the step, which are used to
---1. Draw Overlays, such as inventory highlights
---2. Show in the UI
---@param req Requirement
function Step:addRequirement(req)
  self.requirements[#self.requirements + 1] = req
  return self
end

---TODO: clarify?
---Add objects that should also be highlighted
---@param ... unknown
---@return Step
function Step:addAlternateObjects(...)
  self._altObjects = { ... }
  return self
end

---Add a suggested teleport location
---@param ... unknown
---@return Step
function Step:addTeleport(...)
  self._teleports = { ... }
  return self
end

---Add a pathguide, showing lines where to walk in game
---@param ... WorldPoint
---@return Step
function Step:setLinePoints(...)
  self._linePoints = { ... }
  return self
end

---Add possible safe spots for a combat itneraction
---@param ... WorldPoint
---@return Step
function Step:addSafeSpots(...)
  self._safeSpots = { ... }
  return self
end

---TODO: necessary?
function Step:setHideWorldArrow(v)
  self._hideWorldArrow = (v ~= false)
  return self
end

---TODO: wiki integration
function Step:setUrlSuffix(s)
  self._urlSuffix = s
  return self
end

---A generalized way of hiding/sowing this step in the sidebar
---@param v boolean? Defaults to true
---@return Step
function Step:setShowInSidebar(v)
  self._showInSidebar = (v ~= false)
  return self
end

---Add some text to the overlay, wherever it will be drawn
---@param s string
---@return Step
function Step:setOverlayText(s)
  self._overlayText = s
  return self
end

---Add recommended requirements
---@param ... Requirement
---@return Step
function Step:addRecommended(...)
  for _, r in ipairs({ ... }) do
    self.recommended[#self.recommended + 1] = r
  end
  return self
end

---Return an exact copy of this step, allowing adjustements without affecting the original
---@return Step
function Step:copy()
  local c = setmetatable({}, getmetatable(self))
  for k, v in pairs(self) do
    c[k] = v
  end
  return c
end

---TODO: doesn't do anything yet
---Add a dialog step, but hide it when the exlusion requirement is met
---@param dialog string
function Step:addDialogStepWithExclusion(dialog) return self:addDialogStep(dialog) end

---TODO: doesn't do anything yet
---Add a dialog step, but hide it when the exlusion requirement is met
---@param dialog string
function Step:addDialogStepWithExclusions(dialog) return self:addDialogStep(dialog) end

---TODO: necessary? Apparently for when entity stays the same but ID changes
function Step:setRevalidateObjects(v)
  self._revalidateObjects = (v ~= false)
  return self
end

---Set a maximum to the object distance. If an object is specified and is greater than this range, no overlay will be shown
---@param v integer
---@return Step
function Step:setMaxObjectDistance(v)
  self._maxObjectDistance = v
  return self
end

---Set a maximum to the render distance. If an overlay would be rendered at > the specified range, it will be skipped instead.
---@param v integer
---@return Step
function Step:setMaxRenderDistance(v)
  self._maxRenderDistance = v
  return self
end

---Whether to show the step's overlay in a cutscene
---@param v boolean? Defaults to true
---@return Step
function Step:setAllowInCutscene(v)
  self._allowInCutscene = (v ~= false)
  return self
end

---TODO: are the following useful?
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
function Step:addWidgetChoice() return self end
function Step:addDialogChange() return self end

---Set zones to  highlight
---@param ... Zone
---@return Step
function Step:addHighlightZone(...)
  self._highlightZones = { ... }
  return self
end

---TODO: is this true?
---Add an icon to show wherever the overlay will draw
function Step:addIcon(itemId)
  self.iconItemId = itemId
  return self
end

---Set the text (shown in the UI) of the step
---@param text string | string[]
---@return Step
function Step:setText(text)
  self.text = type(text) == "table" and text or { text or "" }
  return self
end

---Add a new line to the step text
---@param line string
---@return Step
function Step:addText(line)
  self.text[#self.text + 1] = line
  return self
end

---Show this step's overview row only while the requirement passes
---@param req Requirement
---@return Step
function Step:setVisibleWhen(req)
  self.visibleWhen = req
  return self
end

---@return boolean
function Step:isVisible() return self.visibleWhen == nil or (self.visibleWhen:check() and true or false) end

function Step:startUp() end
function Step:shutDown() end
function Step:getActiveStep() return self end

---@param _ Overlay
function Step:render(_) end

---@return string[]
function Step:getText() return self.text end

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
