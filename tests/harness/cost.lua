-- What a step's client calls cost, in ms
local WHOLE_MAP, IN_RANGE = "a search of the whole map", "a search by distance"
local HINT = "Nearby (src/game/nearby.lua) finds things by id and shares the search"
local HINTS = { [WHOLE_MAP] = HINT, [IN_RANGE] = HINT, ["a loc search by id"] = HINT, ["an npc search"] = HINT, ["an item search"] = HINT }

-- measured in game
local PRICES = {
  [WHOLE_MAP] = 5,
  [IN_RANGE] = 1.2,
  ["a loc search by id"] = 0.17,
  ["an npc search"] = 0.1,
  ["an item search"] = 0.1, -- a guess, not measured
  ["a ground height"] = 0.02,
  ["a shape made"] = 0.36,
  ["a shape redrawn"] = 0.085,
}

---@param filter table
---@return string
local function filterKind(filter)
  if filter.range and filter.coordGrid then return IN_RANGE end
  if filter.func or not (filter.configID or filter.parentConfigID) then return WHOLE_MAP end
  return "a loc search by id"
end

---@class StepCost
---@field private _counts table<string, integer>
---@field private _lines table<string, integer>? calls by plugin line, only while tracing
local StepCost = {}
StepCost.__index = StepCost

---The quest's line, else the engine's
---@return string
local function caller()
  local first
  for level = 4, 40 do
    local at = debug.getinfo(level, "Sl")
    if not at then break end
    if at.what ~= "C" and not at.short_src:find("tests/", 1, true) then
      local line = at.short_src .. ":" .. at.currentline
      if line:find("quests/", 1, true) then return line end
      first = first or line
    end
  end
  return first or "?"
end

---@param kind string
function StepCost:_add(kind)
  self._counts[kind] = (self._counts[kind] or 0) + 1
  if self._lines then
    local key = kind .. "\t" .. caller()
    self._lines[key] = (self._lines[key] or 0) + 1
  end
end

---Starts counting a test's client calls
---@param t TestContext
---@return StepCost
function StepCost.watch(t)
  local cost = setmetatable({ _counts = {} }, StepCost)
  local env = t.env
  local function count(list, method, kind)
    local f = rawget(env[list], method)
    rawset(env[list], method, function(...)
      cost:_add(type(kind) == "function" and kind(...) or kind)
      return f(...)
    end)
  end

  count("LocList", "Filter", filterKind)
  for _, list in ipairs({ "LocList", "NPCList", "ObjStackList" }) do
    local byId = list == "LocList" and "a loc search by id" or list == "NPCList" and "an npc search" or "an item search"
    for _, by in ipairs({ "ByName", "ByConfig", "ByConfigID", "ByParentConfig", "ByParentConfigID" }) do
      if rawget(env[list], by) then count(list, by, byId) end
    end
    count(list, "ByDistance", list == "LocList" and IN_RANGE or byId)
    if list ~= "LocList" then count(list, "Filter", byId) end
  end
  count("World", "GetGroundHeight", "a ground height")
  for _, create in ipairs({ "CreateInstance", "CreateEntity" }) do
    local f = rawget(env.ShapeList, create)
    rawset(env.ShapeList, create, function(...)
      cost:_add("a shape made")
      local shape = f(...)
      if not shape then return nil end
      local set = shape.SetShapeData
      rawset(shape, "SetShapeData", function(...)
        cost:_add("a shape redrawn")
        return set(...)
      end)
      return shape
    end)
  end
  return cost
end

---What a frame costs over a run of them
---@param frames integer
---@param run fun()
---@return number ms
---@return number kb of garbage, the fake game's included
function StepCost:measure(frames, run)
  self._counts = {}
  collectgarbage("stop")
  local kb = collectgarbage("count")
  local ok, err = pcall(run)
  kb = collectgarbage("count") - kb
  collectgarbage("restart")
  if not ok then error(err, 0) end

  local ms = 0
  for kind, n in pairs(self._counts) do
    ms = ms + n * PRICES[kind]
  end
  return ms / frames, kb / frames
end

---The dearest lines of one more run
---@param frames integer
---@param run fun()
---@return string
function StepCost:explain(frames, run)
  self._lines = {}
  self:measure(frames, run)
  local rows = {}
  for key, n in pairs(self._lines) do
    local kind, line = key:match("^(.-)\t(.*)$")
    rows[#rows + 1] = { kind = kind, line = line, n = n / frames, ms = n / frames * PRICES[kind] }
  end
  self._lines = nil
  table.sort(rows, function(a, b) return a.ms > b.ms end)

  local out = {}
  for i = 1, math.min(3, #rows) do
    local r = rows[i]
    out[i] = ("%.1f ms: %s, %.1f times a frame, at %s"):format(r.ms, r.kind, r.n, r.line)
  end
  if rows[1] and HINTS[rows[1].kind] then out[#out + 1] = HINTS[rows[1].kind] end
  return table.concat(out, "\n")
end

return StepCost
