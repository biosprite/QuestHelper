local Layout = require("src/ui/layout")
local Settings = require("src/core/settings")

---@class OverviewStyle
local Style = {}

local function start()
  Style.LINE_H = Layout.txtHeight + 2
  Style.HEADER_H = Layout.headerTxtHeight + 8 + 2
  Style.STEP_GAP = 8
  Style.BLANK_MARGIN_Y = 6
  Style.HEADER_MARGIN_Y = 14
  Style.SPRITE_SIZE = 20
  Style.SKILL_MARGIN = 4
  Style.MARGIN_Y_GENERAL = 6
  Style.SWATCH = 6 -- swatch size (bullet point)
  Style.SECTION_ACCENT_W = 3
  Style.SECTION_H = Style.LINE_H + 3
  Style.BUTTON_H = Style.LINE_H - 6
  Style.BUTTON_PAD_X = 20

  Style.CURR_STEP_PAD = 8
  Style.PAD_X = 8
  Style.STEP_MARGIN_X = 12
  Style.SECTION_REQS_PAD = 8
  Style.RIGHTALIGN_W = 0

  Style.X_BULLET = Style.SWATCH + 6 -- space between bullet and text
  Style.X_STEP = 8
  Style.X_STEPTX = Style.X_STEP + 10

  ---@enum StepStatus
  Style.StepStatus = { TODO = "todo", CURRENT = "current", DONE = "done" }

  ---@enum SectionStatus
  Style.SectionStatus = { NORMAL = "normal", CURRENT = "current", DONE = "done" }

  ---@enum MetState
  -- true/false if a requirement's met-state is known, nil if unknown/not applicable
  Style.MetState = { MET = true, UNMET = false, UNKNOWN = nil }

  Style.Col = {
    gearTitle = Vector4.new(0.90, 0.82, 0.62, 1),
    gearMuted = Vector4.new(0.68, 0.73, 0.77, 1),
    title = Vector4.new(1.0, 0.85, 0.30, 1.0),
    header = Vector4.new(1.0, 0.62, 0.22, 1.0),
    subhead = Vector4.new(0.60, 0.64, 0.72, 1.0),
    divider = Vector4.new(0.36, 0.40, 0.48, 0.4),
    reward = Vector4.new(0.86, 0.80, 0.52, 1.0),
    skillBg = Vector4.new(1, 1, 1, 0.2),
    track = Vector4.new(0.16, 0.18, 0.24, 0.55),
    thumb = Vector4.new(0.62, 0.52, 0.3, 0.95),

    met = Vector4.new(0.42, 0.85, 0.42, 1.0),
    unmet = Vector4.new(0.95, 0.42, 0.42, 1.0),
    unknown = Vector4.new(0.72, 0.74, 0.78, 1.0),
    inprogress = Vector4.new(0, 1, 1, 1),
  }

  Style.NOTE = Vector4.new(1.0, 1.0, 1.0, 1.0)

  ---Colour for a requirement row's swatch/text, keyed by its met-state.
  ---@param met boolean?
  ---@return Vector4
  function Style.metColour(met)
    if met == true then return Style.Col.met end
    if met == false then return Style.Col.unmet end
    return Style.Col.unknown
  end

  ---@type table<StepStatus, {text: Vector4, marker: Vector4?, bg: Vector4?}>
  Style.StepPalette = {
    [Style.StepStatus.TODO] = {
      text = Vector4.new(0.86, 0.88, 0.92, 1.0),
    },
    [Style.StepStatus.CURRENT] = {
      text = Vector4.new(1.0, 0.90, 0.50, 1.0),
      marker = Vector4.new(1.0, 0.82, 0.34, 1.0),
      bg = Vector4.new(0.30, 0.25, 0.10, 0.95),
    },
    [Style.StepStatus.DONE] = {
      text = Vector4.new(0.50, 0.52, 0.50, 1.0),
    },
  }

  ---@type table<SectionStatus, {bg: Vector4, accent: Vector4, text: Vector4}>
  Style.SectionPalette = {
    [Style.SectionStatus.NORMAL] = {
      accent = Vector4.new(0.80, 0.64, 0.30, 0.90),
      text = Vector4.new(0.98, 0.72, 0.35, 1.0),
    },
    [Style.SectionStatus.CURRENT] = {
      accent = Vector4.new(1.0, 0.82, 0.34, 1.00),
      text = Vector4.new(1.0, 0.86, 0.42, 1.0),
    },
    [Style.SectionStatus.DONE] = {
      accent = Vector4.new(0.45, 0.41, 0.32, 0.80),
      text = Vector4.new(0.56, 0.51, 0.44, 1.0),
    },
  }
end

start()

---@return nil
local function applyColours()
  Style.Col.met = Settings.vector("metColour")
  Style.Col.unmet = Settings.vector("unmetColour")
  Style.Col.unknown = Settings.vector("unknownColour")
  Style.Col.inprogress = Settings.vector("inProgressColour")
end
applyColours()
Layout:onChange("style", function()
  start()
  applyColours()
end)
Settings.subscribe("style", applyColours, Settings.isColour)

return Style
