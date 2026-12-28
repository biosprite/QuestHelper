local Coords = require("src/coords")
local Util = require("src/util")

---The Step class can be directly used for some simple steps. The functionalities are limited to:
---1. Dialog option highlighting
---2. Any highlights that the requirements implement
---@see DetailedStep in case you need more highlighting functionalities
---@class Step
---@field helper Helper
---@field text string[]
---@field requirements Requirement[]
---@field recommended Requirement[]
---@field overviewStep Step?
---@field dialogSteps (string|ExactDialogChoice)[]
---@field dialogInterfaceIds integer[] Additional interfaces to scan while this is the active leaf
---@field dialogComponentIds table<integer, integer[]> Additional components mapped by their interfaceID to scan
---@field substeps Step[]
---@field visibleWhen Requirement?
---@field products table<integer, boolean>? what it makes, boxed in the production window
---@field makeCount integer? how many to make
---@field madeVar string? the VarPlayer counting the ones already made
---@field cast SpellRequirement? what it casts, boxed in the Magic book
---@field castMakes table<integer, ItemRequirement>? each product of a multi-cast, by the piece it comes from
---@field iconItemId integer? item drawn in the target arrow, also lit in the backpack
---@field iconSprite { sprite: integer }? sprite drawn in the target arrow instead of an item
---@field private _dialogExclusions table<string, Requirement[]>
---@field private _hideConds Requirement[]
---@field protected _allReqs Requirement[]
---@field protected _maxRenderDistance integer?
---@field private _overlayText string?
---@field private _overlayTextAt CoordGrid?
---@field private _linePoints CoordGrid[]?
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
  s.dialogInterfaceIds = {}
  s.dialogComponentIds = {}
  s.substeps = {}
  s._highlightZones = {}
  s._dialogExclusions = {}
  for _, r in ipairs(s.requirements) do
    s:_takeSpell(r)
  end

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

function Step:_activeBranch() return nil end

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

---Choose the overview row highlighted while this step is active.
---@param step Step
---@return self
function Step:setOverviewStep(step)
  self.overviewStep = step
  return self
end

