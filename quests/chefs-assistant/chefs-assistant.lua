local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local SkillRequirement = require("src/requirements/skill")
local VarCountRequirement = require("src/requirements/varcount")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local HEAD_CHEF = wp(3143, 3444, 0)
local DAIRY = wp(3038, 3366, 0)
local DAIRY_CHURN = wp(3038, 3367, 0)
local GUILD_STAIRS = wp(3144, 3447, 0)
local GUILD_STAIRS_FIRST_FLOOR = wp(3144, 3447, 1)
local GUILD_RANGE = wp(3144, 3453, 1) -- between the two first-floor ranges
local RAMSEY = wp(2896, 3442, 0)
local LUMBRIDGE_COOK = wp(3209, 3215, 0)
local JOLLY_BOAR_COOK = wp(3285, 3489, 0)

---@class ChefsAssistant: QuestHelper
local ChefsAssistant = QuestHelper:new("Chef's Assistant", "CHEESECAKE")

---@return nil
function ChefsAssistant:setupZones()
  self.guildGroundFloor = Zone:new(wp(3136, 3436, 0), wp(3152, 3456, 0))
  self.guildFirstFloor = Zone:new(wp(3136, 3436, 1), wp(3152, 3456, 1))
end

---@return nil
function ChefsAssistant:setupRequirements()
  -- any of these gets you into the cooks' guild
  self.chefsHat = ItemRequirement:new("Chef's hat", {
    id.Obj.CHEFS_HAT,
    id.Obj.WOF19_SKILL_COOKING_HEAD,
    id.Obj.SKILLCAPE_COOKING,
    id.Obj.SKILLCAPE_COOKING_TRIMMED,
    id.Obj.SKILLCAPE_MAX,
  }):equipped()
  self.cookingLevel = SkillRequirement:new(SkillType.COOKING, 32)
  -- only when you churn the butter yourself, which ironmen usually have to
  self.cookingForButter = SkillRequirement:new(SkillType.COOKING, 38, false, "38 (ironmen, to churn the butter)")
  self.logs = ItemRequirement:new("Logs", id.Obj.LOGS)
  self.steelBar = ItemRequirement:new("Steel bar", id.Obj.STEEL_BAR)
  self.bucketOfMilk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK)
  self.potOfFlour = ItemRequirement:new("Pot of flour", id.Obj.POT_FLOUR):setHighlightInInventory(true)
  self.patOfButter = ItemRequirement:new("Pat of butter", id.Obj.POT_OF_BUTTER):setHighlightInInventory(true)
  self.potOfCream = ItemRequirement:new("Pot of cream", id.Obj.POT_OF_CREAM)
  self.cakeTin = ItemRequirement:new("Cake tin", id.Obj.CAKE_TIN):setHighlightInInventory(true)

  self.creamCheese = ItemRequirement:new("Cream cheese", id.Obj.CREAM_CHEESE)
  self.biscuitDough = ItemRequirement:new("Biscuit dough", id.Obj.BISCUIT_DOUGH)
  self.biscuits = ItemRequirement:new("Biscuits", id.Obj.BISCUITS)
  -- a slice is eaten per delivery
  self.cheesecake = ItemRequirement:new("Cheesecake", { id.Obj.CHEESECAKE, id.Obj.CHEESECAKE_PARTIAL, id.Obj.CHEESECAKE_SLICE })

  self.lumbridgeTeleport = ItemRequirement:new("Lumbridge teleport", id.Obj.POH_TABLET_LUMBRIDGETELEPORT)
  self.fortTeleport = ItemRequirement:new("Fort Forinthry teleport", id.Obj.TRAIL_SCROLL_LUMBERYARDTELEPORT)

  -- these flip without the quest stage changing, a VarRequirement doesn't pick that up so read them directly
  self.madeCheesecake = VarCountRequirement:new("Made the cheesecake", "CHEESECAKE_MADE_CHEESECAKE", 1)
  self.givenRamsey = VarCountRequirement:new("Gave Ramsey a slice", "CHEESECAKE_GIVEN_RAMSEY", 1)
  self.givenCook = VarCountRequirement:new("Gave the Cook a slice", "CHEESECAKE_GIVEN_COOK", 1)
  self.givenJollyBoar = VarCountRequirement:new("Gave the Jolly Boar chef a slice", "CHEESECAKE_GIVEN_JOLLYBOAR_CHEF", 1)

  self.allDelivered = Logic.AND(self.givenRamsey, self.givenCook, self.givenJollyBoar)
  self.onGuildFirstFloor = ZoneRequirement:new(self.guildFirstFloor)
  self.onGuildGroundFloor = ZoneRequirement:new(self.guildGroundFloor)
  self.productionWindowOpen = WidgetRequirement:new("static", { id.Component.MAKEX2012_CONTROLS__ITEMS_LIST }, true, false)
  -- the quest var changes mid conversation, wait for it to close
  self.inConversation = DialogRequirement:active(true, false)
  -- the head chef sends you out mid conversation, the deliveries are all outside the guild
  self.talkingToHeadChef = Logic.AND(self.inConversation, self.onGuildGroundFloor)

  -- the item list says what ironmen churn themselves, the steps keep the short names
  ---@param item ItemRequirement
  ---@param note string
  ---@return ItemRequirement
  local function forIronmen(item, note) return item:copy():setName(item.text .. " (ironmen: " .. note .. ")") end
  self.itemReqs = {
    self.chefsHat,
    self.logs,
    self.steelBar,
    forIronmen(self.bucketOfMilk, "2 more to churn the cream and butter"),
    self.potOfFlour,
    forIronmen(self.patOfButter, "churn one at the dairy, needs 38 Cooking"),
    forIronmen(self.potOfCream, "churn one at the dairy"),
    self.cakeTin,
  }
  self.skillReqs = { self.cookingLevel, self.cookingForButter }
  self.itemRecs = { self.lumbridgeTeleport, self.fortTeleport }
