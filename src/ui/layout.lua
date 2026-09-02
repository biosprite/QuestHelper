local Types = require("src/types")
local HelperState = Types.HelperState

---@class Layout
local Layout = {
  goldAccent = Vector4.new(0.78, 0.62, 0.25, 1.0),
  txtHeight = 17,
  headerTxtHeight = 17,
  ddHeight = 20,
}

local txtCfg = ui.TextDataConfig.new()
txtCfg.font = id.Font.MUSEO_SANS_15PT_REGULAR
txtCfg.alignVertical = ui.AlignMode.CENTRE

local detailCfg = ui.TextDataConfig.new()
detailCfg.font = id.Font.MUSEO_SANS_13PT_REGULAR
detailCfg.alignVertical = ui.AlignMode.CENTRE

local subHeaderTxtCfg = ui.TextDataConfig.new()
subHeaderTxtCfg.font = id.Font.MUSEO_SANS_15PT_BOLD
subHeaderTxtCfg.alignVertical = ui.AlignMode.CENTRE
subHeaderTxtCfg.colour = Layout.goldAccent

local headerTxtCfg = ui.TextDataConfig.new()
headerTxtCfg.font = id.Font.MUSEO_SANS_19PT_BOLD
headerTxtCfg.alignVertical = ui.AlignMode.CENTRE
headerTxtCfg.alignHorizontal = ui.AlignMode.CENTRE
headerTxtCfg.colour = Layout.goldAccent

local accentCfg = ui.TextDataConfig.new()
accentCfg.font = id.Font.MUSEO_SANS_15PT_REGULAR
accentCfg.alignVertical = ui.AlignMode.CENTRE
accentCfg.colour = Layout.goldAccent

Layout.txtCfg = txtCfg
Layout.detailCfg = detailCfg
Layout.accentCfg = accentCfg
Layout.headerTxtCfg = headerTxtCfg
Layout.subHeaderTxtCfg = subHeaderTxtCfg

---@enum StateColour
Layout.StateColour = {
  [HelperState.NOT_STARTED] = "FF3535",
  [HelperState.IN_PROGRESS] = "FFFF00",
  [HelperState.COMPLETED] = "3BCB3B",
  [HelperState.UNKNOWN] = "9F9F9F",
}

return Layout
