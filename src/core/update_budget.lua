---A small class to prevent updating interfaces every single tick, improving performance
---@class Budget
---@field jobs table<string, { tick: integer, identity: any }>
local Budget = {}
Budget.__index = Budget
Budget.INTERFACE_TICKS = 5

---@return Budget
function Budget.new() return setmetatable({ jobs = {} }, Budget) end

---@param key string
---@param tick integer
---@param interval integer
---@param identity any
---@return boolean
function Budget:due(key, tick, interval, identity)
  local job = self.jobs[key]
  if job and job.identity == identity and tick >= job.tick and tick - job.tick < interval then return false end
  self.jobs[key] = { tick = tick, identity = identity }
  return true
end

---@return nil
function Budget:reset() self.jobs = {} end

return Budget
