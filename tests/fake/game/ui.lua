local core = require("tests/fake/game/core")

local FIELDS = {
  interfaceID = true,
  staticID = true,
  categoryID = true,
  dynamicID = true,
  x = true,
  y = true,
  width = true,
  height = true,
  visible = true,
  visibleGlobal = true,
  hidden = true,
  alpha = true,
  content = true,
  label = true,
  associatedObjectID = true,
  spriteID = true,
  opConfig = true,
  fill = true,
  colour = true,
  clickthrough = true,
  parent = true,
  type = true,
  xyGlobal = true,
}

--
-- a ui.Component
--

local methods = {}
-- text components are not collections
local COLLECTION_ONLY = { IterateDynamicComponents = true, IterateStaticComponents = true }
local mt = {
  __index = function(c, k)
    if COLLECTION_ONLY[k] and rawget(c, "content") ~= nil then return nil end
    if methods[k] then return methods[k] end
    if FIELDS[k] or (type(k) == "string" and k:sub(1, 1) == "_") then return nil end
    error(("the fake ui.Component has no field %q; add it in tests/fake/game/ui.lua if the game has it"):format(tostring(k)), 2)
  end,
}

local function newComponent(fields, calls)
  local c = setmetatable(fields, mt)
  c.categoryID, c.dynamicID = fields.categoryID or -1, fields.dynamicID or -1
  c.visible = fields.visible ~= false
  c.alpha = fields.alpha or 255
  c.visibleGlobal = c.visible
  c._statics, c._dynamics, c._calls = {}, {}, calls
  return c
end

local function remove(list, item)
  for i, x in ipairs(list) do
    if x == item then return table.remove(list, i) end
  end
end

local function iterate(list, fn)
  for _, child in ipairs({ table.unpack(list) }) do
    if not child._dead and fn(child, child.visible ~= false) then return end
  end
end

function methods:IterateDynamicComponents(fn) iterate(self._dynamics, fn) end
function methods:IterateStaticComponents(fn) iterate(self._statics, fn) end

function methods:SetPos(x, y)
  self._calls.SetPos = self._calls.SetPos + 1
  self.x, self.y = x, y
end

function methods:SetSize(w, h)
  self._calls.SetSize = self._calls.SetSize + 1
  self.width, self.height = w, h
end

function methods:MoveToFront()
  self._calls.MoveToFront = self._calls.MoveToFront + 1
  if not self._parent then return end
  remove(self._parent._dynamics, self)
  table.insert(self._parent._dynamics, self)
end

function methods:Destroy()
  if self._dead then return end
  self._dead = true
  if self._parent then remove(self._parent._dynamics, self) end
  for _, child in ipairs({ table.unpack(self._dynamics) }) do
    child:Destroy()
  end
end

local function addChild(parent, child)
  child._parent = parent
  child.parent = parent
  table.insert(parent._dynamics, child)
end

local function root(c)
  while c._parent do
    c = c._parent
  end
  return c
end

local function isShown(c)
  while c do
    if c.hidden then return false end
    c = c._parent
  end
  return true
end

--
-- the interfaces of one game, as t.ui
--

---Interfaces the tests open and inspect, as t.ui.
---@class FakeInterfaces
---@field calls { SetPos: integer, SetSize: integer, MoveToFront: integer, GetComponent: integer, GetInterface: integer } # client calls made so far
---@field private _open table<integer, table>
---@field private _single table<integer, any>
---@field private _created table[]
local Interfaces = {}
Interfaces.__index = Interfaces

-- the client finds dynamics nested under dynamics too
local function findDynamic(list, category, dynamic)
  for _, c in ipairs(list) do
    if c.categoryID == category and c.dynamicID == dynamic then return c end
    local nested = findDynamic(c._dynamics, category, dynamic)
    if nested then return nested end
  end
end

