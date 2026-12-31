local IronmanRequirement = require("src/requirements/ironman")
local ItemRequirement = require("src/requirements/item")
local Preferred = require("src/requirements/preferred")
local Requirements = {}

---@param req table
---@param holdings table
---@return number
---@return number
---@return boolean
---@return boolean
local function carried(req, holdings)
  if req.logic == "OR" then
    local best, needed, known, toolbelt = 0, 1, false, false
    for _, part in ipairs(req.parts or {}) do
      if part.considerForFilter ~= false and (not part.shouldDisplay or part:shouldDisplay()) then
        local count, quantity, trackable, onBelt = carried(part, holdings)
        if onBelt and quantity <= 1 then return count, quantity, trackable, true end
        if not known or count / math.max(1, quantity) > best / math.max(1, needed) then
          best, needed, known = count, quantity, trackable
          toolbelt = onBelt
        end
      end
    end
    return best, needed, known, toolbelt
  end
  local cached = holdings.carried[req]
  if not cached then
    local count, toolbelt = (req.totalCount or ItemRequirement.totalCount)(req, nil, holdings.sources)
    cached = { count = count or 0, trackable = count ~= nil, toolbelt = toolbelt == true }
    holdings.carried[req] = cached
  end
  return cached.count, req.qty or 1, cached.trackable, cached.toolbelt
end

---@param slots table[]?
---@return table
local function provider(slots)
  local ids, categories = {}, {}
  for _, slot in ipairs(slots or {}) do
    if slot.obj and slot.obj.id >= 0 then
      ids[slot.obj.id] = (ids[slot.obj.id] or 0) + (slot.count or 0)
      if slot.obj.category then categories[slot.obj.category] = (categories[slot.obj.category] or 0) + (slot.count or 0) end
    end
  end
  return {
    byId = function(objectID) return objectID >= 0 and (ids[objectID] or 0) or nil end,
    byCategory = function(categoryID) return categories[categoryID] or 0 end,
  }
end

---@param req table
---@param bankByCategory table<integer, table<integer, boolean>>?
---@param wanted table<integer, boolean>
---@return nil
local function collect(req, bankByCategory, wanted)
  if req.considerForFilter == false or (req.shouldDisplay and not req:shouldDisplay()) then return end
  if req.logic and req.logic ~= "AND" and req.logic ~= "OR" then return end
  for _, objectID in ipairs(req.ids or {}) do
    if type(objectID) == "number" and objectID >= 0 then wanted[objectID] = true end
  end
  if req.categoryId and bankByCategory then
    local matching = bankByCategory[req.categoryId]
    if matching then
      for objectID in pairs(matching) do
        wanted[objectID] = true
      end
    end
  end
  if req.logic == "AND" or req.logic == "OR" then
    for _, part in ipairs(req.parts or {}) do
      collect(part, bankByCategory, wanted)
    end
  end
end

---@param req table
---@param holdings table
---@param precomputedWanted table<integer, boolean>?
---@return boolean
local function available(req, holdings, precomputedWanted)
  if req.considerForFilter == false or (req.shouldDisplay and not req:shouldDisplay()) then return false end
  if req.logic == "OR" then
    for _, part in ipairs(req.parts or {}) do
      if available(part, holdings) then return true end
    end
    return false
  end
  local count, quantity, trackable = carried(req, holdings)
  local wanted = precomputedWanted
  if not wanted then
    wanted = {}
    collect(req, holdings.bankByCategory, wanted)
  end
  for objectID in pairs(wanted) do
    count = count + (holdings.bankCounts[objectID] or 0)
  end
  return trackable and count >= math.max(1, quantity)
end

---@param req table
---@return integer?
local function displayID(req)
  if type(req.displayItemId) == "number" and req.displayItemId >= 0 then return req.displayItemId end
  for _, objectID in ipairs(req.ids or {}) do
    if type(objectID) == "number" and objectID >= 0 then return objectID end
  end
  if req.logic == "OR" then
    for _, part in ipairs(req.parts or {}) do
      if part.considerForFilter ~= false and (not part.shouldDisplay or part:shouldDisplay()) then
        local objectID = displayID(part)
        if objectID then return objectID end
      end
    end
  end
