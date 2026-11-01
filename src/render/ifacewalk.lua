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

---@param node ui.Component
---@return string
local function keyOf(node)
  if node.staticID == nil then return tostring(node) end
  return table.concat({ node.interfaceID or 0, node.staticID, node.categoryID or 0, node.dynamicID or -1 }, ":")
end

local function safe(fn)
  local ok, v = pcall(fn)
  if ok then return v end
end

local function recurse(node, visit, depth, budget)
  if node == nil or depth > budget.maxDepth or budget.n <= 0 then return end
  for _, method in ipairs({ "IterateDynamicComponents", "IterateStaticComponents" }) do
    pcall(function()
      node[method](node, function(child, visible)
        if budget.n <= 0 then return true end
        local key = keyOf(child)
        if budget.seen[key] then
          -- A static-id sweep visits parentless; re-visit once now that the real parent is known.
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
    end)
  end
end

function IFaceWalk.walk(ifaceId, visit, opts)
  opts = opts or {}
  local cacheKey = table.concat({ ifaceId, opts.maxComps or 1200, opts.maxDepth or 10, opts.maxStatic or 400 }, ":")
  local cached = snapshots and snapshots[cacheKey]
  if cached then
    counters.cacheHits = counters.cacheHits + 1
    for _, entry in ipairs(cached.nodes) do
      visit(table.unpack(entry, 1, 4))
    end
    return cached.loaded
  end
  local iface = safe(function() return ui.Interfaces:GetInterface(ifaceId) end)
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
  local budget = { n = opts.maxComps or 1200, maxDepth = opts.maxDepth or 10, seen = {} }
  local maxStatic = opts.maxStatic or 400
  for sid = 0, maxStatic do
    if budget.n <= 0 then break end
    counters.lookups = counters.lookups + 1
    local comp = safe(function() return iface:GetComponent(sid) end)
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
