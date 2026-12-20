-- Walk the components of a loaded interface.
local Util = require("src/util")

local NONE = {}

---@class IFaceWalk
local IFaceWalk = {}
local tick
local snapshots = {} ---@type table<integer, WalkSnapshot>
local counters = { scans = 0, cacheHits = 0, visits = 0, lookups = 0 }

---@return table
function IFaceWalk.stats()
  return { scans = counters.scans, cacheHits = counters.cacheHits, visits = counters.visits, lookups = counters.lookups }
end

---@param value integer
---@return nil
function IFaceWalk.beginTick(value) tick = value end

---@return integer?
function IFaceWalk.now() return tick end

---One walk, its tables refilled on the next tick
---@class WalkSnapshot
---@field tick integer?
---@field loaded boolean
---@field nodes any[] four a visit: component, parent or false, visible, depth
---@field count integer of nodes
---@field left integer components still allowed
---@field maxDepth integer
---@field seen table<integer|string, boolean|"root">
---@field visitor VisitCallback
---@field node ui.ComponentCollection? whose children are being visited
---@field depth integer
---@field each fun(child: ui.Component, visible: boolean): boolean

---@alias VisitCallback fun(c: ui.Component, parent: ui.ComponentCollection?, visible: boolean, depth: integer)

---A component's four ids packed in one number.
---@param node ui.Component
---@return integer|string
local function keyOf(node)
  if node.staticID == nil then return tostring(node) end
  return (node.interfaceID or 0) << 48 | node.staticID << 32 | ((node.categoryID or 0) + 1) << 22 | ((node.dynamicID or -1) + 1)
end

---@param snapshot WalkSnapshot
---@param comp ui.Component
---@param parent ui.ComponentCollection?
---@param visible boolean
---@param depth integer
local function record(snapshot, comp, parent, visible, depth)
  counters.visits = counters.visits + 1
  local nodes, n = snapshot.nodes, snapshot.count
  nodes[n + 1], nodes[n + 2], nodes[n + 3], nodes[n + 4] = comp, parent or false, visible, depth
  snapshot.count = n + 4
  snapshot.visitor(comp, parent, visible, depth)
end

---@param snapshot WalkSnapshot
---@param node ui.Component|ui.ComponentCollection
---@param depth integer
local function recurse(snapshot, node, depth)
  if depth > snapshot.maxDepth or snapshot.left <= 0 then return end

  if not node.IterateDynamicComponents then return end
  ---@cast node ui.ComponentCollection

  local outer, outerDepth = snapshot.node, snapshot.depth
  snapshot.node, snapshot.depth = node, depth
  node:IterateDynamicComponents(snapshot.each)
  node:IterateStaticComponents(snapshot.each)
  snapshot.node, snapshot.depth = outer, outerDepth
end

---The callback every level of a walk shares
---@param snapshot WalkSnapshot
---@return fun(child: ui.Component, visible: boolean): boolean
local function newEach(snapshot)
  return function(child, visible)
    if snapshot.left <= 0 then return true end

    local seen, key = snapshot.seen, keyOf(child)
    if seen[key] then
      if seen[key] == "root" then
        seen[key] = true
        record(snapshot, child, snapshot.node, visible, snapshot.depth)
      end
      return false
    end

    seen[key] = true
    snapshot.left = snapshot.left - 1
    record(snapshot, child, snapshot.node, visible, snapshot.depth)
    recurse(snapshot, child, snapshot.depth + 1)
    return snapshot.left <= 0
  end
end

---@param visit VisitCallback
---@return WalkSnapshot
local function newSnapshot(visit)
  local snapshot = { loaded = false, nodes = {}, seen = {}, count = 0, left = 0, maxDepth = 0, depth = 0, visitor = visit }
  snapshot.each = newEach(snapshot)
  return snapshot
end

---Walk the interface and execute the visit callback on it
---@param ifaceId integer
---@param visit VisitCallback
---@param opts {maxStatic: integer?, maxComps: integer?, maxDepth: integer?, fresh: boolean?}?
function IFaceWalk.walk(ifaceId, visit, opts)
  opts = opts or NONE
  local maxStatic = opts.maxStatic or 400
  local maxComps = opts.maxComps or 1200
  local maxDepth = opts.maxDepth or 10

  -- check cache this tick
  local cacheKey = ifaceId << 44 | maxComps << 28 | maxDepth << 20 | maxStatic
  local snapshot = not opts.fresh and snapshots[cacheKey]
  if snapshot and tick and snapshot.tick == tick then
    counters.cacheHits = counters.cacheHits + 1
    local nodes = snapshot.nodes
    for i = 1, snapshot.count, 4 do
      visit(nodes[i], nodes[i + 1] or nil, nodes[i + 2], nodes[i + 3])
    end
    return snapshot.loaded
  end

  local iface = ui.Interfaces:GetInterface(ifaceId)
  if not snapshot then
    snapshot = newSnapshot(visit)
    if not opts.fresh then snapshots[cacheKey] = snapshot end
  end
  local before = snapshot.count
  snapshot.tick, snapshot.loaded, snapshot.count = tick, iface ~= nil, 0
  snapshot.left, snapshot.maxDepth, snapshot.visitor = maxComps, maxDepth, visit
  Util.clear(snapshot.seen)
  if iface == nil then
    Util.clear(snapshot.nodes)
    return false
  end

  counters.scans = counters.scans + 1
  local seen = snapshot.seen
  for sid = 0, maxStatic do
    if snapshot.left <= 0 then break end

    counters.lookups = counters.lookups + 1

    local comp = iface:GetComponent(sid)
    if comp ~= nil and not seen[keyOf(comp)] then
      seen[keyOf(comp)] = "root"
      snapshot.left = snapshot.left - 1
      record(snapshot, comp, nil, true, 0)
      recurse(snapshot, comp, 1)
    end
  end
  for i = snapshot.count + 1, before do
    snapshot.nodes[i] = nil
  end

  return true
end

return IFaceWalk
