local Gear = require("src/core/gear_preferences")

---@class Catalogue
local Catalogue = {}
Catalogue.__index = Catalogue

local categories = {
  ARMOUR_HELMET = "head",
  ARMOUR_BODY = "body",
  ARMOUR_LEGS = "legs",
  ARMOUR_HANDS = "hands",
  ARMOUR_FEET = "feet",
  ARMOUR_BOOTS = "feet",
  ARMOUR_CAPE = "cape",
  ARMOUR_CLOAK = "cape",
  ARMOUR_SHIELD = "offhand",
  ARMOUR_CHARGESHIELD = "offhand",
  RING = "ring",
  WEAPON_MAGICBOOK = "offhand",
  WEAPON_LANTERN = "offhand",
  WEAPON_ARMGUARD = "mainhand",
}
local twoHanded = {
  WEAPON_BOW = true,
  WEAPON_CHARGEBOW = true,
  WEAPON_STAFF = true,
  WEAPON_2HSWORD = true,
  WEAPON_2H_SWORD = true,
  WEAPON_2HXBOW = true,
  WEAPON_MAUL = true,
  WEAPON_SPEAR = true,
  WEAPON_HALBERD = true,
  WEAPON_POLEARM = true,
  WEAPON_BLOWPIPE = true,
}
local combatSkills = { melee = "ATTACK", ranged = "RANGED", magic = "MAGIC", necromancy = "NECROMANCY" }
local strengthParams =
  { melee = "MELEE_STRENGTH", ranged = "RANGED_STRENGTH", magic = "MAGIC_STRENGTH", necromancy = "NECROMANCY_STRENGTH" }
local accuracyParams = { melee = "MELEEATTACK", ranged = "RANGEATTACK", magic = "MAGICATTACK", necromancy = "NECROMANCYATTACK" }
local slotWords = {
  HELM = "head",
  HELMET = "head",
  HAT = "head",
  HOOD = "head",
  COWL = "head",
  MASK = "head",
  GASMASK = "head",
  AMULET = "neck",
  NECKLACE = "neck",
  PENDANT = "neck",
  CAPE = "cape",
  CLOAK = "cape",
  RING = "ring",
  GLOVES = "hands",
  GAUNTLETS = "hands",
  BRACELET = "hands",
  BOOTS = "feet",
  PLATEBODY = "body",
  CHAINBODY = "body",
  PLATELEGS = "legs",
  PLATESKIRT = "legs",
}

---@param name string
---@return string?
---@return boolean ambiguous
local function slotFromName(name)
  local found
  for word in name:upper():gmatch("[A-Z]+") do
    local slot = slotWords[word]
    if slot then
      if found and found ~= slot then return nil, true end
      found = slot
    end
  end
  return found, false
end

---@param obj ObjType
---@return table
local function parameters(obj)
  local result = {}
  for _, param in pairs(obj.params) do
    result[param.configName] = obj:GetParamValue(param)
  end
  return result
end

---@param objectID integer?
---@return ObjType?
function Catalogue.object(objectID)
  if type(objectID) ~= "number" or objectID < 0 then return nil end
  local obj = config.Obj.FromID(objectID)
  return obj and obj.id == objectID and obj or nil
end

---@param params table
---@return string?
local function combatStyle(params)
  for _, style in ipairs(Gear.styles) do
    local prefix = "COMBATV2_" .. style[1]:upper()
    if (params[prefix .. "_WEAPON"] or 0) > 0 or (params[prefix .. "_ITEM"] or 0) > 0 then return style[1] end
  end
end

