local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInvSlotReq = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")

local mapping = {
  [1] = {
    txt = "Bronze daggers",
    obj = id.Obj.BRONZE_DAGGER,
    obj2 = id.Obj.SCAB_BRONZE_DAGGER,
    qty = 18,
  },
  [2] = {
    txt = "Bronze med helms",
    obj = id.Obj.BRONZE_MED_HELM,
    obj2 = id.Obj.SCAB_BRONZE_MED_HELM,
    qty = 18,
  },
  [3] = {
    txt = "Bronze swords",
    obj = id.Obj.BRONZE_SWORD,
    obj2 = id.Obj.SCAB_BRONZE_SWORD,
    qty = 18,
  },
  [4] = {
    txt = "Bronze scimitars",
    obj = id.Obj.BRONZE_SCIMITAR,
    obj2 = id.Obj.SCAB_BRONZE_SCIMITAR,
    qty = 9,
  },
  [5] = {
    txt = "Bronze longswords",
    obj = id.Obj.BRONZE_LONGSWORD,
    obj2 = id.Obj.SCAB_BRONZE_LONGSWORD,
    qty = 9,
  },
  [6] = {
    txt = "Bronze full helms",
    obj = id.Obj.BRONZE_FULL_HELM,
    obj2 = id.Obj.SCAB_BRONZE_FULL_HELM,
    qty = 9,
  },
  [7] = {
    txt = "Bronze square shields",
    obj = id.Obj.BRONZE_SQ_SHIELD,
    obj2 = id.Obj.SCAB_BRONZE_SQ_SHIELD,
    qty = 9,
  },
  [8] = {
    txt = "Bronze chainbodies",
    obj = id.Obj.BRONZE_CHAINBODY,
    obj2 = id.Obj.SCAB_BRONZE_CHAINBODY,
    qty = 6,
  },
  [9] = {
    txt = "Bronze kiteshields",
    obj = id.Obj.BRONZE_KITESHIELD,
    obj2 = id.Obj.SCAB_BRONZE_KITESHIELD,
    qty = 6,
  },
  [10] = {
    txt = "Bronze 2h swords",
    obj = id.Obj.BRONZE_2H_SWORD,
    obj2 = id.Obj.SCAB_BRONZE_2H_SWORD,
    qty = 6,
  },
  [11] = {
    txt = "Bronze platelegs",
    obj = id.Obj.BRONZE_PLATELEGS,
    obj2 = id.Obj.SCAB_BRONZE_PLATELEGS,
    qty = 6,
  },
  [12] = {
    txt = "Bronze plateskirts",
    obj = id.Obj.BRONZE_PLATESKIRT,
    obj2 = id.Obj.SCAB_BRONZE_PLATESKIRT,
    qty = 6,
  },
}

local C = CoordGrid.new

---@class DWSBronzeStep: ConditionalStep
---@field chosen {txt:  string, obj: integer, qty: integer}
---@field req ItemRequirement The dynamic bronze item req
---@field oxidisedReq ItemRequirement
---@field bronzeStep Step
local DWSBronzeStep = setmetatable({}, ConditionalStep)
DWSBronzeStep.__index = DWSBronzeStep

