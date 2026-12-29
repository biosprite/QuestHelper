local core = require("tests/fake/game/core")
local types = require("tests/fake/game/types")
local vars = require("tests/fake/game/vars")
local vocab = require("tests/fake/vocab")

local function questConfig(row)
  local progress = core.object("master quest var", { varPlayer = vars.plainVar(-1, row.name .. ":progress"), endState = math.maxinteger })
  return core.object("quest config", {
    id = row.id,
    name = row.name,
    sortName = row.name,
    configName = row.name,
    hasStartedQuest = false,
    hasFinishedQuest = false,
    canStartQuest = true,
    isMembers = false,
    preReqQuests = {},
    masterQuestVars = { progress },
    GetParamValue = function(_, param) return param.defaultValue end,
  })
end

local function invType(row) return core.object("InvType", { id = row.id, configName = row.name }) end

local OBJ_PARAMS = "tests/fake/data/obj-params.csv"

local VALUE_NAMES = {}
for name, n in pairs(types.VALUE_TYPES) do
  VALUE_NAMES[n] = name
end

-- config lookups of the game installed last
local configs = {}
-- what an unset item param reads as
local unknownObj

---Turns a raw cache value into a game value.
local function paramValue(valueType, raw)
  local kind = VALUE_NAMES[valueType]
  if kind == "STRING" then return raw end
  local n = math.tointeger(tonumber(raw))
  if kind == "INTEGER" then return n end
  if not configs[kind] then error(("the fake does not turn %s params into values yet"):format(tostring(kind)), 3) end
  if n == -1 then return kind == "OBJ" and unknownObj or nil end
  return configs[kind](n)
end

local function paramType(row)
  local valueType = math.tointeger(tonumber(row.cols[3]))
  local default = row.line:match("^[^,]*,[^,]*,[^,]*,(.*)$")
  return core.object(
    "ParamType",
    { id = row.id, configName = row.name, typeName = "Param", valueType = valueType, defaultValue = paramValue(valueType, default) },
    { defaultValue = true }
  )
end

-- item param values, read on first use
local objParams
local function loadObjParams()
  local loaded = { covered = {}, values = {} }
  local file = assert(io.open(OBJ_PARAMS, "r"))
  for line in file:lines() do
    for name in (line:match("^# covers (.*)") or ""):gmatch("%S+") do
      loaded.covered[name] = true
    end
    local id, name, value = line:match("^(%d+),([%w_]+),(.*)$")
    if id then
      local key = math.tointeger(tonumber(id)) --[[@as integer]]
      loaded.values[key] = loaded.values[key] or {}
      loaded.values[key][name] = value
    end
  end
  file:close()
  objParams = loaded
end

local function objParam(obj, param)
  if not objParams then loadObjParams() end
  if not objParams.covered[param.configName] then
    error(("the fake has no item values for param %s; add them to %s"):format(param.configName, OBJ_PARAMS), 3)
  end
  local values = objParams.values[obj.id]
  return values and values[param.configName]
end

-- no categories or stacking in the vocab
local function objType(row)
  return core.object("ObjType", {
    id = row.id,
    configName = row.name,
    name = row.name,
    category = -1,
    stackType = types.OBJ_STACK_TYPE.NEVER,
    HasParam = function(self, param) return objParam(self, param) ~= nil end,
    GetParamValue = function(self, param)
      local raw = objParam(self, param)
      if raw == nil then return param.defaultValue end
      return paramValue(param.valueType, raw)
    end,
  })
end

unknownObj = objType({ id = -1, name = "UNKNOWN" })

local function npcType(row) return core.object("NPCType", { id = row.id, configName = row.name, typeName = "NPC", name = row.name }) end

---Config entries for the rows of a vocab list, by name or by id; nil for anything else, as in the game.
local function configTable(vocabName, build)
  local v = vocab(vocabName)
  local built = {}
  return core.cached(function(key)
    local row = v and (v.byName[key] or v.byId[key])
    if not row then return nil end
    built[row.name] = built[row.name] or build(row)
    return built[row.name]
  end)
end

local function enums(quests)
  local _, known = core.enumNames()
  local questList = vocab("Quest")
  if not questList then error("config: no questList found") end
  local values = {}
  for _, name in ipairs(questList and questList.sorted or {}) do
    values[#values + 1] = { questList.byName[name].id, quests[name] }
  end
  local filled = { QL4_QUESTS = core.object("enum", { values = values }) }

  return core.cached(function(name)
    if filled[name] then return filled[name] end
    if known and not known[name] then error(("config.Enum.%s does not exist"):format(tostring(name)), 3) end
    return core.lenient()
  end)
end

return {
  install = function(game)
    local quests = configTable("Quest", questConfig)
    local objs = configTable("Obj", objType)
    rawset(objs, "FromID", function(objectID) return objs[objectID] end)
    local npcs = configTable("NPC", npcType)
    rawset(npcs, "FromID", function(npcID) return npcs[npcID] end)
    configs = {
      OBJ = function(n) return objs[n] end,
      NPC = function(n) return npcs[n] end,
      STRUCT = function(n) return core.object("StructType", { id = n }) end,
    }
    game.expose(
      "config",
      core.object("config", {
        Quest = quests,
        Inv = configTable("Inv", invType),
        Obj = objs,
        NPC = npcs,
        Param = configTable("Param", paramType),
        Enum = enums(quests),
      })
    )
  end,
}
