local Container = require("src/ui/overview/core/container")
local Inset = require("src/ui/overview/core/inset")
local OpenButton = require("src/ui/overview/nodes/open_button")
local ReqHeader = require("src/ui/overview/nodes/requirement_header")
local RequirementRow = require("src/ui/overview/nodes/requirement_row")
local Style = require("src/ui/style")

---@alias ReqSubSectionData { label: string, rows: ReqRow[], bg: boolean? }

-- a dropdown's parts sit this far in
local PART_INDENT = 16

---The small subsection that is visible at the start of a new section
---@class RequirementSubsection: ContainerUI
---@field alwaysOpen boolean
---@field isSection boolean
---@field opened boolean
---@field onSelect fun(name: string)?
---@field private _reqBg ui.Rectangle
---@field private _dropdowns table<Composite, boolean> opened or closed by a click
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
  c._dropdowns = setmetatable({}, { __mode = "k" }) --[[@as table<Composite, boolean>]]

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
    self:_addRows(inset, data.rows, data)
    inset:endBatch()
    self:addChild(inset)
  else
    self:_addRows(self, data.rows, data)
  end

  self:restack()
  if data.bg then self._reqBg:SetHeight(self.height) end

  self.height = self.height + Style.HEADER_MARGIN_Y
end

---Rows, and an open dropdown's parts
---@param owner ContainerUI
---@param rows ReqRow[]
---@param data ReqSubSectionData rebuilt on a dropdown click
---@private
function RequirementSubsection:_addRows(owner, rows, data)
  for _, row in ipairs(rows) do
    local open = row.parts and self._dropdowns[row.composite]
    if row.parts and open == nil then open = row.open end
    local node = RequirementRow:new(owner.layer)
    owner:addChild(node)
    node:rebuild({
      text = (row.parts and (open and "- " or "+ ") or "") .. row.text,
      met = row.met,
      rightAlign = row.rightAlign,
      icon = row.icon,
      item = row.item,
      itemQty = row.itemQty,
      -- an open dropdown's rows say it
      note = not open and row.note or nil,
    })
    if row.parts then
      node:addOnClick(function()
        self._dropdowns[row.composite] = not open
        self:rebuild(data)
      end)
    elseif self.onSelect then
      node:addOnClick(function() self.onSelect(row.text) end)
    end

    if open then
      local inset = Inset:new(owner.layer, PART_INDENT)
      self:_addRows(inset, row.parts, data)
      inset:restack()
      owner:addChild(inset)
    end
  end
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
