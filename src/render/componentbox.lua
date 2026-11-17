-- Pulsing boxes over client components, shared by the Make-X and spell highlights.
local Settings = require("src/core/settings")

local ComponentBox = {}

---Gets a component by packed id
---@param packed integer?
---@return ui.Component?
function ComponentBox.get(packed)
  -- never hand the client a nil
  if type(packed) ~= "number" then return nil end
  return ui.Interfaces:GetComponent(packed)
end

---@param c ui.Component?
---@return boolean
function ComponentBox.showing(c) return c ~= nil and c.visibleGlobal and c.height > 0 end

---A box over c, drawn in list
---@param list ui.Component
---@param c ui.Component
---@return table
function ComponentBox.on(list, c) return { parent = list, x = c.x, y = c.y, w = c.width, h = c.height } end

---A box over c, drawn in its parent
---@param c ui.Component
---@return table
function ComponentBox.over(c) return ComponentBox.on(c.parent, c) end

---@param t table
---@return string
local function keyOf(t) return table.concat({ t.parent.interfaceID, t.parent.staticID, t.x, t.y, t.w, t.h }, ":") end

---Shows exactly these boxes and removes the rest
---@param boxes WidgetHighlight
---@param targets table[]
---@param time number seconds of pulse so far
---@return boolean shown something is boxed
function ComponentBox.showOnly(boxes, targets, time)
  local want = {}
  for _, t in ipairs(targets) do
    if t.parent then want[keyOf(t)] = t end
  end
  for key in pairs(boxes.byKey) do
    if not want[key] then boxes:remove(key) end
  end
  if not next(want) then return false end

  local pulse = Settings.get("pulse") and (0.5 + 0.5 * math.sin(time * 5)) or 0.5
  local colour = Settings.vector("widgetColour", 0.22 + 0.30 * pulse)
  for key, t in pairs(want) do
    local box = boxes:ensureHl(t, key)
    if box then
      box.colour = colour
      box.hidden = false
    end
  end
  return true
end

return ComponentBox
