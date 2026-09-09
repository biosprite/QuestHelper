local Requirement = require("src/requirements/requirement")

local natureitems = {}

local REQUEST_SLOTS = { "FAIRY_NATURE_ITEM1", "FAIRY_NATURE_ITEM2", "FAIRY_NATURE_ITEM3" }

---@param slot string
---@return integer
local function keyIn(slot)
  local key = nil
  pcall(function() key = var.VarPlayer[slot].value end)
  return type(key) == "number" and key or 0
end

---@type table<integer, {name: string, obj: integer}>
--- Items sourced from the Wiki/Quest Journal
local ITEM_FOR_KEY = {
  [0] = { name = "White berries", obj = id.Obj.WHITE_BERRIES },
  [1] = { name = "Mort myre pear", obj = id.Obj.MORTMYREPEAR },
  [2] = { name = "Mort myre stem", obj = id.Obj.MORTMYREBUDDINGSTEM },
  [3] = { name = "Mort myre fungus", obj = id.Obj.MORTMYREMUSHROOM },
  [4] = { name = "Nature talisman", obj = id.Obj.NATURE_TALISMAN },
  [5] = { name = "Avantoe", obj = id.Obj.AVANTOE },
  [6] = { name = "Irit", obj = id.Obj.IRIT_LEAF },
  [7] = { name = "Blue dragon scale", obj = id.Obj.BLUE_DRAGON_SCALE },
  [8] = { name = "Mosquito proboscis", obj = id.Obj.MOSQUITO_PROBOSCIS },
  [9] = { name = "Jangerberries", obj = id.Obj.JANGERBERRIES },
  [10] = { name = "Potato cactus", obj = id.Obj.CACTUS_POTATO },
  [11] = { name = "Crushed gemstone", obj = id.Obj.CRUSHED_GEMSTONE },
  [12] = { name = "Snapdragon", obj = id.Obj.SNAPDRAGON },
  [13] = { name = "Supercompost", obj = id.Obj.BUCKET_SUPERCOMPOST },
  [14] = { name = "Dragon bones", obj = id.Obj.DRAGON_BONES },
  [15] = { name = "Baby dragon bones", obj = id.Obj.BABYDRAGON_BONES },
  [16] = { name = "Uncut diamond", obj = id.Obj.UNCUT_DIAMOND },
  [17] = { name = "Raw cave eel", obj = id.Obj.RAW_CAVE_EEL },
  [18] = { name = "Edible seaweed", obj = id.Obj.EDIBLE_SEAWEED },
  [19] = { name = "Unopened oyster", obj = id.Obj.OYSTERSHELL },
  [20] = { name = "Charcoal", obj = id.Obj.CHARCOAL },
  [21] = { name = "Red vine worm", obj = id.Obj.RED_VINE_WORM },
  [22] = { name = "Fat snail", obj = id.Obj.SNAIL_CORPSE3 },
  [23] = { name = "Red spiders' eggs", obj = id.Obj.RED_SPIDERS_EGGS },
  [24] = { name = "Slimy eel", obj = id.Obj.MORT_SLIMEY_EEL },
  [25] = { name = "Grapes", obj = id.Obj.GRAPES },
  [26] = { name = "Uncut ruby", obj = id.Obj.UNCUT_RUBY },
  [27] = { name = "Jogre bones", obj = id.Obj.TBWT_JOGRE_BONES },
  [28] = { name = "King worm", obj = id.Obj.KING_WORM },
  [29] = { name = "Snape grass", obj = id.Obj.SNAPE_GRASS },
  [30] = { name = "Lime", obj = id.Obj.LIME },
  [31] = { name = "Baby dragon bones", obj = id.Obj.BABYDRAGON_BONES },
}

---@type table<string, integer>
local OBJ_FOR_NAME = {}
for _, item in pairs(ITEM_FOR_KEY) do
  OBJ_FOR_NAME[item.name] = item.obj
end

---The item behind one of the names wanted() gives back, for building a requirement from it.
---@param name string
---@return integer?
function natureitems.objFor(name) return OBJ_FOR_NAME[name] end

---@return string[]
function natureitems.wanted()
  local asked = {}
  for _, slot in ipairs(REQUEST_SLOTS) do
    local item = ITEM_FOR_KEY[keyIn(slot)]
    if item ~= nil then asked[#asked + 1] = item.name end
  end
  return asked
end

---@class HasWhatHeAsksFor: Requirement
---@field owner table
local HasWhatHeAsksFor = setmetatable({}, { __index = Requirement })
HasWhatHeAsksFor.__index = HasWhatHeAsksFor

function HasWhatHeAsksFor:_check()
  if #natureitems.wanted() == 0 then return false end
  if not self.owner.secateurs:check() then return false end

  for _, item in ipairs(self.owner.natureItemReqs or {}) do
    if not item:check() then return false end
  end
  return true
end

function HasWhatHeAsksFor:indeterminate() return false end

---@param owner table # the quest, which holds the secateurs and the built item requirements
---@return HasWhatHeAsksFor
function natureitems.carrying(owner)
  local r = Requirement.new(HasWhatHeAsksFor, "Everything the Nature Spirit needs")
  r.owner = owner
  return r
end

return natureitems
