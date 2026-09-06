local DetailedStep = require("src/steps/detailed")
local WidgetRequirement = require("src/requirements/widget")

local EMOTES = 590
local EMOTES_ROOT = EMOTES << 16 | 13
local LISTS = { 11, 1, 12 }
local PAD = 3

---@class EmoteStep: DetailedStep
---@field emote string
---@field private _marks table<string, ui.Rectangle>
local EmoteStep = setmetatable({}, DetailedStep)
EmoteStep.__index = EmoteStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param emote string The emote's name as the tab shows it
---@param coord CoordGrid?
---@return T
function EmoteStep:new(helper, text, emote, coord, ...)
  local s = DetailedStep.new(self, helper, text or "", coord, ...)
  s.emote = emote
  s._marks = {}
  return s
end

---@return WidgetRequirement
function EmoteStep.tabOpen() return WidgetRequirement:new("static", { EMOTES_ROOT }, true, false) end

local function namesEmote(comp, emote)
  local ops = comp.opConfig
  if ops == nil then return false end
  if ops.opBaseName == emote then return true end
  for _, name in ipairs(ops.opNames or {}) do
    if name == emote then return true end
  end
  return false
end

---In the list, over the button a graphic takes no children. A mark that is showing is left
---alone, un-hiding it puts it behind the icons.
---@param list ui.ComponentCollection
---@param comp ui.Component
---@param alpha number
---@return string
---@private
function EmoteStep:_mark(list, comp, alpha)
  local key = list.staticID .. ":" .. comp.dynamicID
  local mark = self._marks[key]
  if mark == nil then
    mark = ui.Rectangle.new(list)
    if mark == nil then return key end
    mark.fill = true
    mark.clickthrough = true
    self._marks[key] = mark
  end
  mark:SetPos(comp.x - PAD, comp.y - PAD)
  mark:SetSize(comp.width + 2 * PAD, comp.height + 2 * PAD)
  mark.colour = Vector4.new(0.0, 1.0, 1.0, alpha)
  if mark.hidden then mark.hidden = false end
  mark:MoveToFront()
  return key
end

---@param alpha number
function EmoteStep:markEmotes(alpha)
  local wanted = {}
  local tab = ui.Interfaces:GetInterface(EMOTES)
  if tab ~= nil then
    for _, sid in ipairs(LISTS) do
      local list = tab:GetComponent(sid) --[[@as ui.ComponentCollection?]]
      if list ~= nil then
        list:IterateDynamicComponents(function(comp)
          if comp ~= nil and comp.visible and namesEmote(comp, self.emote) then wanted[self:_mark(list, comp, alpha)] = true end
          return false
        end)
      end
    end
  end
  for key, mark in pairs(self._marks) do
    if not wanted[key] then mark.hidden = true end
  end
end

---@protected
function EmoteStep:_renderContent(overlay)
  DetailedStep._renderContent(self, overlay)
  self:markEmotes(overlay.boxAlpha or 0.5)
end

function EmoteStep:clearRender()
  DetailedStep.clearRender(self)
  for _, mark in pairs(self._marks) do
    mark.hidden = true
  end
end

function EmoteStep:shutDown()
  DetailedStep.shutDown(self)
  for _, mark in pairs(self._marks) do
    mark:Destroy()
  end
  self._marks = {}
end

return EmoteStep