end

---@param req table
---@param recommended boolean
---@param result table[]
---@param holdings table
---@return nil
local function items(req, recommended, result, holdings)
  if req.considerForFilter == false or (req.shouldDisplay and not req:shouldDisplay()) then return end
  if req.logic == "AND" then
    for _, part in ipairs(req.parts or {}) do
      items(part, recommended, result, holdings)
    end
    return
  end
  if req.logic and req.logic ~= "OR" then return end
  local count, quantity, trackable, toolbelt = carried(req, holdings)
  if toolbelt and quantity <= 1 then return end
  local wanted, declared, ids = {}, {}, {}
  collect(req, holdings.bankByCategory, wanted)
  collect(req, nil, declared)
  for objectID in pairs(declared) do
    ids[#ids + 1] = objectID
  end
  table.sort(ids)
  local objectID = displayID(req) or ids[1]
  if not objectID then return end
  local name = req.getDisplayText and req:getDisplayText() or req.text or "Quest item"
  local met = trackable and count >= math.max(1, quantity)
  result[#result + 1] = {
    key = table.concat(ids, ",")
      .. ":"
      .. tostring(req.categoryId or "")
      .. ":"
      .. tostring(objectID)
      .. (#ids == 0 and not req.categoryId and (":" .. name) or "")
      .. ":"
      .. tostring(req.equippedOnly == true),
    objectID = objectID,
    wanted = wanted,
    quantity = quantity,
    recommended = recommended,
    name = name,
    carried = count,
    trackable = trackable,
    equippedOnly = req.equippedOnly == true,
    detail = req.tooltip or req.note,
    met = met,
    toolbelt = toolbelt,
    bankReady = not met and available(req, holdings, req.logic ~= "OR" and wanted or nil),
  }
end

---@param title string
---@param required table[]
---@param recommended table[]
---@param holdings table
---@return table
local function group(title, required, recommended, holdings)
  local result = { title = title, wanted = {}, items = {}, rows = {} }
  for index, list in ipairs({ required or {}, recommended or {} }) do
    local preferredRows = {}
    local ordinary = { title = index == 2 and "Recommended" or nil, items = {} }
    ---@param req table
    ---@return nil
    local function append(req)
      if req.considerForFilter ~= false and (not req.shouldDisplay or req:shouldDisplay()) then
        if req.logic == "AND" then
          for _, part in ipairs(req.parts or {}) do
            append(part)
          end
          return
        end
        local preferred = Preferred.bankGroups(req)
        if preferred then
          for _, descriptor in ipairs(preferred) do
            local row = {
              key = descriptor.key,
              title = (index == 2 and "Recommended " or "")
                .. (index == 2 and descriptor.title:gsub("^%u", string.lower) or descriptor.title),
              edit = { kind = descriptor.kind, style = descriptor.style, title = descriptor.title },
              items = {},
            }
            for _, part in ipairs(descriptor.items) do
              items(part, index == 2, row.items, holdings)
            end
            if #row.items == 0 and descriptor.icon then
              row.items[1] = {
                key = descriptor.key .. ":setup",
                objectID = descriptor.icon,
                wanted = {},
                name = descriptor.title,
                quantity = 1,
                carried = 0,
                trackable = false,
                recommended = index == 2,
                met = false,
                edit = row.edit,
              }
            end
            preferredRows[#preferredRows + 1] = row
          end
        else
          items(req, index == 2, ordinary.items, holdings)
        end
      end
    end
    for _, req in ipairs(list) do
      append(req)
    end
    if #ordinary.items > 0 then result.rows[#result.rows + 1] = ordinary end
    for _, row in ipairs(preferredRows) do
      result.rows[#result.rows + 1] = row
    end
  end
  for _, row in ipairs(result.rows) do
    for _, item in ipairs(row.items) do
      result.items[#result.items + 1] = item
    end
  end
  for _, item in ipairs(result.items) do
    for objectID in pairs(item.wanted) do
      result.wanted[objectID] = true
    end
  end
  return result
end

---@param helper Helper?
---@param bankSlots table[]
---@param selected integer?
---@param holdings table?
---@return table
function Requirements.Build(helper, bankSlots, selected, holdings)
  holdings = holdings or {}
  -- Index bank counts and category memberships in one pass so category requirements do not rescan bankSlots.
  local bankCounts, bankByCategory = {}, {}
  for _, slot in ipairs(bankSlots) do
    local obj = slot.obj
    if obj then
      bankCounts[obj.id] = (bankCounts[obj.id] or 0) + (slot.count or 0)
      if obj.category then
        local byId = bankByCategory[obj.category]
        if not byId then
          byId = {}
          bankByCategory[obj.category] = byId
        end
        byId[obj.id] = true
      end
    end
  end
  holdings = {
    sources = { inventory = provider(holdings.inventory), worn = provider(holdings.equipment), bank = false, ground = false },
    bankCounts = bankCounts,
    bankByCategory = bankByCategory,
    carried = {},
  }
  local model = { title = helper and ("Quest Helper - " .. helper.name) or "Quest Helper", groups = {}, wanted = {}, choices = {} }
  if not helper then return model end
  local sections, uses, itemUses, rowUses = {}, {}, {}, {}
  for _, section in ipairs(helper:getSections()) do
    local entry = group(section.header, section.requirements, section.recommended, holdings)
    sections[#sections + 1] = entry
    for objectID in pairs(entry.wanted) do
      uses[objectID] = true
    end
    for _, item in ipairs(entry.items) do
      itemUses[item.key] = true
    end
    for _, row in ipairs(entry.rows) do
      if row.key then rowUses[row.key] = true end
    end
  end
  model.choices[1] = { id = 1, label = "All quest sections" }
  for index, section in ipairs(sections) do
    model.choices[#model.choices + 1] = { id = index + 1, label = index .. ". " .. section.title }
  end
  if selected and selected > 0 and sections[selected] then
    model.groups = { sections[selected] }
  else
    for _, section in ipairs(sections) do
      model.groups[#model.groups + 1] = section
    end
    local required = helper.getItemRequirements and helper:getItemRequirements() or helper:getRequiredItems()
    local recommended = helper.getItemRecommended and helper:getItemRecommended() or helper:getRecommendedItems()
    local forAccount = IronmanRequirement.forAccount
    local general = group("Other quest supplies", forAccount(required), forAccount(recommended), holdings)
    local remaining, rows = {}, {}
    general.wanted = {}
    for _, row in ipairs(general.rows) do
      local retained = {}
      for _, item in ipairs(row.items) do
        local covered = next(item.wanted) ~= nil
        for objectID in pairs(item.wanted) do
          if not uses[objectID] then covered = false end
        end
        if (row.key and not rowUses[row.key]) or (not row.key and not itemUses[item.key] and not covered) then
          retained[#retained + 1] = item
          remaining[#remaining + 1] = item
          for objectID in pairs(item.wanted) do
            general.wanted[objectID] = true
          end
        end
      end
      row.items = retained
      if #retained > 0 or (row.edit and not rowUses[row.key]) then rows[#rows + 1] = row end
    end
    general.items, general.rows = remaining, rows
    if #general.rows > 0 or #sections == 0 then model.groups[#model.groups + 1] = general end
  end
  local signature = { model.title, tostring(selected or 0) }
  for _, entry in ipairs(model.groups) do
    signature[#signature + 1] = entry.title
    for _, row in ipairs(entry.rows) do
      signature[#signature + 1] = (row.key or "") .. ":" .. (row.title or "")
    end
    for _, item in ipairs(entry.items) do
      signature[#signature + 1] = item.key
        .. ":"
        .. item.name
        .. ":"
        .. item.quantity
        .. ":"
        .. tostring(item.recommended)
        .. ":"
        .. item.carried
        .. ":"
        .. tostring(item.met)
        .. ":"
        .. tostring(item.bankReady)
        .. ":"
        .. tostring(item.toolbelt)
        .. ":"
        .. (item.detail or "")
    end
    local ids = {}
    for objectID in pairs(entry.wanted) do
      model.wanted[objectID] = true
      ids[#ids + 1] = objectID
    end
    table.sort(ids)
    signature[#signature + 1] = table.concat(ids, ",")
  end
  model.signature = table.concat(signature, "\n")
  return model
end

return Requirements
