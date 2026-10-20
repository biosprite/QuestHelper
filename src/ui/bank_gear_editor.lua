---@class BankGearEditor
---@field window table prettyui window
---@field page GearUI
---@field closed boolean
---@field host ui.Component
local BankGearEditor = {}
BankGearEditor.__index = BankGearEditor

---@param host ui.Component
---@param panel table
---@param preferredHeight number
---@return number
---@return number
---@return number
---@return number
local function bounds(host, panel, preferredHeight)
  local width = math.min(panel.root.width, host.width - 16)
  local x = math.max(8, math.min(panel.root.x, host.width - width - 8))
  local y = math.max(8, math.min(panel.root.y + panel.root.height + 8, host.height - 148))
  return x, y, width, math.min(preferredHeight, host.height - y - 8)
end

---@param host ui.Component
---@param panel table
---@param descriptor table
---@return table
function BankGearEditor.new(host, panel, descriptor)
  local self = setmetatable({ host = host }, BankGearEditor)
  local x, y, width, height = bounds(host, panel, descriptor.kind == "food" and 260 or 560)
  self.window = prettyui.Window.new(host, {
    title = descriptor.title,
    x = x,
    y = y,
    width = width,
    height = height,
    minWidth = 220,
    minHeight = 140,
    onClose = function() self.closed = true end,
  })
  self.page = require("src/ui/gear_settings").new(
    self.window.content,
    { style = descriptor.style },
    { compact = true, kind = descriptor.kind }
  )
  self:refresh(panel)
  return self
end

---@param panel table
---@return nil
function BankGearEditor:refresh(panel)
  self.page:refresh()
  local frameHeight = self.window.root.height - self.window.content.height
  local preferredHeight = self.page.state.editing and 560 or math.max(140, math.min(560, self.page.view.contentHeight + frameHeight))
  local x, y, width, height = bounds(self.host, panel, preferredHeight)
  local signature = table.concat({ x, y, width, height }, ":")
  if signature ~= self.bounds then
    self.bounds = signature
    self.window.root:SetPos(x, y)
    self.window:SetSize(width, height)
    self.window.titleDrag:SetPos(x, y)
    self.window.titleDrag:SetWidth(self.window.closeButton.x - 6)
    self.page:refresh()
  end
end

---@return nil
function BankGearEditor:Destroy()
  self.page:Destroy()
  self.window:Destroy()
end

return BankGearEditor
