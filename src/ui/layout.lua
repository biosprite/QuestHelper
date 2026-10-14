local Settings = require("src/core/settings")
local Types = require("src/types")
local HelperState = Types.HelperState

local fontSizeMapping = {
  ["13"] = { detail = "13", sub = "15", head = "19", height = 17 },
  ["15"] = { detail = "15", sub = "17", head = "21", height = 20 },
  ["17"] = { detail = "17", sub = "19", head = "24", height = 23 },
  ["19"] = { detail = "19", sub = "21", head = "27", height = 25 },
}

---@class Layout
local Layout = {
  goldAccent = Vector4.new(0.78, 0.62, 0.25, 1.0),
  ddHeight = 20,
}
Layout.onChanges = { function() Layout:start() end }

function Layout:start()
  local fontConfig = fontSizeMapping[Settings.get("fontSize")]

  local txtCfg = ui.TextDataConfig.new()
  txtCfg.font = id.Font[formatStr("MUSEO_SANS_{}PT_REGULAR", fontConfig.sub)]
  txtCfg.alignVertical = ui.AlignMode.CENTRE

  local detailCfg = ui.TextDataConfig.new()
  detailCfg.font = id.Font[formatStr("MUSEO_SANS_{}PT_REGULAR", fontConfig.detail)]
  detailCfg.alignVertical = ui.AlignMode.CENTRE

  local subHeaderTxtCfg = ui.TextDataConfig.new()
  subHeaderTxtCfg.font = id.Font[formatStr("MUSEO_SANS_{}PT_BOLD", fontConfig.sub)]
  subHeaderTxtCfg.alignVertical = ui.AlignMode.CENTRE
  subHeaderTxtCfg.colour = self.goldAccent

  local headerTxtCfg = ui.TextDataConfig.new()
  headerTxtCfg.font = id.Font[formatStr("MUSEO_SANS_{}PT_BOLD", fontConfig.head)]
  headerTxtCfg.alignVertical = ui.AlignMode.CENTRE
  headerTxtCfg.alignHorizontal = ui.AlignMode.CENTRE
  headerTxtCfg.colour = self.goldAccent

  local accentCfg = ui.TextDataConfig.new()
  accentCfg.font = id.Font[formatStr("MUSEO_SANS_{}PT_REGULAR", fontConfig.sub)]
  accentCfg.alignVertical = ui.AlignMode.CENTRE
  accentCfg.colour = self.goldAccent

  self.txtHeight = fontConfig.height
  self.headerTxtHeight = fontConfig.height
  self.txtCfg = txtCfg
  self.detailCfg = detailCfg
  self.accentCfg = accentCfg
  self.headerTxtCfg = headerTxtCfg
  self.subHeaderTxtCfg = subHeaderTxtCfg

  ---@enum StateColour
  self.StateColour = {
    [HelperState.NOT_STARTED] = "FF3535",
    [HelperState.IN_PROGRESS] = "FFFF00",
    [HelperState.COMPLETED] = "3BCB3B",
    [HelperState.UNKNOWN] = "9F9F9F",
  }
end
Layout:start()

function Layout:addOnChange(onChange) self.onChanges[#self.onChanges + 1] = onChange end

Settings.subscribe("fontSize", function()
  for _, f in ipairs(Layout.onChanges) do
    f()
  end
end)

return Layout
