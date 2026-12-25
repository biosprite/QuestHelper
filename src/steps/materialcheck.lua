-- Steps that get archaeology materials ready to use
local Container = require("src/game/container")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local MaterialStorage = require("src/game/materialstorage")
local Requirement = require("src/requirements/requirement")
local Step = require("src/steps/step")

local backpack, worn = Container:new("INV"), Container:new("WORN")
local CONTAINERS = {
  id.Loc.ARCH_GUILD_MATERIAL_STORAGE_CONTAINER,
  id.Loc.ARCH_MATERIAL_STORAGE_CONTAINER,
  id.Loc.PLAYER_FORT_WORKSHOP_MATERIAL_STORAGE_MULTI,
  id.Loc.ARCH_EXCAVATION_QUEST_VORKATH_MATERIAL_STORAGE,
  id.Loc.ARCH_MATERIAL_STORAGE_CONTAINER_TUTORIAL,
  id.Loc.ARCH_MATERIAL_STORAGE_CONTAINER_STORE,
  id.Loc.ARCH_MATERIAL_STORAGE_CONTAINER_DEPOSIT_ALL,
  id.Loc.ARCH_MATERIAL_STORAGE_CONTAINER_QUEST_VORKATH,
}

---@class InspectStep: Step
local InspectStep = setmetatable({}, { __index = Step })
InspectStep.__index = InspectStep

function InspectStep:startUp()
  Step.startUp(self)
  self.iconItemId = MaterialStorage.artefact()
end

---@param has fun(): boolean something to look with
---@return fun(item: ItemRequirement): boolean
local function unseenWith(has)
  return function(item) return item:materialsUnseen() and has() end
end

---@param items ItemRequirement[]
---@return ItemRequirement
local function notesOf(items)
  local notes = {}
  for _, item in ipairs(items) do
    for _, objId in ipairs(item.ids) do
      notes[#notes + 1] = MaterialStorage.note(objId)
    end
  end
  return ItemRequirement:new("Noted materials", notes):includeMaterialStorage(false):setHighlightInInventory()
end

---@class MaterialTask
---@field needed fun(item: ItemRequirement, met: boolean): boolean asked when short without notes
---@field make fun(helper: Helper, items: ItemRequirement[]): Step

---@type MaterialTask[] first one needed is shown
local TASKS = {
  {
    needed = unseenWith(function() return (backpack:count(id.Obj.ARCH_JOURNAL) or 0) > 0 end),
    make = function(helper)
      local journal = ItemRequirement:new("Archaeology journal", id.Obj.ARCH_JOURNAL):setHighlightInInventory():setRightClick()
      return Step:new(helper, "Right-click your Archaeology journal and choose Information, then Material storage information.", journal)
        :addDialogStep("Material storage")
    end,
  },
  {
    needed = unseenWith(function() return (worn:count(id.Obj.ARCH_JOURNAL) or 0) > 0 end),
    make = function(helper)
      return Step:new(helper, "Right-click the Archaeology journal you're wearing and choose Material storage information.")
    end,
  },
  {
    needed = unseenWith(function() return MaterialStorage.artefact() ~= nil end),
    make = function(helper) return InspectStep:new(helper, "Inspect the damaged artefact in your backpack to check your material storage.") end,
  },
  {
    needed = function(_, met) return met end,
    make = function(helper, items)
      local text = "Store your noted materials in a material storage container so they can be used."
      return LocStep:new(helper, text, CONTAINERS, nil, notesOf(items))
    end,
  },
}

---@class MaterialsNeed: Requirement
---@field items ItemRequirement[]
---@field needed fun(item: ItemRequirement, met: boolean): boolean
local MaterialsNeed = setmetatable({}, { __index = Requirement })
MaterialsNeed.__index = MaterialsNeed

function MaterialsNeed:_check()
  for _, item in ipairs(self.items) do
    local met = item:check()
    if item:materialsShort() and self.needed(item, met) then return true end
  end
  return false
end

---@param req Requirement
---@param out ItemRequirement[]
---@return ItemRequirement[]
local function materialsIn(req, out)
  local item = req:asItem()
  if item and item:usesMaterialStorage() then out[#out + 1] = item end
  for _, part in
    ipairs((req --[[@as Composite]]).parts or {})
  do
    materialsIn(part, out)
  end
  return out
end

local MaterialCheck = {}

---Branches to try before one that counts materials
---@param helper Helper
---@param req Requirement the branch's
---@return {req: Requirement, step: Step}[]
function MaterialCheck.before(helper, req)
  local items = materialsIn(req, {})
  if #items == 0 then return {} end

  local out = {}
  for i, task in ipairs(TASKS) do
    local need = Requirement.new(MaterialsNeed, "Materials not ready")
    need.items, need.needed = items, task.needed
    out[i] = { req = need, step = task.make(helper, items) }
  end
  return out
end

return MaterialCheck
