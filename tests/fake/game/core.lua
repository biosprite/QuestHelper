local vocab = require("tests/fake/vocab")

local M = {}

---What kind of fake a table is, so a constructor can tell a Vector3 argument from a CoordFine.
M.kinds = setmetatable({}, { __mode = "k" })

---A fake object: reading a field it does not have is an error, unless that field is optional.
function M.object(kind, fields, optional)
  M.kinds[fields] = kind
  return setmetatable(fields, {
    __index = function(_, k)
      if optional and optional[k] then return nil end
      error(("the fake %s has no field %q; add it in tests/fake/game/ if the game has it"):format(kind, tostring(k)), 2)
    end,
  })
end

function M.strict(name, lookup)
  return setmetatable({}, {
    __index = function(t, k)
      local v = lookup(k)
      if v == nil then error(("%s.%s does not exist"):format(name, tostring(k)), 2) end
      rawset(t, k, v)
      return v
    end,
  })
end

function M.cached(build)
  return setmetatable({}, {
    __index = function(t, k)
      local v = build(k)
      if v ~= nil then rawset(t, k, v) end
      return v
    end,
  })
end

-- Accepts anything, used for elements that we do not fake (yet) in the tests and assume to be proper.
local lenientMt = {}
local STAND_IN = setmetatable({}, lenientMt)
function M.lenient() return STAND_IN end
lenientMt.__index = function(_, k)
  if math.type(k) == "integer" then return nil end
  return STAND_IN
end
lenientMt.__newindex = function() end
lenientMt.__call = function() return STAND_IN end
lenientMt.__concat = function() return "" end
lenientMt.__len = function() return 0 end
lenientMt.__tostring = function() return "<lenient>" end
lenientMt.__lt = function() return false end
lenientMt.__le = function() return false end
for _, op in ipairs({ "__add", "__sub", "__mul", "__div", "__mod", "__pow", "__unm", "__idiv" }) do
  lenientMt[op] = function() return STAND_IN end
end

function M.enum(name, members)
  local values = {}
  for k, v in pairs(members) do
    if type(k) == "number" then
      values[v] = name .. "." .. v
    else
      values[k] = v
    end
  end
  return M.strict(name, function(k) return values[k] end)
end

function M.forbidden(game, name, reason)
  return function()
    local message = ("%s must not be called: %s"):format(name, reason)
    table.insert(game.forbidden, message)
    error(message, 2)
  end
end

---Enum.csv names: "Owner.MEMBER" ones are members of a type such as SkillType,
---plain ones are config.Enum tables such as QL4_QUESTS.
function M.enumNames()
  local owners, plain = {}, nil
  local v = vocab("Enum")
  for _, full in ipairs(v and v.sorted or {}) do
    local owner, member = full:match("^(.*)%.([^.]+)$")
    if owner then
      owners[owner] = owners[owner] or {}
      table.insert(owners[owner], member)
    else
      plain = plain or {}
      plain[full] = true
    end
  end
  return owners, plain
end

function M.copy(v)
  if type(v) ~= "table" then return v end
  local t = {}
  for k, x in pairs(v) do
    t[M.copy(k)] = M.copy(x)
  end
  return t
end

return M