end

---@return nil
function ChefsAssistant:setupSteps()
  local dairyStaff = { id.NPC.CHEESECAKE_PHIL, id.NPC.CHEESECAKE_DELPHIE }

  ---@param text string
  ---@param ... Requirement
  ---@return NpcStep
  local function headChefStep(text, ...) return NpcStep:new(self, text, id.NPC.HEAD_CHEF, HEAD_CHEF, self.chefsHat, ...) end

  -- boxes the product in the crafting window while it's open
  ---@param step Step
  ---@param product integer
  ---@param text string
  ---@return ConditionalStep
  local function withProductionWindow(step, product, text)
    -- setShop wants the static part of the component id
    local itemsList = { id.Component.MAKEX2012_CONTROLS__ITEMS_LIST & 0xFFFF }
    local selectProduct = ShopStep:new(self, text, product, nil, table.unpack(step.requirements))
      :setShop(id.Interface.MAKEX2012_CONTROLS, itemsList)

    -- list this in the sections instead of step, otherwise the overview loses the current row
    return ConditionalStep:new(self, step, step:getText()[1]):addStep(self.productionWindowOpen, selectProduct)
  end

  self.climbDownToChef = LocStep:new(
    self,
    "Climb down the staircase to the Head chef on the ground floor.",
    id.Loc.FAI_VARROCK_MILL_SPIRALSTAIRS_MIDDLE,
    GUILD_STAIRS_FIRST_FLOOR,
    self.chefsHat
  ):addDialogStep("Climb down.")
  -- back down to the head chef first when upstairs
  local fromFirstFloor = ConditionalStep:gated(self, self.onGuildFirstFloor, self.climbDownToChef)

  -- getting started
  self.startQuest = headChefStep(
    "Wear your chef's hat and talk to the Head chef in the Cooks' Guild, just south-west of the Grand Exchange, to start the quest."
  ):addDialogStep("Do you have any quests for me?", "Of course, discreet is my middle name!", "Accept Quest")
  -- he keeps talking after the quest is accepted
  self.finishTalkingToChef =
    headChefStep("Keep talking to the Head chef until he sends you to Phil in Falador for cream cheese."):addDialogStep(
      "Talk about 'Chef's Assistant'.",
      "Cool story, can we get on with this?",
      "Sounds tasty!",
      "Consider myself braced.",
      "Pull yourself together!",
      "Would you like me to get some more for you?"
    )

  -- the dairy
  self.talkToPhil = NpcStep:new(self, "Talk to Phil or Delphie at the dairy south of the Falador party room.", dairyStaff, DAIRY)
    :addDialogStep("Sure, what do I need?")
  self.repairChurn = LocStep:new(
    self,
    "Repair the broken dairy churn with your logs and steel bar.",
    id.Loc.CHEESECAKE_DAIRY_CHURN_BROKEN,
    DAIRY_CHURN,
    self.logs,
    self.steelBar
  )
  self.talkToDairyAgain =
    NpcStep:new(self, "Tell Phil or Delphie you repaired the churn. Bring a bucket of milk.", dairyStaff, DAIRY, self.bucketOfMilk)
      :addDialogStep("Of course!")
  -- talking to them without milk doesn't unlock the cream cheese yet
  self.bringMilkToDairy = NpcStep:new(self, "Get a bucket of milk and talk to Phil or Delphie again.", dairyStaff, DAIRY, self.bucketOfMilk)
    :addDialogStep("Of course!")

  ---@param text string
  ---@return LocStep
  local function churnStep(text)
    return LocStep:new(
      self,
      text,
      { id.Loc.CHEESECAKE_DAIRY_CHURN_REPAIRED, id.Loc.CHEESECAKE_DAIRY_CHURN },
      DAIRY_CHURN,
      self.bucketOfMilk
    )
  end
  -- the cream and butter come from the same churn, make them first if you don't have them
  self.useChurnForCream = churnStep("Click the dairy churn to churn a bucket of milk into a pot of cream.")
  self.churnPotOfCream = withProductionWindow(self.useChurnForCream, id.Obj.POT_OF_CREAM, "Select pot of cream and churn it.")
  self.useChurnForButter = churnStep("Click the dairy churn to churn a bucket of milk into a pat of butter. This needs level 38 Cooking.")
  self.churnPatOfButter = withProductionWindow(self.useChurnForButter, id.Obj.POT_OF_BUTTER, "Select pat of butter and churn it.")
  self.useChurn = churnStep("Click the dairy churn to churn a bucket of milk into cream cheese.")
  self.churnCreamCheese = withProductionWindow(self.useChurn, id.Obj.CREAM_CHEESE, "Select cream cheese and churn it.")
  -- the stage changes before these conversations end
  self.fixTheChurn = ConditionalStep:new(self, self.repairChurn):addStep(self.inConversation, self.talkToPhil)
  self.makeCreamCheese = ConditionalStep:new(self, self.churnCreamCheese)
    :addStep(self.inConversation, self.talkToDairyAgain)
    :addStep(Logic.NOT(self.potOfCream), self.churnPotOfCream)
    :addStep(Logic.NOT(self.patOfButter), self.churnPatOfButter)

  -- biscuit dough
  self.returnWithCreamCheese = headChefStep("Bring the cream cheese to the Head chef in the Cooks' Guild.", self.creamCheese):addDialogStep(
    "Talk about 'Chef's Assistant'."
  )
  self.useFlourOnButter =
    DetailedStep:new(self, "Use a pot of flour on a pat of butter to make biscuit dough.", nil, self.potOfFlour, self.patOfButter)
  self.makeBiscuitDough = withProductionWindow(self.useFlourOnButter, id.Obj.BISCUIT_DOUGH, "Select biscuit dough and make it.")
  self.bringCreamCheese = fromFirstFloor(self.returnWithCreamCheese)

  -- biscuits, the range downstairs needs the hard varrock achievements
  self.climbToRange = LocStep:new(
    self,
    "Climb the staircase in the Cooks' Guild to the ranges on the first floor. "
      .. "With the hard Varrock achievements you can use the range in the bank room downstairs instead.",
    id.Loc.FAI_VARROCK_MILL_SPIRALSTAIRS,
    GUILD_STAIRS,
    self.chefsHat,
    self.biscuitDough
  )
  self.useRange = LocStep:new(
    self,
    "Cook the biscuit dough on a range on this floor. If they burn, make new dough and try again. "
      .. "Take a cake tin from the tables here if you don't have one.",
    id.Loc.FAI_VARROCK_RANGE,
    GUILD_RANGE,
    self.chefsHat,
    self.biscuitDough
  )
  self.bakeBiscuits = withProductionWindow(self.useRange, id.Obj.BISCUITS, "Select biscuits and cook them.")
  self.rangePart = ConditionalStep:new(self, self.climbToRange):addStep(self.onGuildFirstFloor, self.bakeBiscuits)

  -- cheesecake
  self.showBiscuits = headChefStep("Show the biscuits to the Head chef in the Cooks' Guild.", self.biscuits):addDialogStep(
    "Talk about 'Chef's Assistant'.",
    "Sorry Chef."
  )
  self.useCakeTin = DetailedStep:new(
    self,
    "Click the cake tin to make the cheesecake.",
    nil,
    self.cakeTin,
    self.biscuits,
    self.creamCheese,
    self.potOfCream
  )
  self.makeCheesecake = withProductionWindow(self.useCakeTin, id.Obj.CHEESECAKE, "Select cheesecake and make it.")
  self.showCheesecake = headChefStep("Show the cheesecake to the Head chef in the Cooks' Guild.", self.cheesecake):addDialogStep(
    "Talk about 'Chef's Assistant'."
  )
  self.bringBiscuits = fromFirstFloor(self.showBiscuits)
  self.bringCheesecake = fromFirstFloor(self.showCheesecake)
  -- the stage stays the same until the biscuits are shown, only the items tell how far you are
  self.bakeTheBiscuits = ConditionalStep:new(self, self.makeBiscuitDough)
    :addStep(self.biscuits, self.bringBiscuits)
    :addStep(self.biscuitDough, self.rangePart)
    :addStep(self.inConversation, self.bringCreamCheese)
  self.makeTheCheesecake = ConditionalStep:new(self, self.makeCheesecake)
    :addStep(self.madeCheesecake, self.bringCheesecake)
    :addStep(self.inConversation, self.bringBiscuits)

  -- deliveries
  self.deliverRamsey = NpcStep:new(
    self,
    "Deliver the cheesecake to Mess Sergeant Ramsey in the Pick and Lute pub, east of the Taverley lodestone.",
    id.NPC.OMGE_SKILL_MASTER_COOKING,
    RAMSEY,
    self.cheesecake
  ):addDialogStep("The Head Chef asked me to bring you this to try.")
  self.deliverCook =
    NpcStep:new(self, "Deliver the cheesecake to the Cook in the Lumbridge Castle kitchen.", id.NPC.COOK, LUMBRIDGE_COOK, self.cheesecake)
      :addDialogStep("Yes")
  self.deliverJollyBoar = NpcStep:new(
    self,
    "Deliver the cheesecake to the Cook of the Jolly Boar Inn, south of Fort Forinthry.",
    { id.NPC.FAI_VARROCK_JOLLYBOAR_CHEF, id.NPC.QUEST_FORT_ZEMO_INN_CHEF },
    JOLLY_BOAR_COOK,
    self.cheesecake
  ):addDialogStep("The Head Chef asked me to bring you this to try.")
  self.deliveries = ConditionalStep:new(self, self.deliverJollyBoar)
    :addStep(Logic.NOT(self.givenRamsey), self.deliverRamsey)
    :addStep(Logic.NOT(self.givenCook), self.deliverCook)
  self.finishQuest =
    headChefStep("Return to the Head chef in the Cooks' Guild to finish the quest."):addDialogStep("Talk about 'Chef's Assistant'.")
  self.deliverTheCheesecake = ConditionalStep:new(self, self.deliveries)
    :addStep(self.allDelivered, fromFirstFloor(self.finishQuest))
    :addStep(self.talkingToHeadChef, self.bringCheesecake)
