local core = require("tests/fake/game/core")
local types = require("tests/fake/game/types")
local vocab = require("tests/fake/vocab")

local OPTIONAL = { varBitMask = true, baseVar = true }

local M = {}

local function newVar(fields) return core.object("var", fields, OPTIONAL) end

function M.plainVar(id, configName)
  return newVar({ id = id, configName = configName, value = 0, isVarBit = false, valueType = types.VALUE_TYPES.INTEGER })
end

local function valueTypeOf(row)
  local valueType = types.VALUE_TYPES[row.cols[3] or ""]
  if not valueType then error(("var %s has type %q in the vocab, which is not a ValueType"):format(row.name, tostring(row.cols[3])), 0) end
  return valueType
end

---var.<name>.<VAR>, from vocab/<name>.csv. A varbit row is "id,NAME,TYPE,BASEVAR_ID,MASK".
local function varDomain(name)
  local v = vocab(name)
  local domain

  local function baseVar(baseId)
    local row = v and v.byId[baseId]
    if row and not row.cols[5] then return domain[row.name] end
    return M.plainVar(baseId, tostring(baseId))
  end

  local function newFromRow(row)
    local fields = { id = row.id, configName = row.name, value = 0, isVarBit = false, valueType = valueTypeOf(row) }
    local baseId, mask = math.tointeger(tonumber(row.cols[4] or "")), math.tointeger(tonumber(row.cols[5] or ""))
    if baseId and mask then
      fields.isVarBit, fields.varBitMask, fields.baseVar = true, mask, baseVar(baseId)
    end
    return newVar(fields)
  end

  domain = core.strict("var." .. name, function(varName)
    local row = v and v.byName[varName]
    return row and newFromRow(row)
  end)
  return domain
end

function M.install(game)
  game.expose("var", core.object("var table", { VarPlayer = varDomain("VarPlayer"), VarClient = varDomain("VarClient") }))

  function game.setVar(name, value)
    local v = game.var.VarPlayer[name]
    local old = v.value
    v.value = value
    game.fire("VarTransmit", { var = v, oldValue = old, newValue = value })
  end
end

return M
