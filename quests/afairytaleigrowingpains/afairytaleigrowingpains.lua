local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local ZoneRequirement = require("src/requirements/zone")
local natureitems = require("quests/afairytaleigrowingpains/natureitems")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local STANDING_WITH = 12

---@return Zone
local function standingWith(x, z, level)
  return Zone:new(wp(x - STANDING_WITH, z - STANDING_WITH, level), wp(x + STANDING_WITH, z + STANDING_WITH, level))
end

local FAIRY_GODFATHER = { id.NPC.FAIRY_GODFATHER_MULTI, id.NPC.FAIRY_GODFATHER, id.NPC.FAIRY_GODFATHER2 }
local FAIRY_NUFF = { id.NPC.FAIRY_NUFF_MULTI2, id.NPC.FAIRY_NUFF, id.NPC.FAIRY_NUFF2 }
local NATURE_SPIRIT = {
  id.NPC.NATURE_SPIRIT_FILLIMAN_GROTTO,
  id.NPC.NATURE_SPIRIT_FILLIMAN,
  id.NPC.FILLIMAN_TARLOCK_NS,
  id.NPC.FILLIMAN_TARLOCK_SPIRIT,
}
local GARDENERS = {
  { npc = id.NPC.FARMING_GARDENER_SPIRIT_TREE_1, x = 3060, z = 3256, lead = "Talk to Frizzy Skernip, north of Port Sarim." },
  { npc = id.NPC.ELSTAN, x = 3053, z = 3308, lead = "Talk to Elstan, on the allotment south-east of Falador." },
  { npc = id.NPC.FARMING_GARDENER_TREE_1, x = 2885, z = 3461, lead = "Talk to Alain, north of Taverley." },
  { npc = id.NPC.DANTAERA, x = 2784, z = 3463, lead = "Talk to Dantaera, north of Catherby." },
  { npc = id.NPC.FARMING_GARDENER_FRUIT_4, x = 2861, z = 3432, lead = "Talk to Ellena, south-east of Catherby." },
}
local ZANARIS_SHED = { id.Loc.ZANARISDOOR_MULTI, id.Loc.ZANARISDOOR, id.Loc.ZANARISDOOR_OPEN }
local TOWER_STAIRS = { id.Loc.FAI_DARKWIZTOWER_SPIRALSTAIRS, id.Loc.FAI_DARKWIZTOWER_SPIRALSTAIRS_MIDDLE }
local GROVE_MOUTH = {
  id.Loc.FAIRYKIT_TANGLEFOOT_OUTSIDE_ENTRANCE,
  id.Loc.FAIRYKIT_TANGLEFOOT_OUTSIDE_ENTRANCE_CLOSED,
  id.Loc.FAIRYKIT_TANGLEFOOT_OUTSIDE_ENTRANCE_OPEN,
}
local DRAYNOR_GRAVESTONE = { id.Loc.FAIRY_DRAYNOR_GRAVESTONE }

local AT = {
  martin = wp(3078, 3256, 0),
  shed = wp(3203, 3169, 0),
  godfather = wp(2443, 4430, 0),
  fairyNuff = wp(2386, 4468, 0),
  towerDoor = wp(2883, 3336, 0),
  towerStairs = wp(2882, 3335, 0),
  zandar = wp(2883, 3336, 2),
  malignius = wp(3001, 3267, 0),
  gravestone = wp(3105, 3384, 0),
  natureSpirit = wp(3439, 3339, 0),
  groveMouth = wp(2400, 4380, 0),
  groveRoom = wp(2326, 4397, 0),
  tanglefoot = wp(2324, 4398, 0),
  shadyOpening = wp(2349, 4385, 0),
}

local SAFE_FROM_DARK_WIZARDS = 25
local TOWER_CHAPTER = 40
local QUEST_VAR = "FAIRY_FARMERS_QUEST"
local GARDENER_CHAT = "Are you a member of the Group of Advanced Gardeners"
local FETCH_LEAD = "Fetch what Malignius asked for, then take it and a pair of secateurs to the Nature Spirit."
local GROTTO_READY = "Talk to the Nature Spirit with your ghostspeak amulet equipped."
local GROTTO_EQUIP = "Equip your ghostspeak amulet, then talk to the Nature Spirit."
local GROTTO_FETCH = "Fetch a ghostspeak amulet from your bank, then talk to the Nature Spirit."
local JOURNAL_LEAD = "Open the quest journal on this quest -- the items Malignius wants are listed there and nowhere else."

