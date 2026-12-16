-- What a stage's steps make with makes(), and what made items have used up.
local Crafting = {}

-- bank and ground items are not carried
local CARRIED = { bank = false, ground = false }

---@param item ItemRequirement
---@return integer held
---@return boolean toolbelt
function Crafting.carried(item)
  local held, toolbelt = item:totalCount(true, CARRIED)
  return held or 0, toolbelt
end

---Nearest step under top that makes each id.
---@param top Step
---@return table<integer, Step>
function Crafting.makersUnder(top)
  local makers, queue, queued = {}, { top }, { [top] = true }
  local i = 1
  while queue[i] do
    local step = queue[i]
    for oid in pairs(step.products or {}) do
      makers[oid] = makers[oid] or step
    end
    for _, child in ipairs(step:getChildSteps()) do
      if not queued[child] then
        queue[#queue + 1], queued[child] = child, true
      end
    end
    i = i + 1
  end
  return makers
end

---Step making every id of an item.
---@param item ItemRequirement
---@param makers table<integer, Step>
---@return Step?
function Crafting.makerOf(item, makers)
  local maker = nil
  for _, oid in ipairs(item.ids) do
    if not makers[oid] then return nil end
    maker = maker or makers[oid]
  end
  return maker
end

---Shown item requirements, items checked first.
---@param reqs Requirement[]
---@return ItemRequirement[]
function Crafting.itemsOf(reqs)
  local out = {}
  for _, r in ipairs(reqs) do
    local item = r:asItem()
    if item and item:shouldDisplay() then out[#out + 1] = item end
  end
  return out
end

---Materials used up by products already made.
---@param items ItemRequirement[]
---@param makers table<integer, Step>
---@param carried (fun(item: ItemRequirement): integer, boolean)? counts, Crafting.carried by default
---@return table<ItemRequirement, number>
function Crafting.usedUp(items, makers, carried)
  carried = carried or Crafting.carried
  local credit, done = {}, {}
  ---@param item ItemRequirement
  local function visit(item)
    local maker = Crafting.makerOf(item, makers)
    if not maker or done[item] then return end
    done[item] = true
    local whole = math.max(item.qty, 1)
    local made = math.min(carried(item) + (credit[item] or 0), whole) / whole
    for _, input in ipairs(Crafting.itemsOf(maker.requirements)) do
      credit[input] = (credit[input] or 0) + input.qty * made
      visit(input)
    end
  end
  for _, item in ipairs(items) do
    visit(item)
  end
  return credit
end

---Quantity still to gather per requirement.
---@param items ItemRequirement[]
---@param makers table<integer, Step>
---@param carried fun(item: ItemRequirement): integer, boolean
---@return table<ItemRequirement, integer> demand
---@return ItemRequirement[] order
local function demands(items, makers, carried)
  local credit = Crafting.usedUp(items, makers, carried)
  local listed, forCrafts, order, expanding = {}, {}, {}, {}
  ---@param item ItemRequirement
  ---@param qty integer
  ---@param direct boolean
  local function add(item, qty, direct)
    if qty <= 0 then return end
    if not (listed[item] or forCrafts[item]) then order[#order + 1] = item end
    if direct then
      listed[item] = math.max(listed[item] or 0, qty)
    elseif item.notConsumed then
      forCrafts[item] = math.max(forCrafts[item] or 0, qty)
    else
      forCrafts[item] = (forCrafts[item] or 0) + qty
    end
  end
  ---@param item ItemRequirement
  ---@param qty integer
  ---@param direct boolean listed on the path, so materials made into products count as had
  local function need(item, qty, direct)
    local used = direct and math.floor(credit[item] or 0) or 0
    local maker = Crafting.makerOf(item, makers)
    if not maker then return add(item, qty - used, direct) end
    local missing = qty - carried(item) - used
    if missing <= 0 then return end
    local inputs = Crafting.itemsOf(maker.requirements)
    if #inputs == 0 or expanding[item] then return add(item, missing, direct) end
    expanding[item] = true
    for _, input in ipairs(inputs) do
      need(input, math.ceil(input.qty * missing / math.max(item.qty, 1)), false)
    end
    expanding[item] = nil
  end
  for _, item in ipairs(items) do
    need(item, item.qty, true)
  end
  local demand = {}
  for _, item in ipairs(order) do
    demand[item] = math.max(listed[item] or 0, forCrafts[item] or 0)
  end
  return demand, order
end

---@param item ItemRequirement
---@return string
local function keyOf(item)
  if item.categoryId then return "category " .. item.categoryId end
  local ids = table.move(item.ids, 1, #item.ids, 1, {})
  table.sort(ids)
  return table.concat(ids, ",")
end

---@class StillNeeded
---@field items ItemRequirement[] every requirement asking for it
---@field needed integer
---@field held integer carried, the bank and ground left out
---@field belt boolean on the tool belt

---Each item still needed, summed.
---@param items ItemRequirement[]
---@param makers table<integer, Step>
---@return StillNeeded[]
function Crafting.stillNeeded(items, makers)
  -- each item counted once a pass
  local counts = {}
  ---@param item ItemRequirement
  ---@return integer, boolean
  local function carried(item)
    local hit = counts[item]
    if not hit then
      hit = { Crafting.carried(item) }
      counts[item] = hit
    end
    return hit[1], hit[2]
  end

  local demand, order = demands(items, makers, carried)
  local byKey, out = {}, {}
  for _, item in ipairs(order) do
    local key = keyOf(item)
    local entry = byKey[key]
    if not entry then
      entry = { items = {}, needed = 0, held = 0, belt = false }
      byKey[key], out[#out + 1] = entry, entry
    end
    entry.items[#entry.items + 1] = item
    entry.needed = entry.needed + demand[item]
    local held, onBelt = carried(item)
    entry.held, entry.belt = math.max(entry.held, held), entry.belt or onBelt
  end
  return out
end

---Still needed, helper or list.
---@param source Helper | Requirement[] a helper gives its active path, counted once a tick
---@return StillNeeded[]
function Crafting.neededFor(source)
  if source.getStillNeeded then
    ---@cast source Helper
    return source:getStillNeeded()
  end
  ---@cast source Requirement[]
  return Crafting.stillNeeded(Crafting.itemsOf(source), {})
end

return Crafting