---@param obj ObjType
---@return table
local function describe(obj)
  local params, ops = parameters(obj), {}
  for _, op in pairs(obj.interfaceOpNames) do
    ops[op:lower()] = true
  end
  local category = id.Category.FromID(obj.category) or ""
  local wearable = ops.wear or ops.wield or ops.equip
  local slot = wearable and categories[category] or nil
  if wearable and category:match("^AMMO_") then slot = "ammo" end
  if wearable and category:match("^WEAPON_") and not slot then
    local name = obj.name:lower():gsub("%-", " ")
    slot = name:find("off hand", 1, true) and "offhand" or "mainhand"
    if obj.configName:match("^ATSEER_EXCALIBUR") then slot = "offhand" end
  end
  if wearable and not slot then
    local namedSlot, ambiguous = slotFromName(obj.configName)
    if not ambiguous then slot = namedSlot or slotFromName(obj.name) end
  end
  local requirements, quests = {}, {}
  for i = 1, 6 do
    local skill, level = params["WEAR_REQUIRES_STAT" .. i], params["WEAR_REQUIRES_STAT_LEVEL" .. i]
    if type(skill) == "number" and type(level) == "number" then requirements[skill] = level end
    local questID = params["WEAR_REQUIRES_QUEST" .. i]
    if type(questID) == "number" and questID >= 0 then quests[#quests + 1] = questID end
  end
  return {
    id = obj.id,
    obj = obj,
    name = obj.name,
    category = category,
    params = params,
    slot = slot,
    wearable = wearable == true,
    twoHanded = twoHanded[category] == true,
    style = combatStyle(params),
    requirements = requirements,
    quests = quests,
    food = ops.eat == true,
    healing = params.FOOD_HEAL or 0,
    special = params.WEAR_REQUIRES_SPECIAL ~= nil or params.WEAR_REQUIRES_SPECIAL2 ~= nil,
    bank = 0,
    inventory = 0,
    worn = 0,
    count = 0,
  }
end

---@return table
function Catalogue.new() return setmetatable({ items = {}, byID = {}, bankAvailable = false }, Catalogue) end

---@param objectID integer?
---@return table?
function Catalogue:get(objectID)
  if objectID == nil then return nil end
  if self.byID[objectID] then return self.byID[objectID] end
  local obj = Catalogue.object(objectID)
  return obj and describe(obj) or nil
end

---@return nil
function Catalogue:refresh()
  self.items, self.byID = {}, {}
  local wornKeys = {}
  for _, slot in ipairs(Gear.slots) do
    wornKeys[slot.worn] = slot.key
  end
  for _, source in ipairs({ { "BANK", "bank" }, { "INV", "inventory" }, { "WORN", "worn" } }) do
    local invConfig = config.Inv[source[1]]
    local inv = invConfig and Inventory.Find(invConfig)
    local available = inv ~= nil and inv.isValid
    if source[1] == "BANK" then self.bankAvailable = available end
    if available then
      for index, stack in ipairs(inv:GetSlots()) do
        local obj = stack.obj
        if obj and obj.id >= 0 and stack.count > 0 then
          local item = self.byID[obj.id]
          if not item then
            item = describe(obj)
            self.byID[obj.id] = item
            self.items[#self.items + 1] = item
          end
          item[source[2]], item.count = item[source[2]] + stack.count, item.count + stack.count
          if source[1] == "WORN" and wornKeys[index] then
            item.slot = wornKeys[index]
            item.wearable = true
          end
        end
      end
    end
  end
  table.sort(self.items, function(a, b) return a.name == b.name and a.id < b.id or a.name < b.name end)
end

---@param item table
---@return boolean
---@return string?
function Catalogue.canEquip(item)
  if not item.wearable then return false, "Not wearable" end
  if item.worn > 0 then return true end
  if not Player.IsAvailable() then return false, "Player levels unavailable" end
  for skill, level in pairs(item.requirements) do
    if Player.GetLevelCapped(skill) < level then return false, "Requires level " .. level end
  end
  for _, questID in ipairs(item.quests) do
    local quest = config.Quest.FromID(questID)
    if not quest or not quest.hasFinishedQuest then return false, "Requires " .. (quest and quest.name or "a quest") end
  end
  if item.special then return false, "Special equip requirement; select manually" end
  local level = item.params.WEAR_REQUIRES_COMLEVEL
  if level and Player.GetCombatLevel() < level then return false, "Requires combat level " .. level end
  return true
end

---@param item table
---@param style string
---@return number
function Catalogue.tier(item, style)
  local tier = item.params.COMBATV2_ITEM_TIER or item.params.INVENT_ITEM_TIER_OVERRIDE
  return tier or item.requirements[SkillType[combatSkills[style]]] or 1
end

---@param a table
---@param b table?
---@param style string
---@return boolean
local function better(a, b, style)
  if not b then return true end
  local aTier, bTier = Catalogue.tier(a, style), Catalogue.tier(b, style)
  if aTier ~= bTier then return aTier > bTier end
  local stat = strengthParams[style]
  local aStrength, bStrength = a.params[stat] or 0, b.params[stat] or 0
  if aStrength ~= bStrength then return aStrength > bStrength end
  local accuracy = accuracyParams[style]
  if (a.params[accuracy] or 0) ~= (b.params[accuracy] or 0) then return (a.params[accuracy] or 0) > (b.params[accuracy] or 0) end
  if (a.params.COMBATV2_PLAYER_ARMOUR or 0) ~= (b.params.COMBATV2_PLAYER_ARMOUR or 0) then
    return (a.params.COMBATV2_PLAYER_ARMOUR or 0) > (b.params.COMBATV2_PLAYER_ARMOUR or 0)
  end
  if a.worn ~= b.worn then return a.worn > b.worn end
  return a.id < b.id
end

---@param style string
---@return table<string, integer>
---@return integer
function Catalogue:best(style)
  local chosen, skipped = {}, 0
  for _, item in ipairs(self.items) do
    if item.wearable and (not item.style or item.style == style) then
      if item.slot and Catalogue.canEquip(item) then
        if better(item, chosen[item.slot], style) then chosen[item.slot] = item end
      else
        skipped = skipped + 1
      end
    end
  end
  if chosen.mainhand and chosen.mainhand.twoHanded then chosen.offhand = nil end
  local weapon = chosen.mainhand
  chosen.ammo = nil
  if weapon and weapon.params.AMMOCATEGORY then
    for _, item in ipairs(self.items) do
      if
        item.slot == "ammo"
        and item.obj.category == weapon.params.AMMOCATEGORY
        and Catalogue.canEquip(item)
        and better(item, chosen.ammo, style)
      then
        chosen.ammo = item
      end
    end
  end
  local result = {}
  for slot, item in pairs(chosen) do
    result[slot] = item.id
  end
  return result, skipped
end

---@return table<string, integer>
function Catalogue:worn()
  local result = {}
  for _, item in ipairs(self.items) do
    if item.worn > 0 and item.slot then result[item.slot] = item.id end
  end
  return result
end

---@param slot string
---@param query string
---@param includeUnknown boolean?
---@return table[]
function Catalogue:search(slot, query, includeUnknown)
  local result, unknown = {}, {}
  query = query:lower()
  for _, item in ipairs(self.items) do
    local fits = slot == "food" and item.food or slot ~= "food" and item.wearable and item.slot == slot
    local unclassified = includeUnknown and slot ~= "food" and item.wearable and not item.slot
    if (fits or unclassified) and (item.name:lower():find(query, 1, true) or tostring(item.id) == query) then
      local list = fits and result or unknown
      list[#list + 1] = item
    end
  end
  for _, item in ipairs(unknown) do
    result[#result + 1] = item
  end
  return result
end

---@return integer
function Catalogue:unknownSlotCount()
  local count = 0
  for _, item in ipairs(self.items) do
    if item.wearable and not item.slot then count = count + 1 end
  end
  return count
end

return Catalogue