end

---@return table<integer, Step>
function ChefsAssistant:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.finishTalkingToChef
  steps[10] = self.talkToPhil
  steps[15] = self.fixTheChurn
  steps[20] = self.talkToDairyAgain
  steps[25] = self.bringMilkToDairy
  steps[30] = self.makeCreamCheese
  steps[35] = self.bringCreamCheese
  steps[40] = self.bringCreamCheese
  steps[45] = self.bakeTheBiscuits
  steps[50] = self.makeTheCheesecake
  steps[55] = self.deliverTheCheesecake
  return steps
end

---@return Requirement[]
function ChefsAssistant:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function ChefsAssistant:getRecommendedItems() return self.itemRecs end

---@return SkillRequirement[]
function ChefsAssistant:getSkillRequirements() return self.skillReqs end

---@return Section[]
function ChefsAssistant:getSections()
  return {
    Section:new("Getting started", { self.startQuest, self.finishTalkingToChef }, { self.chefsHat }, {}),
    Section:new("Obtaining the ingredients", {
      self.talkToPhil,
      self.repairChurn,
      self.talkToDairyAgain,
      self.bringMilkToDairy,
      self.churnPotOfCream,
      self.churnPatOfButter,
      self.churnCreamCheese,
      self.returnWithCreamCheese,
      self.makeBiscuitDough,
      self.climbToRange,
      self.bakeBiscuits,
      self.climbDownToChef,
      self.showBiscuits,
      self.makeCheesecake,
      self.showCheesecake,
    }, self.itemReqs, {}),
    Section:new(
      "Cheesy delivery!",
      { self.deliverRamsey, self.deliverCook, self.deliverJollyBoar, self.finishQuest },
      { self.cheesecake },
      self.itemRecs
    ),
  }
end

---@return Reward[]
function ChefsAssistant:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("1500 Cooking XP lamp", 1, id.Obj.CHEESECAKE_REWARD_COOKING_LAMP),
    Reward:item("Cheesecake", 3, id.Obj.CHEESECAKE),
    Reward:new("Ability to make cheesecakes and biscuits"),
  }
end

return ChefsAssistant