---A dynamic child of parent. Left out, the ids are the parent's category and the next free id after the parent's;
---one id is used once under a static component, at any depth.
function Interfaces:_attach(kind, parent, category, dynamic)
  if getmetatable(parent) ~= mt then return core.lenient() end
  if parent._dead then return nil end
  local siblings = root(parent)._dynamics
  category = category or math.max(parent.categoryID, 0)
  if not dynamic then
    dynamic = parent.dynamicID + 1
    while findDynamic(siblings, category, dynamic) do
      dynamic = dynamic + 1
    end
  elseif findDynamic(siblings, category, dynamic) then
    local message = "Failed to create %s (category=%d ID=%d) - a component with this category and ID already exists."
    error(message:format(kind, category, dynamic), 2)
  end
  local c = newComponent({
    interfaceID = parent.interfaceID,
    staticID = parent.staticID,
    categoryID = category,
    dynamicID = dynamic,
    x = 0,
    y = 0,
    width = 0,
    height = 0,
  }, self.calls)
  c._kind = kind
  addChild(parent, c)
  table.insert(self._created, c)
  return c
end

function Interfaces:_getComponent(a, b, category, dynamic)
  self.calls.GetComponent = self.calls.GetComponent + 1
  if b == nil then
    if self._single[a] then return self._single[a] end
    a, b = a >> 16, a & 0xFFFF
  end
  -- the real client dies on this, past pcall
  if dynamic ~= nil and category == nil then error("GetComponent was given a dynamicID with a nil categoryID", 2) end
  local iface = self._open[a]
  local static = iface and iface._byStatic[b]
  if not static or category == nil then return static end
  return findDynamic(static._dynamics, category, dynamic)
end

function Interfaces:_addDynamics(parent, specs)
  for i, d in ipairs(specs or {}) do
    local child = newComponent({
      interfaceID = parent.interfaceID,
      staticID = parent.staticID,
      categoryID = d.categoryID or 0,
      dynamicID = d.dynamicID or i - 1,
      x = d.x or 0,
      y = d.y or 0,
      width = d.width or 36,
      height = d.height or 32,
      content = d.content,
      associatedObjectID = d.objectID or -1,
      spriteID = d.sprite,
      type = (d.sprite or d.objectID) and "ui.ComponentType.SPRITE" or nil,
      opConfig = d.opConfig,
    }, self.calls)
    addChild(parent, child)
    self:_addDynamics(child, d.dynamics)
  end
end

---@param ifaceId integer
---@param statics table[]
---@return table interface
function Interfaces:open(ifaceId, statics)
  local byStatic = {}
  for _, s in ipairs(statics) do
    local fields = { interfaceID = ifaceId, staticID = s.staticID, x = 0, y = 0, width = s.width or 500, height = s.height or 300 }
    fields.x, fields.y, fields.xyGlobal = s.x or 0, s.y or 0, s.xyGlobal
    fields.content = s.content
    fields.hidden, fields.visible, fields.alpha = s.hidden, s.visible, s.alpha
    fields.associatedObjectID = s.objectID
    byStatic[s.staticID] = newComponent(fields, self.calls)
  end
  for _, s in ipairs(statics) do
    local c = byStatic[s.staticID]
    if s.parent then
      table.insert(byStatic[s.parent]._statics, c)
      c.parent = byStatic[s.parent]
    end
    self:_addDynamics(c, s.dynamics)
  end

  local calls = self.calls
  local iface = {
    _byStatic = byStatic,
    GetComponent = function(_, sid)
      calls.GetComponent = calls.GetComponent + 1
      return byStatic[sid]
    end,
  }
  self._open[ifaceId] = iface
  return iface
end

---@param ifaceId integer
function Interfaces:close(ifaceId)
  local iface = self._open[ifaceId]
  if not iface then return end
  for _, c in pairs(iface._byStatic) do
    c:Destroy()
  end
  self._open[ifaceId] = nil
end