---@param name string
---@return integer
local function questStage(name)
  local stage = nil
  stage = var.VarPlayer[name].value
  return type(stage) == "number" and stage or 0
end

---@class AFairyTaleIGrowingPains: QuestHelper
---@field natureItemReqs ItemRequirement[] what the spirit is asking for, rebuilt as he asks
---@field _grottoText string? the last text set on the grotto step, so it is only set when it changes
---@field _fetchText string? the same for the fetch step
local AFairyTaleIGrowingPains = QuestHelper:new("A Fairy Tale I: Growing Pains", "FAIRY_TALE_I")

function AFairyTaleIGrowingPains:setupRequirements()
  self.lostCity = QuestRequirement:new("LOST_CITY", "Lost City")
  self.natureSpirit = QuestRequirement:new("NATURE_SPIRIT", "Nature Spirit")

  self.dramenStaff = ItemRequirement:new("Dramen staff", id.Obj.DRAMEN_STAFF):setHighlightInInventory(true)
  self.secateurs = ItemRequirement:new("Secateurs", id.Obj.SECATEURS):setHighlightInInventory(true)
  self.magicSecateurs =
    ItemRequirement:new("Magic secateurs", id.Obj.FAIRY_ENCHANTED_SECATEURS):setHighlightInInventory(true):includeWorn(true)
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE):setHighlightInInventory(true)
  self.ghostspeak = ItemRequirement:new("Ghostspeak amulet", id.Obj.AMULET_OF_GHOSTSPEAK):includeWorn(true)
  self.ghostspeakWorn = ItemRequirement:new("Ghostspeak amulet", id.Obj.AMULET_OF_GHOSTSPEAK):equipped()
  self.ghostspeakCarried = ItemRequirement:new("Ghostspeak amulet", id.Obj.AMULET_OF_GHOSTSPEAK):setHighlightInInventory(true)
  self.draynorSkull = ItemRequirement:new("Draynor skull", id.Obj.FAIRY_SKULL):setHighlightInInventory(true)

  self.itemReqs = { self.dramenStaff, self.secateurs, self.spade, self.ghostspeak }

  self.inZanaris = ZoneRequirement:new(self.zanaris)
  self.inTheGrove = ZoneRequirement:new(self.shadyGrove)
  self.atTheNatureSpirit = ZoneRequirement:new(self.natureGrotto, false, "At the Nature Spirit")
  self.hasWhatHeAsksFor = natureitems.carrying(self)
  self.belowZandar = Logic.OR(ZoneRequirement:new(self.towerGround), ZoneRequirement:new(self.towerMiddle))
  self.atZandar = ZoneRequirement:new(self.towerTop)

  self.inTheArena = ZoneRequirement:new(self.tanglefootArena, false, "In the Tanglefoot's room")
  self.tanglefootIsAlive = NpcRequirement:new("The Tanglefoot is alive", { id.NPC.FAIRY_TANGLEFOOT })
  self.atTheTanglefoot = Logic.AND(self.inTheArena, self.tanglefootIsAlive)
  self.secateursOnTheFloor = Logic.AND(self.inTheArena, Logic.NOT(self.tanglefootIsAlive))

  self.queensSecateurs = ItemRequirement:new("Queen's secateurs", { id.Obj.FAIRY_QUEEN_SECATEURS, id.Obj.FAIRY_QUEEN_SECATEURS2 })
end

