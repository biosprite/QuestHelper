local Container = require("src/ui/overview/core/container")
local Inset = require("src/ui/overview/core/inset")
local OpenButton = require("src/ui/overview/nodes/open_button")
local ReqHeader = require("src/ui/overview/nodes/requirement_header")
local RequirementRow = require("src/ui/overview/nodes/requirement_row")
local Style = require("src/ui/style")

---@alias ReqSubSectionData { label: string, rows: ReqRow[], bg: boolean? }

---The small subsection that is visible at the start of a new section
---@class RequirementSubsection: ContainerUI
---@field alwaysOpen boolean
---@field isSection boolean
---@field opened boolean
---@field onSelect fun(name: string)?
---@field private _reqBg ui.Rectangle
local RequirementSubsection = setmetatable({}, Container)
RequirementSubsection.__index = RequirementSubsection

---@param parent ui.ComponentCollection
---@param onSelect fun(name: string)?
---@param opts {alwaysOpen: boolean?, isSection: boolean?}?
---@return RequirementSubsection
function RequirementSubsection:new(parent, onSelect, opts)
  opts = opts or {}

  local c = Container.new(self, parent)
  c.opened = false
  c.alwaysOpen = opts.alwaysOpen or false
  c.isSection = opts.isSection or false
  c.onSelect = onSelect

  return c
end

---@param data ReqSubSectionData
function RequirementSubsection:build(data)
  self:clearChildren()
  if self._reqBg then self._reqBg:Destroy() end

  local header = ReqHeader:new(self.layer, function()
    self.opened = false
    self:rebuild(data)
  end, self.alwaysOpen, self.isSection)
  self:addChild(header)
  header:rebuild({ label = data.label, bg = data.bg, opened = self.opened })

  if #data.rows == 0 then
    self.height = 0
    return
  end

  if data.bg then
    self._reqBg = ui.Rectangle.new(self.layer)
    self._reqBg:SetSize(0, 0, 1)
    self._reqBg.fill = true
    self._reqBg.colour = Vector4.new(1, 1, 1, 0.1)
  end

  if not self.alwaysOpen and not self.opened then
    self:_buildButton(data)
    return
  end

  if self.isSection then
    local inset = Inset:new(self.layer, Style.SECTION_REQS_PAD, Style.SECTION_REQS_PAD)
    inset:beginBatch()

    for _, row in ipairs(data.rows) do
      local node = RequirementRow:new(inset.layer)
      inset:addChild(node)
      node:rebuild({
        text = row.text,
        met = row.met,
        rightAlign = row.rightAlign,
        icon = row.icon,
        item = row.item,
        itemQty = row.itemQty,
        note = row.note,
      })
      if self.onSelect then node:addOnClick(function() self.onSelect(row.text) end) end
    end
    inset:endBatch()
    self:addChild(inset)
  else
    for _, row in ipairs(data.rows) do
      local node = RequirementRow:new(self.layer)
      self:addChild(node)
      node:rebuild({
        text = row.text,
        met = row.met,
        rightAlign = row.rightAlign,
        icon = row.icon,
        item = row.item,
        itemQty = row.itemQty,
        note = row.note,
      })
      if self.onSelect then node:addOnClick(function() self.onSelect(row.text) end) end
    end
  end

  self:restack()
  if data.bg then self._reqBg:SetHeight(self.height) end

  self.height = self.height + Style.HEADER_MARGIN_Y
end

function RequirementSubsection:_buildButton(data)
  local btn = OpenButton:new(self.layer)
  self:addChild(btn)
  btn:rebuild(function()
    self.opened = true
    self:rebuild(data)
  end)
end

return RequirementSubsection
