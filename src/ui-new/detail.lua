local Layout = require("src/ui-new/layout")

---DetailUI is the UI containing the detailed current step, if active
---@class DetailUI
---@field root ui.GroupBox
---@field helper Helper?
---@field private _currSig string?
local DetailUI = {}

function DetailUI:init(root, helper)
  self.root = root
  self.helper = helper

  self:refresh()
end

function DetailUI:activateHelper(helper)
  self.helper = helper
  self:refresh()
end

function DetailUI:deactivateHelper()
  self.helper = nil
  self:refresh()
end

function DetailUI:refresh()
  -- don't redraw when no change
  if self._currSig and self._currSig == self:getText() then return end
  self.root:DeleteAll()
  self:buildBody()
end

---@private
---@return string?
function DetailUI:getText()
  if not self.helper then return nil end

  local leaf = self.helper:getCurrentLeaf()
  if not leaf then return nil end

  return leaf:getActiveText()
end

function DetailUI:buildBody()
  -- The window title bar (prettyui.Window "Current Step") replaces the old in-content
  -- title + divider, so we just render the guidance text filling the content area.
  local st = ui.Text.new(self.root)
  st:SetConfig(Layout.txtCfg)
  st:SetSize(-12, -8, 1, 1)
  st:SetPos(6, 4)
  st.alignVertical = ui.AlignMode.CENTRE
  if not self.helper then
    st.content = "No helper is active, select one to get started."
    return
  end

  local txt = self:getText()
  if not txt then
    st.content = "No guidance is available"
    self._currSig = nil
    return
  end

  st.content = txt or ""
  self._currSig = txt or ""
end

return DetailUI
