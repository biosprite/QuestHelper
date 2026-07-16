-- On-screen debug console (network-free log viewer).
local Class = require("src/class")
local UIUtil = require("src/ui/util")

---@class (exact) Console
---@field new fun(...): Console
---@field lines any[]
---@field history any[]
---@field dirty boolean
---@field wctr integer
---@field built  boolean
---@field disabled boolean
---@field rows any[]
---@field onScreen  boolean
---@field container ui.GroupBox?
---@field panel ui.Panel?
local Console = Class()

local MAX_LINES = 14
local MAXCHARS = 110

local HISTORY = 150

function Console:init()
  self.lines = {}
  self.history = {}
  self.dirty = false
  self.wctr = 0
  self.built = false
  self.disabled = false
  self.rows = {}

  self.onScreen = false
end

function Console:capture(...)
  local n = select("#", ...)
  local parts = {}
  for i = 1, n do
    parts[i] = tostring((select(i, ...)))
  end
  local line = table.concat(parts, " ")
  if #line > MAXCHARS then line = line:sub(1, MAXCHARS - 1) .. "…" end
  local b = self.lines
  b[#b + 1] = line
  while #b > MAX_LINES do
    table.remove(b, 1)
  end
  local h = self.history
  h[#h + 1] = line
  while #h > HISTORY do
    table.remove(h, 1)
  end
  self.dirty = true
end

function Console:ensureBuilt()
  if self.built then return true end
  if self.disabled then return false end
  local ok, err = pcall(function()
    local parent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP)
    if parent == nil then error("game area component not loaded") end
    self.container = ui.GroupBox.new(parent --[[@as ui.ComponentCollection]])
    pcall(function() self.container.stylesheetID = id.StyleSheet.GROUPBOX_CONTENT_PANEL end)
    self.container:SetSize(-20, 230, 1.0)
    self.container:SetPos(10, -240, 0.0, 1.0)
    self.panel = ui.Panel.new(self.container)
    self.panel.isVertical = true
    self.panel.spacing = 1
    self.panel:SetSize(-12, -12, 1.0, 1.0)
    self.panel:SetPos(6, 6)
    for i = 1, MAX_LINES do
      local row = ui.Text.new(self.panel)
      row:SetSize(0, UIUtil.LINE_H)
      pcall(function() row.font = id.Font.MUSEO_SANS_15PT_REGULAR end)
      pcall(function() row.colour = Vector4.new(0.8, 0.95, 0.8, 1.0) end)
      row.content = ""
      row.hidden = true
      self.rows[i] = row
    end
    self.built = true
  end)
  if not ok then
    self.disabled = true
    if log then log("[console] disabled: " .. tostring(err)) end
    return false
  end
  return true
end

function Console:update()
  if not self.dirty then return end
  self.dirty = false

  self.wctr = self.wctr + 1
  if self.wctr % 4 == 0 then pcall(function() PersistentDB:SetString("devlog", table.concat(self.history, "\n")) end) end

  if not self.onScreen then return end
  if not self:ensureBuilt() then return end
  for i = 1, MAX_LINES do
    local row, text = self.rows[i], self.lines[i]
    if text then
      row.content = text
      row.hidden = false
    else
      row.hidden = true
    end
  end
  self.container.hidden = false
end

return Console
