local Detail = require("src/ui-new/detail")
local List = require("src/ui-new/list")
local Overview = require("src/ui-new/overview")

---@class UI
---@field main ui.GroupBox
---@field detail ui.GroupBox
---@field helpers HelperInfo[]
---@field onSelectHelper fun(type: string, name: string)
local UI = {}

---@param helpers table<string, HelperInfo[]>
---@param onSelectHelper fun(type: string, name: string)
---@param onUnloadHelper fun()
function UI:init(helpers, onSelectHelper, onUnloadHelper)
  local parent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP) --[[@as ui.Layer]]

  local mainPos = PersistentDB:GetStructuredData("ui-main-pos") or { x = 1500, y = 0, w = 400, h = 600 }
  local detailPos = PersistentDB:GetStructuredData("ui-detail-pos") or { x = 1500, y = 1000, w = 250, h = 200 }

  local main = ui.GroupBox.new(parent)
  main:SetPos(mainPos.x, mainPos.y)
  main:SetSize(mainPos.w, mainPos.h)
  main.dragConfig.draggedComponent = parent
  main.stylesheetID = id.StyleSheet.GROUPBOX_MAIN_MODAL
  main.clickthrough = false
  main:Subscribe(ui.Hook.ONDRAGCOMPLETE, function(_, _, x, y)
    mainPos.x, mainPos.y = x, y
    main:SetPos(x, y)
    PersistentDB:SetStructuredData("ui-main-pos", mainPos)
  end)
  self.main = main

  local detail = ui.GroupBox.new(parent)
  detail:SetPos(detailPos.x, detailPos.y)
  detail:SetSize(detailPos.w, detailPos.h)
  detail.dragConfig.draggedComponent = parent
  detail.clickthrough = false
  detail.stylesheetID = id.StyleSheet.GROUPBOX_MAIN_MODAL
  detail:Subscribe(ui.Hook.ONDRAGCOMPLETE, function(_, _, x, y)
    detailPos.x, detailPos.y = x, y
    detail:SetPos(x, y)
    PersistentDB:SetStructuredData("ui-detail-pos", detailPos)
  end)

  self.onSelectHelper = onSelectHelper
  self.onUnloadHelper = function()
    self:drawList()
    onUnloadHelper()
  end
  self.helpers = helpers

  List:init(main, helpers, onSelectHelper)
  Detail:init(detail)
end

function UI:refresh()
  Overview:refresh()
  Detail:refresh()
end

---@param helper Helper
function UI:selectHelper(helper)
  self.main:DeleteAll()
  Overview:init(self.main, helper, self.onUnloadHelper, function(n) self.onSelectHelper("quest", n) end)
  Detail:activateHelper(helper)
end

function UI:drawList()
  self.main:DeleteAll()
  List:init(self.main, self.helpers, self.onSelectHelper)
  Detail:deactivateHelper()
end

return UI