function AFairyTaleIGrowingPains:setupZones()
  self.zanaris = Zone:new(wp(2370, 4350, 0), wp(2495, 4490, 0))
  self.shadyGrove = Zone:new(wp(2316, 4340, 0), wp(2353, 4406, 0))
  self.towerGround = Zone:new(wp(2880, 3330, 0), wp(2898, 3342, 0))
  self.towerMiddle = Zone:new(wp(2880, 3330, 1), wp(2898, 3342, 1))
  self.towerTop = Zone:new(wp(2880, 3330, 2), wp(2898, 3342, 2))
  self.natureGrotto = standingWith(AT.natureSpirit.x, AT.natureSpirit.z, 0)
  self.tanglefootArena = standingWith(AT.tanglefoot.x, AT.tanglefoot.z, 0)

  self.gardenerPatches = {}
  for i, g in ipairs(GARDENERS) do
    self.gardenerPatches[i] = standingWith(g.x, g.z, 0)
  end
end

function AFairyTaleIGrowingPains:setupSteps()
  self.talkToMartin = NpcStep
    :new(self, "Talk to Martin the Master Gardener in Draynor Village.", id.NPC.MARTIN_THE_MASTER_FARMER, AT.martin)
    :addDialogStep("General")
    :addDialogStep("Anything I can help with?")
    :addDialogStep("Now that I think about it, you're right!")

  self.gardenerSteps, self.gardenerVisited = {}, {}
  for i, g in ipairs(GARDENERS) do
    self.gardenerSteps[i] = NpcStep:new(self, g.lead, { g.npc }, wp(g.x, g.z, 0)):addDialogStep(GARDENER_CHAT)
    self.gardenerVisited[i] =
      Logic.ONCEAND(ZoneRequirement:new(self.gardenerPatches[i], false, g.lead), DialogRequirement:new({ GARDENER_CHAT }, true, false))
  end

  self.talkToMartinAgain = NpcStep:new(self, "Talk to Martin again.", id.NPC.MARTIN_THE_MASTER_FARMER, AT.martin)
    :addDialogStep("Talk about farming problems")
  self.enterZanaris = LocStep:new(
    self,
    "Equip your Dramen Staff and enter the Lost City shed in the Lumbridge Swamp.",
    ZANARIS_SHED,
    AT.shed,
    self.dramenStaff
  )
  self.talkToTheFairyGodfather = NpcStep:new(
    self,
    "Run south (near Chaeldar, the Slayer master), talk to the Fairy Godfather about the Queen. Make sure to finish the whole dialogue.",
    FAIRY_GODFATHER,
    AT.godfather
  ):addDialogStep("Where's the Fairy Queen")
  self.talkToFairyNuff =
    NpcStep:new(self, "Run west to the bank. Talk to Fairy Nuff a few steps north of the bank.", FAIRY_NUFF, AT.fairyNuff)
  self.reachTheSlayerTower = DetailedStep:new(self, "Travel to the Dark Wizards' Tower, west of Falador.", AT.towerDoor)
  self.climbTheTower = LocStep:new(self, "Climb the spiral staircase to the top floor.", TOWER_STAIRS, AT.towerStairs)
  self.talkToZandarHorfyre = NpcStep:new(self, "Talk to Zandar Horfyre.", id.NPC.ZANDAR_HORFYRE, AT.zandar)

  self.theTower = ConditionalStep:new(self, self.reachTheSlayerTower)
  self.theTower:addStep(self.atZandar, self.talkToZandarHorfyre)
  self.theTower:addStep(self.belowZandar, self.climbTheTower)
  self.searchBehindDraynorManor = LocStep:new(
    self,
    "Run around to the back, north, of Draynor Manor within the fenced area, and search the gravestone slightly west of the Gallows to dig up a skull.",
    DRAYNOR_GRAVESTONE,
    AT.gravestone,
    self.spade
  )
  self.talkToMaligniusMortifer = NpcStep:new(
    self,
    "Take the skull to Malignius Mortifer, west of Port Sarim. The Tanglefoot at the Um ritual site will not do.",
    id.NPC.ELEMENTAL_WIZARD_BOSS,
    AT.malignius,
    self.draynorSkull
  )
    :addDialogStep("I need help with fighting a Tanglefoot")
    :addDialogStep("I was asking you about fighting a Tanglefoot")
  local quest = self

  self.fetchTheRequestedItems = DetailedStep:new(self, JOURNAL_LEAD)
  function self.fetchTheRequestedItems:refresh()
    local asked = natureitems.wanted()
    local text = #asked > 0 and (FETCH_LEAD .. " " .. table.concat(asked, ", ") .. ".") or JOURNAL_LEAD
    if quest._fetchText == text then return end

    quest._fetchText = text
    self:setText(text)

    local carrying = {}
    for _, name in ipairs(asked) do
      local obj = natureitems.objFor(name)
      if obj ~= nil then carrying[#carrying + 1] = ItemRequirement:new(name, obj):setHighlightInInventory(true) end
    end
    quest.natureItemReqs = carrying
    self.requirements = carrying

    pcall(function() UI:onStepChanged() end)
  end

  self.talkToTheNatureSpirit = NpcStep:new(self, GROTTO_READY, NATURE_SPIRIT, AT.natureSpirit)
  function self.talkToTheNatureSpirit:refresh()
    local text = GROTTO_READY
    if not quest.ghostspeakWorn:check() then text = quest.ghostspeakCarried:check() and GROTTO_EQUIP or GROTTO_FETCH end
    if quest._grottoText == text then return end

    quest._grottoText = text
    self:setText(text)

    local bring = { quest.secateurs, quest.ghostspeak }
    for _, item in ipairs(quest.natureItemReqs or {}) do
      bring[#bring + 1] = item
    end
    self.requirements = bring

    pcall(function() UI:onStepChanged() end)
  end
  self.enterTheShadyGrove = LocStep:new(self, "Enter the shady grove (dungeon icon) west of the Cosmic altar.", GROVE_MOUTH, AT.groveMouth)
  self.runThroughTheGrove = DetailedStep:new(self, "Run through the grove to the large room.", AT.groveRoom)
  self.killTanglefoot = NpcStep:new(
    self,
    "Equip your magic secateurs and kill Tanglefoot. Off-hand weaponry will work here, but will only deal as much as the secateurs would.",
    id.NPC.FAIRY_TANGLEFOOT,
    AT.tanglefoot,
    self.magicSecateurs
  )
  self.takeTheQueensSecateurs = DetailedStep:new(self, "Take the Queen's secateurs.", AT.tanglefoot, self.queensSecateurs)
  self.leaveTheGrove =
    LocStep:new(self, "Leave through the shady opening, back to Zanaris.", { id.Loc.FAIRYKIT_WALL_ENTRANCE }, AT.shadyOpening)
  self.returnToTheFairyGodfather = NpcStep:new(self, "Talk to the Fairy Godfather.", FAIRY_GODFATHER, AT.godfather)
  self.questComplete = DetailedStep:new(self, "Quest complete!")

  self.intoZanaris = ConditionalStep:new(self, self.enterZanaris)
  self.intoZanaris:addStep(self.inZanaris, self.talkToTheFairyGodfather)

  self.theMalignius = ConditionalStep:new(self, self.searchBehindDraynorManor)
  self.theMalignius:addStep(self.draynorSkull, self.talkToMaligniusMortifer)

  self.theTanglefoot = ConditionalStep:new(self, self.enterZanaris)
  self.withHerSecateurs = ConditionalStep:new(self, self.returnToTheFairyGodfather)
  self.withHerSecateurs:addStep(self.inTheGrove, self.leaveTheGrove)

  self.theTanglefoot:addStep(self.queensSecateurs, self.withHerSecateurs)
  self.theTanglefoot:addStep(self.atTheTanglefoot, self.killTanglefoot)
  self.theTanglefoot:addStep(self.secateursOnTheFloor, self.takeTheQueensSecateurs)
  self.theTanglefoot:addStep(self.inTheGrove, self.runThroughTheGrove)
  self.theTanglefoot:addStep(self.inZanaris, self.enterTheShadyGrove)

  self.hisItems = ConditionalStep:new(self, self.fetchTheRequestedItems)
  self.hisItems:addStep(self.magicSecateurs, self.theTanglefoot)
  self.hisItems:addStep(Logic.OR(self.atTheNatureSpirit, self.hasWhatHeAsksFor), self.talkToTheNatureSpirit)

  self.theGardeners = ConditionalStep:new(self, self.gardenerSteps[1])
  self.theGardeners:addStep(self.gardenerVisited[#GARDENERS], self.talkToMartinAgain)
  for i = #GARDENERS, 2, -1 do
    self.theGardeners:addStep(self.gardenerVisited[i - 1], self.gardenerSteps[i])
  end
end

function AFairyTaleIGrowingPains:tick()
  QuestHelper.tick(self)
  if self.fetchTheRequestedItems ~= nil then self.fetchTheRequestedItems:refresh() end
  if self.talkToTheNatureSpirit ~= nil then self.talkToTheNatureSpirit:refresh() end
end

function AFairyTaleIGrowingPains:getWarning()
  local at = questStage(QUEST_VAR)
  if at < TOWER_CHAPTER or at >= TOWER_CHAPTER + 10 then return nil end
  if not Player.IsAvailable() then return nil end
  local level = Player.GetCombatLevel()
  if level == nil or level >= SAFE_FROM_DARK_WIZARDS then return nil end
  return "Beware the dark wizards, and close the door behind you at the top of the tower then proceed with Zandar's dialogue."
end

function AFairyTaleIGrowingPains:loadSteps()
  local steps = {}
  steps[0] = self.talkToMartin
  steps[10] = self.theGardeners
  steps[20] = self.intoZanaris
  steps[30] = self.talkToFairyNuff
  steps[40] = self.theTower
  steps[50] = self.theMalignius
  steps[60] = self.hisItems
  steps[70] = self.theTanglefoot
  steps[80] = self.withHerSecateurs
  steps[90] = self.questComplete
  return steps
end

function AFairyTaleIGrowingPains:getRequiredItems() return self.itemReqs end
function AFairyTaleIGrowingPains:getQuestRequirements() return { self.lostCity, self.natureSpirit } end

function AFairyTaleIGrowingPains:getSections()
  local s = self
  return {
    Section:new("G.A.G.", {
      s.talkToMartin,
      s.gardenerSteps[1],
      s.gardenerSteps[2],
      s.gardenerSteps[3],
      s.gardenerSteps[4],
      s.gardenerSteps[5],
      s.talkToMartinAgain,
    }),
    Section:new("Trouble in Zanaris", {
      s.enterZanaris,
      s.talkToTheFairyGodfather,
      s.talkToFairyNuff,
    }, { s.dramenStaff }),
    Section:new("Finding a cure", {
      s.reachTheSlayerTower,
      s.climbTheTower,
      s.talkToZandarHorfyre,
      s.searchBehindDraynorManor,
      s.talkToMaligniusMortifer,
    }, { s.spade }),
    Section:new("Magic secateurs", {
      s.fetchTheRequestedItems,
      s.talkToTheNatureSpirit,
    }, { s.secateurs, s.ghostspeak }),
    Section:new("The final fight", {
      s.enterTheShadyGrove,
      s.runThroughTheGrove,
      s.killTanglefoot,
      s.takeTheQueensSecateurs,
      s.leaveTheGrove,
      s.returnToTheFairyGodfather,
      s.questComplete,
    }, { s.dramenStaff, s.magicSecateurs }),
  }
end

function AFairyTaleIGrowingPains:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.FARMING, 3500),
    Reward:experience(SkillType.ATTACK, 2000),
    Reward:experience(SkillType.MAGIC, 1000),
    Reward:item("Magic secateurs", 1, id.Obj.FAIRY_ENCHANTED_SECATEURS),
  }
end

---@return Requirement[]
function AFairyTaleIGrowingPains:getRecommendedItems()
  return {
    ItemRequirement:new("Varrock teleport", id.Obj.POH_TABLET_VARROCKTELEPORT),
    ItemRequirement:new("Falador teleport", id.Obj.POH_TABLET_FALADORTELEPORT),
    ItemRequirement:new("Lumbridge teleport", id.Obj.POH_TABLET_LUMBRIDGETELEPORT),
    Requirement:new("Teleport to Morytania"),
    Requirement:new("Food"):setGearPreference("food"),
  }
end


return AFairyTaleIGrowingPains
