local Layout = require("src/ui-new/layout")

---DetailUI is the UI containing the detailed current step, if active
---@class DetailUI
---@field root ui.GroupBox
---@field helper Helper?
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
  self.root:DeleteAll()
  self:buildBody()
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

  local leaf = self.helper:getCurrentLeaf()
  if not leaf then
    st.content = "No step is active."
    return
  end

  st.content = leaf:getActiveText() or "No guidance available"
end

return DetailUI
