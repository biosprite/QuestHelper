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
  self:buildTitle()
end

function DetailUI:buildTitle()
  local txt = "Quest Helper"
  if self.helper then txt = self.helper.name:gsub("%s*%(miniquest%)%s*", "") end

  local t = ui.Text.new(self.root)
  t:SetConfig(Layout.accentCfg)
  t:SetSize(0, Layout.txtHeight, 1)
  t:AlignTo(ui.AlignMode.CENTRE)
  t.content = txt

  local div = ui.Line.new(self.root)
  div:SetSize(0, 0, 1)
  div:SetPos(0, Layout.txtHeight + 2)
  div.width = 1
  div.colour = Layout.goldAccent

  local st = ui.Text.new(self.root)
  st:SetConfig(Layout.txtCfg)
  st:SetSize(0, -Layout.txtHeight - 2, 1, 1)
  st:SetPos(0, Layout.txtHeight + 2)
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

local function buildCurrentLines(helper)
  local lines = {}
  ---@param kind Kind
  ---@param text string
  ---@param met boolean?
  local function add(kind, text, met) lines[#lines + 1] = { kind = kind, text = text, met = met } end

  add(Kind.TITLE, helper.name or "Helper")

  local leaf = helper:getCurrentLeaf()
  if leaf then
    local shown = false
    for _, t in ipairs(leaf:getText()) do
      if t and t ~= "" then
        add(Kind.STEP, t)
        shown = true
      end
    end

    if not shown and helper.topStep and helper.topStep.getActiveText then
      local t = helper.topStep:getActiveText()
      if t and t ~= "" then add(Kind.STEP, t) end
    end
  else
    add(Kind.STEP, "Helper complete, or not started.")
  end

  if leaf and leaf.coord then
    local lode, dist = Lodestones.nearestTo(leaf.coord)
    if lode then
      local suffix = (type(dist) == "number") and string.format(" (~%d tiles away)", dist) or ""
      add(Kind.REWARD, "Nearest lodestone: " .. lode.name .. suffix)
    end
  end

  if leaf then
    addReqSection(add, "Items needed", leaf.requirements or {})
    addReqSection(add, "Recommended", leaf.recommended or {})
  end

  return lines
end

return DetailUI
