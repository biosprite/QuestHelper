---The Step class can be directly used for some simple steps. The functionalities are limited to:
---1. Dialog option highlighting
---2. Any highlights that the requirements implement
---@see DetailedStep in case you need more highlighting functionalities
---@class Step
---@field helper Helper
---@field text string[]
---@field requirements Requirement[]
---@field recommended Requirement[]
---@field dialogSteps string[]
---@field substeps Step[]
---@field visibleWhen Requirement?
---@field private _dialogExclusions table<string, Requirement[]>
---@field private _hideConds Requirement[]
---@field protected _maxRenderDistance integer?
---@field allReqs Requirement[]
local Step = {}
Step.__index = Step

---@generic T
---@param self T
---@param helper Helper
---@param text string?
---@param ... Requirement[]?
---@return T
function Step:new(helper, text, ...)
  local s = setmetatable({}, { __index = self })

  s.helper = helper
  if type(text) ~= "table" then
    s.text = { text }
  else
    s.text = text or {}
  end
  s.requirements = { ... }
  s.recommended = {}
  s.dialogSteps = {}
  s.substeps = {}
  s._highlightZones = {}
  s._dialogExclusions = {}

  s:_consolidateAllReqs()
  return s
end

---@private
function Step:_consolidateAllReqs()
  local result = {}
  local len = 0

  -- Flattened: each entry here is the list of exclusions for one option, and moving the lists
  -- themselves in leaves _allReqs holding tables where its readers expect requirements.
  local dialogs = {}
  for _, reqs in pairs(self._dialogExclusions) do
    table.move(reqs, 1, #reqs, #dialogs + 1, dialogs)
  end

  local arrays = {
    self.recommended,
    self.requirements,
    dialogs,
  }
  if self._hideConds then arrays[#arrays + 1] = self._hideConds end

  for _, t in ipairs(arrays) do
    table.move(t, 1, #t, len + 1, result)
    len = len + #t
  end

  if self.visibleWhen then result[#result + 1] = self.visibleWhen end

  self._allReqs = result
end

function Step:refresh() end

---The single line shown in the current-step panel, nil when the step has no text.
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
---@generic T: Step
---@param self T
---@param ... string
---@return T
function Step:addDialogStep(...)
  for _, d in ipairs({ ... }) do
    ---LuaLS cannot handle these generics well yet
    ---@diagnostic disable-next-line:undefined-field
    self.dialogSteps[#self.dialogSteps + 1] = d
  end
  return self
end

---@generic T: Step
---@param self T
---@param s string[]
function Step:setDialogSteps(s)
  self.dialogSteps = s
  return self
end

---Substeps are used for the UI. Sometimes we don't want to add a ConditionalStep to the UI, since
---if a child is active, this ConditionalStep will still be shown as the active one in the sidebar.
---An example would be a master quest var which does not change often, where most logic is done in the
---ConditionalStep. We want to add multiple steps in the overview, otherwise there'd be only a few broad steps.
---To do this, don't add the ConditionalStep to the Sections, instead using a child. Then, any child step
---that does not deserve its own UI entry gets added as a substep to the child, such that the child stays
---'active' in the UI.
---@generic T : Step
---@param self T
---@param ... Step[]
---@return T
function Step:addSubSteps(...)
  for _, s in ipairs({ ... }) do
    ---@diagnostic disable-next-line:undefined-field
    self.substeps[#self.substeps + 1] = s
  end
  return self
end

function Step:getSubSteps() return self.substeps end

---Add a requirement to the step, which are used to
---1. Draw Overlays, such as inventory highlights
---2. Show in the UI
---@generic T: Step
---@param self T
---@param req Requirement|Requirement[]
---@return T
function Step:addRequirements(req)
  req = req[1] and req or { req }
  for _, r in ipairs(req) do
    ---@diagnostic disable-next-line:undefined-field
    self.requirements[#self.requirements + 1] = r
    self._allReqs[#self._allReqs + 1] = r
  end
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
---@param ... CoordGrid
---@return Step
function Step:setLinePoints(...)
  self._linePoints = { ... }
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
    self._allReqs[#self._allReqs + 1] = r
  end
  return self
end

local function cloneContainer(t, seen)
  if type(t) ~= "table" then return t end

  if getmetatable(t) then
    -- has a metatable => it's a class instance (Requirement, Step, Helper, ...)
    -- meant to be shared
    return t
  end

  seen = seen or {}
  if seen[t] then return seen[t] end -- cycles protection

  local c = {}
  seen[t] = c
  for k, v in pairs(t) do
    c[k] = cloneContainer(v, seen)
  end
  return c
end

---Return an exact copy of this step, allowing adjustements without affecting the original
---@return Step
function Step:copy()
  local c = setmetatable({}, getmetatable(self))
  for k, v in pairs(self) do
    c[k] = cloneContainer(v)
  end
  return c
end

---Add a dialog step that stops lighting once the exclusion is met. A latched DialogRequirement on
---a line only that branch speaks retires the option when it has been taken. Options added this
---way light one at a time, in the order added, so two of them in one box do not both light.
---@param dialog string
---@param exclusion Requirement
function Step:addDialogStepWithExclusion(dialog, exclusion) return self:addDialogStepWithExclusions(dialog, exclusion) end

---As above, retired when any of the exclusions is met.
---@param dialog string
---@param ... Requirement
function Step:addDialogStepWithExclusions(dialog, ...)
  self._dialogExclusions = self._dialogExclusions or {}
  self._dialogExclusions[dialog] = { ... }
  -- Every exclusion arrives after the constructor ran this, so without it an exclusion is never
  -- registered: a VarRequirement here would answer off the value it read at login and never move.
  self:_consolidateAllReqs()
  return self:addDialogStep(dialog)
end

---The dialog steps to highlight now: every plain one, plus the first excludable one not yet retired.
---@return string[]
function Step:openDialogSteps()
  if not self._dialogExclusions then return self.dialogSteps end
  local open, lit = {}, false
  for _, dialog in ipairs(self.dialogSteps) do
    local exclusions = self._dialogExclusions[dialog]
    if exclusions == nil then
      open[#open + 1] = dialog
    elseif not lit then
      local taken = false
      for _, req in ipairs(exclusions) do
        if req:check() then taken = true end
      end
      if not taken then
        open[#open + 1] = dialog
        lit = true
      end
    end
  end
  return open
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

---TODO: is this true?
---Add an icon to show wherever the overlay will draw
function Step:addIcon(itemId)
  self.iconItemId = itemId
  return self
end

---Set the text (shown in the UI) of the step
---@generic T
---@param self T
---@param text string | string[]
---@return T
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
function Step:isVisible() return not self.visibleWhen or (self.visibleWhen:check() and true or false) end

---Drop anything this step drew in the world, without drawing again.
function Step:clearRender() end

---@param out Requirement[]
function Step:collectActiveReqs(out) table.move(self._allReqs, 1, #self._allReqs, #out + 1, out) end

---@return Requirement[]
function Step:getAllRequirements() return self._allReqs end

function Step:startUp()
  for _, r in ipairs(self:getAllRequirements()) do
    r:register()
  end
end

function Step:shutDown()
  for _, r in ipairs(self:getAllRequirements()) do
    r:unregister()
  end
end

function Step:getActiveStep() return self end

---@param _ Overlay
function Step:_renderContent(_) end

---TODO: shouldn't we move inv HL and dialog HL here?
---@param overlay Overlay
function Step:render(overlay) self:_renderContent(overlay) end

---@return string[]
function Step:getText() return self.text end

return Step
