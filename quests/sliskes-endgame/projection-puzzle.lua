local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local VarRequirement = require("src/requirements/var")

---@class ProjectionCasterDefinition
---@field key string
---@field name string
---@field varName string
---@field wanted integer
---@field locId integer

local ProjectionPuzzle = {}

---@param helper Helper
function ProjectionPuzzle.new(helper)
  local loc = id.Loc
  local panel = LocStep:new(helper, "Use the viewing panel. Its Solution option shows the target face.", loc.QUEST_ENDGAME_PUZZLE_PANEL)
  local finished =
    DetailedStep:new(helper, "All four caster rotations match the solution. Wait for the puzzle to finish, then leave the viewing panel.")
      :setAllowInCutscene(true)
  local controls = ConditionalStep:new(helper, finished)
  local casters, requirements = {}, {}
  -- Values verified in the current south-facing-panel projection puzzle.
  ---@type ProjectionCasterDefinition[]
  local order = {
    { key = "sw", name = "south-west", varName = "BOTTOMLEFT", wanted = 1, locId = loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_LEFT },
    { key = "nw", name = "north-west", varName = "TOPLEFT", wanted = 2, locId = loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_TOP_LEFT },
    { key = "ne", name = "north-east", varName = "TOPRIGHT", wanted = 3, locId = loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_TOP_RIGHT },
    { key = "se", name = "south-east", varName = "BOTTOMRIGHT", wanted = 1, locId = loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_RIGHT },
  }
  for _, caster in ipairs(order) do
    local key, name, varName, wanted, locId = caster.key, caster.name, caster.varName, caster.wanted, caster.locId
    local target = LocStep:new(helper, "Rotate the " .. name .. " caster until its rotation is correct.", locId)
      :allowMultipleHighlights(false)
      :setAllowInCutscene(true)
    local mismatch = VarRequirement:new("QUEST_ENDGAME_PUZZLE_" .. varName .. "_ROTATION", wanted, "~=")
    casters[key], requirements[key] = target, mismatch
    controls:addStep(mismatch, target)
  end
  local usingPanel = VarRequirement:new("QUEST_ENDGAME_PUZZLE_USING_PANEL", 1)
  return {
    step = ConditionalStep:new(helper, panel):addStep(usingPanel, controls),
    panel = panel,
    controls = controls,
    finished = finished,
    casters = casters,
    requirements = requirements,
    usingPanel = usingPanel,
  }
end

return ProjectionPuzzle