---@param helper Helper
---@param archIds integer[]
---@param coord CoordGrid
---@param turnInReqs ItemRequirement[]
function DWSBronzeStep:new(helper, archIds, coord, turnInReqs)
  local dungReq = ItemRequirement:new("Ugthanki dung", id.Obj.FEUD_CAMEL_POOH_BUCKET)
  local noDungReq = Logic.NOT(dungReq)
  local craftReq = SkillRequirement:new(SkillType.CRAFTING, 60, true)
  local hotSauceReq = ItemRequirement:new("Red hot sauce", id.Obj.SUPERHOT_KEBAB_SAUCE)
  local bronzeReq = ItemRequirement:new("Bronze items [TBC]")
  local oxidisedReq = ItemRequirement:new("Oxidised items [TBC]")
  local crateReq = ItemRequirement:new("Empty crate", id.Obj.SCAB_CRATE_EMPTY)
  local crateFullReq = ItemRequirement:new("Smelly crate", id.Obj.SCAB_CRATE_FULL)
  local crateCleanReq = ItemRequirement:new("Full crate", id.Obj.SCAB_CRATE_FULL_CLEAN)
  local anyCrateReq = Logic.OR(crateReq, crateCleanReq, crateFullReq)
  local bronzeDelivered = VarRequirement:new("SCAB_ST_BRONZE", 1)

  local default = Step:new(helper, "Get the bronze items [This step will automatically be modified once talked with the archaeologists].")
  self.bronzeStep = default

  local r = ConditionalStep.new(self, helper, default)
  r.req = bronzeReq
  r.oxidisedReq = oxidisedReq

  local turnIn = NpcStep:new(helper, "Bring the gold artefacts, pyramid top and smelly crate to Simon Templeton at the Agility Pyramid.", id.NPC.AGILITY_PYRAMID_SIMON, C(0, 52, 44, 21, 11))
    :addItemRequirements(crateFullReq)
    :addItemRequirements(turnInReqs)
    :addDialogStep("Some archaeologists asked me to deliver some artefacts", "I'd like to supply")
  self.turnInStep = turnIn
  r:addStep(crateFullReq, turnIn)
  r:addStep(bronzeDelivered, turnIn)

  local getCrate = NpcStep:new(helper, "Continue the conversation with the archaeologists until you get an empty crate.", archIds, coord)
    :addRequirements(FreeInvSlotReq:new(1))
  r:addStep(Logic.NOT(anyCrateReq), getCrate)
  self.crateStep = getCrate

  -- has 60 crafting

  local fill = DetailedStep:new(helper, "Use the oxidised items on the crate.")
    :addItemRequirements({ oxidisedReq, crateReq:setHighlightInInventory() })
  self.fillStep = fill
  r:addStep(r.oxidisedReq, fill)

  -- TODO: highlighting the bronze items (r.req) crashes the client
  local useDung = DetailedStep:new(helper, "While standing in the desert, use the dung on your bronze items.")
    :addItemRequirements({ r.req, dungReq:setHighlightInInventory() })
  self.useDungStep = useDung
  r:addStep(Logic.AND(dungReq, craftReq, r.req), useDung)

  local goPollniv =
    NpcStep:new(helper, "Go to Pollnivneach inside the kebab shop north-west of the well.", id.NPC.FEUD_KEBABMAN, C(0, 52, 46, 26, 31))
      :addDialogStep("Would you sell me that bottle of special kebab sauce")

  local getDung = ConditionalStep:new(
    helper,
    goPollniv,
    "Go to Pollnivneach inside the kebab shop, buy a bottle of special kebab sauce, use it on the through inside the fenced camel area southwest and use a bucket on the produced dung."
  )
  self.ugthankiStep = getDung

  getDung:addStep(
    LocRequirement:new("Dung on ground", id.Loc.FEUD_UGTHANKI_POOH),
    LocStep:new(helper, "Pick up the dung with a bucket, there is a bucket in the house nearby.", id.Loc.FEUD_UGTHANKI_POOH)
      :addItemRequirements(ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY))
  )

  getDung:addStep(
    hotSauceReq,
    LocStep:new(helper, "Use the red hot sauce on the through and wait a bit.", id.Loc.FEUD_FOODTROUGH2, C(0, 52, 46, 15, 17))
      :addItemRequirements(hotSauceReq)
  )

  r:addStep(Logic.AND(noDungReq, craftReq), getDung)

  -- does not have 60 crafting: the archaeologists distress the gear instead, over three hours

  local fillPlain = DetailedStep:new(helper, "Use the bronze items on the crate.")
    :addItemRequirements({ r.req, crateReq:setHighlightInInventory() })
  self.fillPlainStep = fillPlain
  r:addStep(Logic.AND(Logic.NOT(craftReq), crateReq, r.req), fillPlain)

  local giveToArchs = NpcStep:new(
    helper,
    "Bring the full crate to the archaeologists to be distressed. It takes them three hours, so come back after that and tell them you are willing to help.",
    archIds,
    coord
  ):addItemRequirements(crateCleanReq:setHighlightInInventory())
  self.archDistressStep = giveToArchs
  r:addStep(crateCleanReq, giveToArchs)

  local v = var.VarPlayer.SCAB_ST_ITEM
  if v.value ~= 0 then
    local c = mapping[v.value]
    if c then
      r:_setChosen(c)
      return r
    end
  end

  Event.VarTransmit.Subscribe("dws-get-bronzestep", function(e)
    if e.var.configName == "SCAB_ST_ITEM" then
      local c = mapping[e.newValue]
      if c then r:_setChosen(c) end
      return
    end

    if e.var.configName == "SCAB_1" then
      if v.value == 0 then return end
      local c = mapping[v.value]
      if c then
        r:_setChosen(c)
        return
      end
    end
  end)

  return r
end

---@param c {txt:  string, obj: integer, obj2: integer, qty: integer}
function DWSBronzeStep:_setChosen(c)
  self.chosen = c
  Event.VarTransmit.Unsubscribe("dws-get-bronzestep")

  self.req:setName(c.txt)
  self.req:setQuantity(c.qty)
  self.req:setObjectIds({ c.obj, c.obj2 })
  self.oxidisedReq:setName(formatStr("Oxidised {}", c.txt))
  self.oxidisedReq:setQuantity(c.qty)
  self.oxidisedReq:setObjectIds({ c.obj2 })

  self.bronzeStep:addRequirements(self.req)
  self.bronzeStep:setText(formatStr("Buy or smith {} {}.", tostring(c.qty), c.txt))
end

---Every bronze item the quest can roll for, so the pre-quest requirement lists the same ids.
---@return integer[]
function DWSBronzeStep.allBronzeObjs()
  local out = {}
  for _, m in pairs(mapping) do
    out[#out + 1] = m.obj
  end
  return out
end

function DWSBronzeStep:getBronzeReq() return self.req end

function DWSBronzeStep:getCrateStep() return self.crateStep end

function DWSBronzeStep:getBronzeGatherStep() return self.bronzeStep end

function DWSBronzeStep:getUgthankiStep() return self.ugthankiStep end

function DWSBronzeStep:getDistressStep() return self.useDungStep end

function DWSBronzeStep:getArchDistressStep() return self.archDistressStep end

function DWSBronzeStep:getFillPlainStep() return self.fillPlainStep end

function DWSBronzeStep:getFillStep() return self.fillStep end

function DWSBronzeStep:getTurnInStep() return self.turnInStep end

function DWSBronzeStep:shutDown()
  Event.VarTransmit.Unsubscribe("dws-get-bronzestep")
  ConditionalStep.shutDown(self)
end

return DWSBronzeStep