---Components the plugin created that still exist.
---@param kind ("Layer"|"Rectangle")? # all when nil
---@return integer total, integer visible
function Interfaces:alive(kind)
  local total, visible = 0, 0
  for _, c in ipairs(self._created) do
    local alive = not c._dead and not root(c)._dead and (kind == nil or c._kind == kind)
    if alive then total = total + 1 end
    if alive and isShown(c) then visible = visible + 1 end
  end
  return total, visible
end

---Components the plugin ever created, dead ones included.
---@return integer
function Interfaces:created() return #self._created end

---Where the plugin's boxes were drawn.
---@return string # "x,y" of each, sorted
function Interfaces:boxes()
  local at = {}
  for _, c in ipairs(self._created) do
    if c._kind == "Rectangle" then at[#at + 1] = ("%d,%d"):format(c.x, c.y) end
  end
  table.sort(at)
  return table.concat(at, " ")
end

---Puts an object in a slot without rebuilding the interface
---@param ifaceId integer
---@param slot integer 1-based
---@param objId integer -1 for empty
function Interfaces:setSlot(ifaceId, slot, objId)
  local iface = self._open[ifaceId]
  local c = iface and iface._byStatic[0]._dynamics[slot]
  if c then c.associatedObjectID = objId end
end

---An inventory: one static container whose dynamic children are slots holding object ids.
---@param ifaceId integer
---@param slots integer[] object id per slot, -1 for empty
---@return table interface
function Interfaces:openInventory(ifaceId, slots)
  local dynamics = {}
  for i, objId in ipairs(slots) do
    dynamics[i] = { objectID = objId, x = ((i - 1) % 4) * 42, y = ((i - 1) // 4) * 36, width = 36, height = 32 }
  end
  return self:open(ifaceId, { { staticID = 0, dynamics = dynamics } })
end

---a static list whose dynamic children are option rows. With nested, each row
---holds its text in a dynamic child of its own.
---@param ifaceId integer
---@param options string[]
---@param nested boolean?
---@return table interface
function Interfaces:openDialogue(ifaceId, options, nested)
  local dynamics = {}
  for i, text in ipairs(options) do
    local row = { content = text, y = i * 24, width = 300, height = 24 }
    if nested then row = { y = i * 24, width = 300, height = 24, dynamics = { { content = text, width = 300, height = 20 } } } end
    dynamics[i] = row
  end
  return self:open(ifaceId, { { staticID = 0, dynamics = dynamics } })
end

--
-- install
--

local function newUi(state, owners)
  local alignMode = owners["ui.AlignMode"] and core.enum("ui.AlignMode", owners["ui.AlignMode"]) or core.lenient()
  local api = {
    AlignMode = alignMode,
    ComponentType = core.enum("ui.ComponentType", { "LABEL", "SPRITE" }),
    Interfaces = core.object("ui.Interfaces", {
      GetInterface = function(_, ifaceId)
        state.calls.GetInterface = state.calls.GetInterface + 1
        return state._open[ifaceId]
      end,
      GetComponent = function(_, ...) return state:_getComponent(...) end,
    }),
    Layer = core.object("ui.Layer table", {
      new = function(parent, category, dynamic) return state:_attach("Layer", parent, category, dynamic) end,
    }),
    Rectangle = core.object("ui.Rectangle table", {
      new = function(parent, category, dynamic) return state:_attach("Rectangle", parent, category, dynamic) end,
    }),
  }
  return setmetatable(api, { __index = function() return core.lenient() end })
end

return {
  install = function(game)
    local state = setmetatable({
      calls = { SetPos = 0, SetSize = 0, MoveToFront = 0, GetComponent = 0, GetInterface = 0 },
      _open = {},
      _single = { [game.id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_BOTTOM] = core.lenient() },
      _created = {},
    }, Interfaces)

    game.expose("ui", newUi(state, core.enumNames()))
    game.expose("prettyui", core.lenient())
    game.expose("utils", core.object("utils", { CalcTextWidth = function() return 0 end }))
    game.interfaces = state
  end,
}
