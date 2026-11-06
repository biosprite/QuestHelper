-- Walk the components of a loaded interface.
---@class IFaceWalk
local IFaceWalk = {}
local tick, snapshots
local counters = { scans = 0, cacheHits = 0, visits = 0, lookups = 0 }

---@return table
function IFaceWalk.stats()
  return { scans = counters.scans, cacheHits = counters.cacheHits, visits = counters.visits, lookups = counters.lookups }
end

---@param value integer
---@return nil
function IFaceWalk.beginTick(value)
  if value ~= tick then
    tick, snapshots = value, {}
  end
end

---@alias VisitCallback fun(c: ui.Component, parent: ui.ComponentCollection?, visible: boolean, depth: integer)

---@param node ui.Component
---@return string
local function keyOf(node)
  if node.staticID == nil then return tostring(node) end
  return table.concat({ node.interfaceID or 0, node.staticID, node.categoryID or 0, node.dynamicID or -1 }, ":")
end

---@param node ui.Component|ui.ComponentCollection|nil
---@param visit VisitCallback
---@param depth integer
---@param budget {n : integer, maxComps: integer, maxDepth: integer, seen: table<string, boolean>}
local function recurse(node, visit, depth, budget)
  if node == nil or depth > budget.maxDepth or budget.n <= 0 then return end

  if not node.IterateDynamicComponents then return end
  ---@cast node ui.ComponentCollection

  for _, method in ipairs({ "IterateDynamicComponents", "IterateStaticComponents" }) do
    node[method](node, function(child, visible)
      if budget.n <= 0 then return true end

      local key = keyOf(child)
      if budget.seen[key] then
        if budget.seen[key] == "root" then
          budget.seen[key] = true
          visit(child, node, visible, depth)
        end
        return false
      end

      budget.seen[key] = true
      budget.n = budget.n - 1
      visit(child, node, visible, depth)
      recurse(child, visit, depth + 1, budget)
      return budget.n <= 0
    end)
  end
end

---Walk the interface and execute the visit callback on it
---@param ifaceId integer
---@param visit VisitCallback
---@param opts {maxStatic: integer?, maxComps: integer?, maxDepth: integer?}?
function IFaceWalk.walk(ifaceId, visit, opts)
  opts = opts or {}
  local maxStatic = opts.maxStatic or 400
  local maxComps = opts.maxComps or 1200
  local maxDepth = opts.maxDepth or 10

  -- check cache this tick
  local cacheKey = table.concat({ ifaceId, maxComps, maxDepth, maxStatic }, ":")
  local cached = snapshots and snapshots[cacheKey]
  if cached then
    counters.cacheHits = counters.cacheHits + 1
    for _, entry in ipairs(cached.nodes) do
      visit(table.unpack(entry, 1, 4))
    end
    return cached.loaded
  end

  local iface = ui.Interfaces:GetInterface(ifaceId)
  local snapshot = { loaded = iface ~= nil, nodes = {} }
  if snapshots then snapshots[cacheKey] = snapshot end
  if iface == nil then return false end

  counters.scans = counters.scans + 1
  local visitor = visit
  visit = function(comp, parent, visible, depth)
    counters.visits = counters.visits + 1
    snapshot.nodes[#snapshot.nodes + 1] = { comp, parent, visible, depth }
    visitor(comp, parent, visible, depth)
  end

  local budget = { n = maxComps, maxDepth = maxDepth, seen = {} }
  for sid = 0, maxStatic do
    if budget.n <= 0 then break end

    counters.lookups = counters.lookups + 1

    local comp = iface:GetComponent(sid)
    if comp ~= nil and not budget.seen[keyOf(comp)] then
      budget.seen[keyOf(comp)] = "root"
      budget.n = budget.n - 1
      visit(comp, nil, true, 0)
      recurse(comp, visit, 1, budget)
    end
  end

  return true
end

return IFaceWalk
