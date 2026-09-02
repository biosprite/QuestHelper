local Req = require("src/requirements/requirement")

---@class DWSLoreRequirement: Requirement
---@field count integer
---@field vars VarPlayer[]
local DWSLoreRequirement = setmetatable({}, Req)
DWSLoreRequirement.__index = DWSLoreRequirement

function DWSLoreRequirement:new()
  local r = Req.new(self, "Scabarite lore requirement")
  r.count = 0
  r.vars = {}

  for i = 1, 19 do
    r.vars[#r.vars + 1] = var.VarPlayer["SCAB_LORE_" .. tostring(i)]
  end

  r:register()
  r:_count()
  return r
end

function DWSLoreRequirement:_count()
  self.count = 0
  for _, v in ipairs(self.vars) do
    local val = v and v.value or 0

    if val == 1 then self.count = self.count + 1 end
  end

  if self.count >= 4 then self:unregister() end
end

function DWSLoreRequirement:register()
  Event.VarTransmit.Subscribe("dws-scabarite-lore", function(e)
    if e.var.configName == "SCAB_2" then self:_count() end
  end)
end

function DWSLoreRequirement:unregister() Event.VarTransmit.Unsubscribe("dws-scabarite-lore") end

function DWSLoreRequirement:check() return self.count >= 4 end

return DWSLoreRequirement
