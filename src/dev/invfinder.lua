-- Dev tool: find the player's container interfaces (backpack, and report the
local Containers = require("src/game/containers")
local IfaceWalk = require("src/render/ifacewalk")

local InvFinder = {}
InvFinder.__index = InvFinder

local function safe(fn)
  local ok, v = pcall(fn)
  if ok then return v end
end

function InvFinder.new(opts)
  opts = opts or {}
  return setmetatable({
    minId = opts.minId or 0,
    maxId = opts.maxId or 3000,
    slice = opts.slice or 1200,
    cursor = opts.minId or 0,
    threshold = opts.threshold or 6,
    backpackMax = opts.backpackMax or 60,
    autowire = opts.autowire ~= false,
    done = false,
    pass = 0,
    bestId = nil,
    cands = {},
  }, InvFinder)
end

function InvFinder:tick()
  if self.done then return end
  local hi = math.min(self.cursor + self.slice - 1, self.maxId)
  for ifid = self.cursor, hi do
    local n, sample = 0, {}
    IfaceWalk.walk(ifid, function(comp)
      local oid = safe(function() return comp.associatedObjectID end)
      if type(oid) == "number" and oid >= 0 then
        n = n + 1
        if #sample < 6 then sample[#sample + 1] = oid end
      end
    end, { maxComps = 400 })
    if n >= self.threshold then
      if log then
        log(
          string.format(
            "[invfind] interface=%d items=%d sample={%s}",
            ifid,
            n,
            table.concat(sample, ",")
          )
        )
      end
      self.cands[ifid] = { n = n, sample = sample }
    end
  end
  self.cursor = hi + 1
  if self.cursor <= self.maxId then return end

  self.pass = self.pass + 1
  local best, bestN, small, smallN = nil, 0, nil, 0
  local lines = {}
  for ifid, c in pairs(self.cands) do
    local n = c.n
    lines[#lines + 1] = string.format("%d:%d:%s", ifid, n, table.concat(c.sample, ","))
    if n > bestN then
      best, bestN = ifid, n
    end
    if n <= self.backpackMax and n > smallN then
      small, smallN = ifid, n
    end
  end
  local pick = small or best
  if pick ~= nil then
    self.done = true
    self.bestId = pick
    table.sort(lines)
    pcall(function() PersistentDB:SetString("invcandidates", table.concat(lines, "\n")) end)
    if self.autowire then
      Containers.backpack:setInterfaceId(pick)
      Containers.backpack:save()
    end
    if log then
      log(
        string.format(
          "[invfind] done: backpack=%d (%d items); %d candidate(s)"
            .. " -> PersistentDB 'invcandidates'%s",
          pick,
          smallN > 0 and smallN or bestN,
          #lines,
          self.autowire and " (backpack wired+saved)" or ""
        )
      )
    end
  else
    if log and (self.pass == 1 or self.pass % 5 == 0) then
      log(
        string.format(
          "[invfind] pass %d: no container-like interface yet "
            .. "(open your backpack and keep it open)",
          self.pass
        )
      )
    end
    self.cursor = self.minId
    self.cands = {}
  end
end

return InvFinder
