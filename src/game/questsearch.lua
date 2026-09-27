local Components = require("src/game/questsearch/components")
local Constants = require("src/game/questsearch/constants")
local NativeLayout = require("src/game/questsearch/native_layout")
local QuestFilter = require("src/game/questsearch/quest_filter")
local SearchUI = require("src/game/questsearch/search_ui")

---@class QuestSearch
---@field attached boolean
---@field views QuestSearchView[]
---@field helperNames string[] Journal names of the quests that have a helper
local QuestSearch = {}
QuestSearch.__index = QuestSearch

---@class QuestSearchView
---@field components QuestSearchComponents
---@field interface ui.Interface?
---@field layout QuestSearchLayout?
---@field filter NativeQuestFilter?
---@field searchUI QuestSearchUI?

---@return QuestSearch
function QuestSearch.new()
  return setmetatable({
    attached = false,
    helperNames = {},
    views = {
      { components = Components.new("QUESTLIST_V4") },
      { components = Components.new("TOPLEVEL_V2_PARENT_SUBOVERLAY_QUESTLIST_V4", true) },
    },
  }, QuestSearch)
end

---@param components QuestSearchComponents
---@return ui.Interface? loaded
---@return ui.Interface? open
local function currentOpenInterface(components)
  local interface = components:GetInterface()
  if interface == nil then return nil, nil end

  local listMain = components:Get("LIST_MAIN")
  local quests = components:Get("QUESTS")
  if listMain == nil or quests == nil then return interface, nil end

  local open = listMain.visible and quests.visible and listMain.width > 0 and listMain.height > 0
  return interface, open and interface or nil
end

---@param view QuestSearchView
---@param restore boolean
---@return nil
function QuestSearch:_detach(view, restore)
  if restore then
    if view.filter then view.filter:Restore() end
    if view.layout then view.layout:Restore() end
  end
  if view.searchUI then view.searchUI:Destroy() end

  view.interface, view.layout, view.filter, view.searchUI = nil, nil, nil, nil
end

---@param view QuestSearchView
---@param interface ui.Interface
---@return boolean
function QuestSearch:_attach(view, interface)
  local layout = NativeLayout.new(view.components)
  if layout == nil then return false end

  local filter = QuestFilter.new(view.components, self.helperNames)
  local searchUI, searchError = SearchUI.new(layout, filter)
  if searchUI == nil then
    layout:Restore()
    log("[quest-search] " .. tostring(searchError))
    return false
  end
  if not layout:Apply() then
    searchUI:Destroy()
    layout:Restore()
    return false
  end

  view.interface, view.layout, view.filter, view.searchUI = interface, layout, filter, searchUI
  return true
end

---@param view QuestSearchView
---@param event table
---@return nil
function QuestSearch:_updateView(view, event)
  local interval = view.interface == nil and Constants.CLOSED_POLL_INTERVAL or Constants.ACTIVE_UPDATE_INTERVAL
  if event.logicTick % interval ~= 0 then return end

  local loadedInterface, openInterface = currentOpenInterface(view.components)
  if openInterface ~= view.interface then
    if view.interface then
      -- A replacement interface must never inherit the old journal's geometry or status.
      self:_detach(view, loadedInterface == view.interface)
    end
    if openInterface then self:_attach(view, openInterface) end
    return
  end

  if openInterface then
    if not view.layout:Apply() then self:_detach(view, true); return end
    view.searchUI:Update()
    if view.filter:NeedsUpdate() and event.logicTick % Constants.FILTER_INTERVAL == 0 then view.filter:Apply() end
  end
end

---@param event table
---@return nil
function QuestSearch:_onLogic(event)
  for _, view in ipairs(self.views) do self:_updateView(view, event) end
end

---Only lists attached after this call use the new names.
---@param helperNames string[] Journal names of the quests that have a helper
---@return nil
function QuestSearch:setHelperNames(helperNames)
  self.helperNames = helperNames
end

---@return nil
function QuestSearch:start()
  if self.attached then return end
  Event.Logic.Subscribe(Constants.EVENT_ID, function(event) self:_onLogic(event) end)
  self.attached = true
end

---@return nil
function QuestSearch:stop()
  if self.attached then Event.Logic.Unsubscribe(Constants.EVENT_ID) end
  self.attached = false
  for _, view in ipairs(self.views) do
    self:_detach(view, view.interface ~= nil and view.components:GetInterface() == view.interface)
  end
end

return QuestSearch
