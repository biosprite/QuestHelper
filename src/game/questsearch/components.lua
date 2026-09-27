---@class QuestSearchComponents
---@field interfaceName string
---@field embedded boolean
local Components = {}
Components.__index = Components

---@param interfaceName string
---@param embedded boolean?
---@return QuestSearchComponents
function Components.new(interfaceName, embedded)
  return setmetatable({ interfaceName = interfaceName, embedded = embedded == true }, Components)
end

---@param componentName string
---@return ui.Component?
function Components:Get(componentName)
  local combinedID = id.Component[self.interfaceName .. "__" .. componentName]
  if combinedID == nil then
    return nil
  end
  return ui.Interfaces:GetComponent(combinedID)
end

---@return ui.Interface?
function Components:GetInterface()
  local interfaceID = id.Interface[self.interfaceName]
  if interfaceID == nil then return nil end
  return ui.Interfaces:GetInterface(interfaceID)
end

---@return ui.Component?
function Components:GetHost()
  if self.embedded then return self:Get("LIST_MAIN") end
  local combinedID = id.Component.TOPLEVEL_V2__QUESTLIST_WINDOW_CONTENT
  if combinedID == nil then return nil end
  return ui.Interfaces:GetComponent(combinedID)
end

return Components
