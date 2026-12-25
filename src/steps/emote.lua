local DetailedStep = require("src/steps/detailed")
local IFaceWalk = require("src/render/ifacewalk")
local NpcStep = require("src/steps/npc")
local WidgetRequirement = require("src/requirements/widget")

local EMOTES = 590
local EMOTES_ROOT = EMOTES << 16 | 13
-- Legacy emotes window and the modern embedded emotes panel.
local PANELS = {
  { interface = 590 },
  { interface = 1438 },
}
local PAD = 3
local MARK_CATEGORY = 229

-- Native components can be deleted during a layout rebuild. Keep only IDs
-- between frames and resolve a live handle immediately before touching it.
local function resolveMark(rec) return ui.Interfaces:GetComponent(rec.interfaceID, rec.staticID, MARK_CATEGORY, rec.dynamicID) end

---@class EmoteStep: NpcStep
---@field emote string
---@field private _npcTarget boolean
---@field private _marks table<string, table>
local EmoteStep = setmetatable({}, NpcStep)
EmoteStep.__index = EmoteStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param emote string The emote's name as the tab shows it
---@param target CoordGrid|integer|nil An NPC config ID to highlight, or a fixed destination
---@return T
function EmoteStep:new(helper, text, emote, target, ...)
  local isNpc = type(target) == "number"
  local coord = not isNpc and target or nil
  local npcId = isNpc and target or nil
  local s = NpcStep.new(self, helper, text or "", npcId, coord, ...)
  s._npcTarget = isNpc
  s._entityDestination = isNpc
  s.allowMultipleHighlights = false
  s.emote = emote
  s._marks = {}
  s._nextMark = 0
  return s
end

---@return WidgetRequirement
function EmoteStep.tabOpen() return WidgetRequirement:new("static", { EMOTES_ROOT }, true, false) end

---@return CoordGrid?
function EmoteStep:minimapTarget()
  if self._npcTarget then return NpcStep.minimapTarget(self) end
  return DetailedStep.minimapTarget(self)
end

local function namesEmote(comp, emote)
  local ops = comp.opConfig
  if ops == nil then return false end
  local function matches(name) return name ~= nil and name:gsub("<[^>]*>", ""):match("^%s*(.-)%s*$") == emote end
  if matches(ops.opBaseName) then return true end
  local names = ops.opNames
  if names then
    -- Native action arrays can be sparse; do not stop at the first empty action.
    -- Include index zero as well as Lua's usual one-based indices.
    for i = 0, math.max(ops.numOpNames or 0, 10) do
      if matches(names[i]) then return true end
    end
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
  local key = table.concat({ list.interfaceID, list.staticID, comp.categoryID or 0, comp.dynamicID }, ":")
  local rec = self._marks[key]
  if not rec then
    if self._nextMark >= 256 then return key end
    rec = { interfaceID = list.interfaceID, staticID = list.staticID, dynamicID = self._nextMark }
    self._nextMark = self._nextMark + 1
    self._marks[key] = rec
  end
  local mark = resolveMark(rec)
  if mark == nil then
    mark = ui.Rectangle.new(list, MARK_CATEGORY, rec.dynamicID)
    if mark == nil then return key end
    mark.fill = true
    mark.clickthrough = true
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
  local targets = {}
  for _, panel in ipairs(PANELS) do
    local tab = ui.Interfaces:GetInterface(panel.interface)
    if tab then
      -- Buttons may be nested below dynamically created layers. Walk both static
      -- and dynamic children instead of examining only each list's direct children.
      IFaceWalk.walk(panel.interface, function(comp, list)
        if list and comp and comp.categoryID ~= MARK_CATEGORY and comp.visibleGlobal and namesEmote(comp, self.emote) then
          targets[#targets + 1] = { list = list, comp = comp }
        end
      end, { maxStatic = 30, fresh = true })
    end
  end
  -- Do not mutate native child collections while iterating them.
  for _, target in ipairs(targets) do
    local key = self:_mark(target.list, target.comp, alpha)
    wanted[key] = true
  end
  for key, rec in pairs(self._marks) do
    if not wanted[key] then
      local mark = resolveMark(rec)
      if mark then mark.hidden = true end
    end
  end
end

---@protected
function EmoteStep:_renderContent(overlay)
  if self._npcTarget then
    NpcStep._renderContent(self, overlay)
  else
    DetailedStep._renderContent(self, overlay)
  end
  self:markEmotes(overlay.boxAlpha or 0.5)
end

function EmoteStep:clearRender()
  NpcStep.clearRender(self)
  for _, rec in pairs(self._marks) do
    local mark = resolveMark(rec)
    if mark then mark.hidden = true end
  end
end

function EmoteStep:shutDown()
  NpcStep.shutDown(self)
  for _, rec in pairs(self._marks) do
    local mark = resolveMark(rec)
    if mark then mark:Destroy() end
  end
  self._marks = {}
  self._nextMark = 0
end

return EmoteStep
