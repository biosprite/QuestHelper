-- Runs the plugin's code against a fresh fake game. A global that neither Lua nor the
-- fake provides is an error, so typos and missing fakes show up instead of reading as nil.

local fake = require("tests/fake/game")

local M = {}

M.SECONDS = tonumber(os.getenv("QUEST_TEST_SECONDS") or "") or 2
M.profile = os.getenv("PROFILE") and {} or nil

local LUA_GLOBALS = {
  "assert",
  "error",
  "ipairs",
  "pairs",
  "next",
  "pcall",
  "xpcall",
  "print",
  "select",
  "type",
  "tonumber",
  "tostring",
  "rawequal",
  "rawget",
  "rawset",
  "rawlen",
  "setmetatable",
  "getmetatable",
  "string",
  "table",
  "math",
  "utf8",
  "coroutine",
  "os",
  "io",
  "debug",
}

local function isPluginCode(at) return at.what ~= "C" and not at.short_src:find("tests/", 1, true) end

local function where(at) return at.short_src .. ":" .. (at.currentline or 0) end

---The first plugin line on the stack from level up, so time spent in the fake counts against its caller.
local function pluginLine(level)
  for l = level, level + 30 do
    local at = debug.getinfo(l, "Sl")
    if not at then return nil end
    if isPluginCode(at) then return where(at) end
  end
end

---Every plugin line on the stack from level up, each once.
local function pluginLines(level)
  local out, seen = {}, {}
  for l = level, level + 50 do
    local at = debug.getinfo(l, "Sl")
    if not at or #out == 8 then break end
    if isPluginCode(at) and not seen[where(at)] then
      seen[where(at)] = true
      out[#out + 1] = where(at)
    end
  end
  return out
end

local function sample(profile)
  local line = pluginLine(3)
  if line then profile[line] = (profile[line] or 0) + 1 end
end

---Runs f under the time limit; an error comes back with the plugin lines that led to it.
function M.run(f, ...)
  local deadline = os.clock() + M.SECONDS
  local profile = M.profile
  debug.sethook(function()
    if profile then sample(profile) end
    if os.clock() > deadline then error(("still running after %ss, likely an endless loop"):format(M.SECONDS), 2) end
  end, "", profile and 1000 or 10000)

  local trace = {}
  local result = table.pack(xpcall(f, function(e)
    trace = pluginLines(3)
    return e
  end, ...))
  debug.sethook()

  if result[1] then return table.unpack(result, 2, result.n) end
  local message = tostring(result[2])
  if #trace > 0 then message = message .. "\n    at " .. table.concat(trace, "\n    at ") end
  error(message, 0)
end

---require for the plugin's tree: "src/x" and "src.x" are the same module, and a cycle is an error.
local function makeRequire(env)
  local loaded, loading = {}, {}

  local function find(base) return loadfile(base .. ".lua", "t", env) or loadfile(base .. "/init.lua", "t", env) end

  local function checkCycle(base)
    for i, m in ipairs(loading) do
      if m == base then error("circular require: " .. table.concat(loading, " -> ", i) .. " -> " .. base, 3) end
    end
  end

  return function(mod)
    local base = mod:find("/", 1, true) and mod or mod:gsub("%.", "/")
    if loaded[base] ~= nil then return loaded[base] end
    checkCycle(base)
    local chunk = find(base)
    if not chunk then error(("require(%q): no %s.lua in the tree"):format(mod, base), 2) end

    loading[#loading + 1] = base
    local result = chunk(mod)
    table.remove(loading)
    loaded[base] = result == nil and true or result
    return loaded[base]
  end
end

---A fresh environment over a fresh fake game.
---@return table env, FakeGame game
function M.new()
  local game = fake.new()
  local env = setmetatable({}, {
    __index = function(_, k) error(("unknown global %q: not in Lua, the tree, or the fake game (tests/fake/game/)"):format(tostring(k)), 2) end,
  })

  for _, name in ipairs(LUA_GLOBALS) do
    rawset(env, name, _G[name])
  end
  for _, name in ipairs(game.GLOBALS) do
    rawset(env, name, game[name])
  end
  rawset(env, "_G", env)
  rawset(env, "require", makeRequire(env))
  rawset(env, "loadfile", function(path, mode, e) return loadfile(path, mode, e or env) end)
  rawset(env, "load", function(chunk, name, mode, e) return load(chunk, name, mode, e or env) end)
  rawset(env, "dofile", function(path) return assert(loadfile(path, "t", env))() end)

  return env, game
end

return M