---Add substring hints, or exact case-sensitive options when the final argument is true.
---The optional flag applies to every string in this call; false/nil preserves legacy matching.
---@generic T: Step
---@param self T
---@param ... string|boolean|nil
---@return T
function Step:addDialogStep(...)
  local choices = { ... }
  local exact = choices[#choices] == true
  if type(choices[#choices]) == "boolean" then table.remove(choices) end
  for _, text in ipairs(choices) do
    assert(type(text) == "string", "addDialogStep(): use strings with an optional trailing exact-match flag")
  end
  for _, d in ipairs(choices) do
    ---@diagnostic disable-next-line:undefined-field
    self.dialogSteps[#self.dialogSteps + 1] = exact and { text = d, exact = true } or d
  end
  return self
end

---@generic T: Step
---@param self T
---@param s (string|ExactDialogChoice)[]
function Step:setDialogSteps(s)
  self.dialogSteps = s
  return self
end

---@class ExactDialogChoice
---@field text string
---@field exact true

---Scan these interfaces alongside the standard dialogue interfaces while this leaf is active.
---Use with addDialogStep for text choices in quest-specific interfaces.
---IMPORTANT: this can be bad for performance when you select an interface with lots of elements
---Always prioritize addDialogComponents if you have more specific (static) components to iterate
---@see Step.addDialogComponents
---@generic T: Step
---@param self T
---@param ... integer
---@return T
function Step:addDialogInterfaces(...)
  local step = self --[[@as Step]]
  for _, interfaceId in ipairs({ ... }) do
    step.dialogInterfaceIds[#step.dialogInterfaceIds + 1] = interfaceId
  end
  return self
end

---Scan these components alongside the standard dialogue interfaces while this leaf is active.
---Use with addDialogStep for text choices in quest-specific interfaces.
---@generic T: Step
---@param self T
---@param ... integer The component ids
---@return T
function Step:addDialogComponents(...)
  for _, compId in ipairs({ ... }) do
    local ifaceId = compId >> 16
    local comps = self.dialogComponentIds[ifaceId]
    if not comps then
      comps = {}
      self.dialogComponentIds[ifaceId] = comps
    end
    comps[#comps + 1] = compId & 0xFFFF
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
---@generic T : Step
---@param self T
---@param ... Step[]
---@return T
function Step:addSubSteps(...)
  for _, s in ipairs({ ... }) do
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
  ---@cast self Step
  -- one requirement, or a list of them
  if type(req.check) == "function" then req = { req } end
  for _, r in ipairs(req) do
    ---@diagnostic disable-next-line:undefined-field
    self.requirements[#self.requirements + 1] = r
    ---@diagnostic disable-next-line:undefined-field
    self._allReqs[#self._allReqs + 1] = r
    self:_takeSpell(r)
  end
  return self
end

---Add objects that should also be highlighted
---@generic T: self
---@param self T
---@param ... unknown
---@return T
function Step:addAlternateObjects(...)
  self._altObjects = { ... }
  return self
end

---Boxes the product, then Make, in production windows
---@generic T: Step
---@param self T
---@param ... integer item ids, any of them will do
---@return T
function Step:makes(...)
  local products = {}
  for _, oid in ipairs({ ... }) do
    products[oid] = true
  end
  ---@diagnostic disable-next-line:inject-field
  self.products = products
  self.castMakes = nil
  return self
end

---The bar to pick when the step needs none
---@generic T: Step
---@param self T
---@param bar integer item id
---@return T
function Step:listedUnder(bar)
  ---@diagnostic disable-next-line:inject-field
  self.bar = bar
  return self
end

---How many to make at once, lit in the window's amount.
---@generic T: Step
---@param self T
---@param n integer
---@param made string? the VarPlayer counting the ones already made
---@return T
function Step:makeAmount(n, made)
  ---@cast self Step
  self.makeCount, self.madeVar = n, made
  return self
end

---@return integer? left to make, nil when the step names no amount
function Step:amountToMake()
  if not self.madeVar then return self.makeCount end
  return math.max(1, self.makeCount - var.VarPlayer[self.madeVar].value)
end

---Picks up a SpellRequirement
---@param req Requirement
---@private
function Step:_takeSpell(req)
  ---@cast req SpellRequirement
  if not req.spell then return end
  self.cast = req
  if not (req.makes and not self.products) then return end
  local products = {}
  for made in pairs(req.makes) do
    products[#products + 1] = made
  end
  self:makes(table.unpack(products))
  self:makeAmount(req.times)
  self.castMakes = req.makes
end

---Products to box, held pieces only
---@return table<integer, boolean>?
function Step:productsNow()
  if not self.castMakes then return self.products end
  local out = {}
  for made, piece in pairs(self.castMakes) do
    if (piece:inventoryCount() or 0) > 0 then out[made] = true end
  end
  return out
end

---Add a pathguide, showing lines where to walk in game
---@generic T: Step
---@param self T
---@param ... CoordGrid
---@return T
function Step:setLinePoints(...)
  self._linePoints = { ... }
  return self
end

---Text shown above the player's head while this step is active, or above a tile if one is given
---@generic T: Step
---@param self T
---@param s string
---@param at CoordGrid?
---@return T
function Step:setOverlayText(s, at)
  self._overlayText = s
  self._overlayTextAt = at
  return self
end

---Add recommended requirements
---@generic T: Step
---@param self T
---@param ... Requirement
---@return T
function Step:addRecommended(...)
  for _, r in ipairs({ ... }) do
    self.recommended[#self.recommended + 1] = r
    self._allReqs[#self._allReqs + 1] = r
  end
  return self
end

---Return an exact copy of this step, allowing adjustements without affecting the original
---@generic T: Step
---@param self T
---@return T
function Step:copy()
  local c = setmetatable({}, getmetatable(self))
  for k, v in pairs(self) do
    c[k] = Util.copy(v)
  end
  return c
end

---Add a dialog step that stops lighting once the exclusion is met. A latched DialogRequirement on
---a line only that branch speaks retires the option when it has been taken. Options added this
---way light one at a time, in the order added, so two of them in one box do not both light.
---@generic T: Step
---@param self T
---@param dialog string
---@param exclusion Requirement
---@return T
function Step:addDialogStepWithExclusion(dialog, exclusion)
  ---@diagnostic disable-next-line
  return self:addDialogStepWithExclusions(dialog, exclusion)
end

---As above, retired when any of the exclusions is met.
---@generic T: Step
---@param self T
---@param dialog string
---@param ... Requirement
---@return T
function Step:addDialogStepWithExclusions(dialog, ...)
  self._dialogExclusions = self._dialogExclusions or {}
  self._dialogExclusions[dialog] = { ... }
  -- Every exclusion arrives after the constructor ran this, so without it an exclusion is never
  -- registered: a VarRequirement here would answer off the value it read at login and never move.
  ---@diagnostic disable-next-line:undefined-field
  self:_consolidateAllReqs()
  ---@diagnostic disable-next-line:undefined-field
  return self:addDialogStep(dialog)
end

---@return (string|ExactDialogChoice)[]
function Step:openDialogSteps()
  if not self._dialogExclusions then return self.dialogSteps end

  local open, lit = {}, false

  for _, dialog in ipairs(self.dialogSteps) do
    local exclusions = self._dialogExclusions[dialog]

    if exclusions == nil then
      open[#open + 1] = dialog
      goto next
    end

    if lit then goto next end

    local taken = false
    for _, req in ipairs(exclusions) do
      if req:check() then
        taken = true
        break
      end
    end

    if not taken then
      open[#open + 1] = dialog
      lit = true
    end

    ::next::
  end
  return open
end

---Hides this step's markers more than v tiles from the player; arrows still show
---@generic T: Step
---@param self T
---@param v integer tiles
---@return T
function Step:setMaxRenderDistance(v)
  self._maxRenderDistance = v
  return self
end

---Used by the UI to show the percentage of steps
---@return integer
function Step:getWeight() return 1 end

---Whether to show the step's overlay in a cutscene
---@generic T: Step
---@param self T
---@param v boolean? Defaults to true
---@return T
function Step:setAllowInCutscene(v)
  self._allowInCutscene = (v ~= false)
  return self
end

---@return boolean
function Step:allowsInCutscene() return self._allowInCutscene == true end

---@class MarkerIcon
---@field item integer? id.Obj.* drawn as the backpack draws it
---@field sprite integer? id.Sprite.* or any stock sprite id
---@field height integer? over a tile or zone, above the ground in fine units (512 a tile); 100 when unset
---@field hideWhenInside boolean? over a tile or zone, hidden while the player is on it; false when unset

---Draws an item or a sprite over the target, up close
---@generic T: Step
---@param self T
---@param icon integer|{item: integer?, sprite: integer?} item id, or { sprite = id.Sprite.* }
---@return T
function Step:addIcon(icon)
  if type(icon) == "table" then
    self.iconItemId = icon.item
    self.iconSprite = icon.sprite and { sprite = icon.sprite }
  else
    self.iconItemId, self.iconSprite = icon, nil
  end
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
---@generic T: Step
---@param self T
---@param line string
---@return T
function Step:addText(line)
  self.text[#self.text + 1] = line
  return self
end

---Show this step's overview row only while the requirement passes
---@generic T: Step
---@param self T
---@param req Requirement
---@return T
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

---Next step down the active path.
---@return Step?
function Step:getActiveChild() return nil end

---Every step directly under this one.
---@return Step[]
function Step:getChildSteps() return self.substeps end

---@param overlay Overlay
function Step:_renderContent(overlay)
  if self._overlayText then
    local at = self._overlayTextAt
    local tile = at and Coords.resolve(at)
    if tile or not at then overlay:drawNote(self._overlayText, tile) end
  end

  local points = self._linePoints
  if not points or #points < 2 then return end

  local route = {}
  for i, c in ipairs(points) do
    route[i] = Coords.resolve(c) or false
  end
  overlay:drawRoute(route)
end

---@return nil
function Step:updateDetection() end

---TODO: shouldn't we move inv HL and dialog HL here?
---@param overlay Overlay
function Step:render(overlay) self:_renderContent(overlay) end

---@return string[]
function Step:getText() return self.text end

return Step
