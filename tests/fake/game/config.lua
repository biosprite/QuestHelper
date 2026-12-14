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
  })
end

local function invType(row) return core.object("InvType", { id = row.id, configName = row.name }) end

-- no categories or stacking in the vocab
local function objType(row)
  return core.object(
    "ObjType",
    { id = row.id, configName = row.name, name = row.name, category = -1, stackType = types.OBJ_STACK_TYPE.NEVER }
  )
end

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
    game.expose("config", core.object("config", { Quest = quests, Inv = configTable("Inv", invType), Obj = objs, Enum = enums(quests) }))
  end,
}
