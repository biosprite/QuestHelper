-- Make a RECOVERED requirement class tolerate the fluent BUILDER chains its stubbed
local M = {}

local function isBuilder(k)
  return type(k) == "string"
    and (
      k:match("^set")
      or k:match("^add")
      or k:match("^with")
      or k:match("^is%u")
      or k:match("^has")
      or k:match("^hide")
      or k:match("^show")
      or k:match("^append")
      or k == "named"
      or k == "quantity"
      or k == "equipped"
      or k == "alsoCheckBank"
      or k == "doNotAggregate"
      or k == "copy"
      or k == "isNotConsumed"
    )
end

local function noop(self) return self end

function M.apply(cls, base)
  setmetatable(cls, {
    __index = function(_, k)
      local v = base[k]
      if v ~= nil then return v end
      if isBuilder(k) then return noop end
      return nil
    end,
  })
  return cls
end

return M
