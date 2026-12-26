local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Section = require("src/section")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

---@class LetThemEatPie: QuestHelper
local LetThemEatPie = QuestHelper:new("Let Them Eat Pie", "LET_THEM_EAT_PIE")

function LetThemEatPie:setupRequirements()
  self.potatoReq = ItemRequirement:new("Raw potato (obtainable during quest)", id.Obj.POTATO)
  self.crayfishReq = ItemRequirement:new("Raw crayfish (obtainable during quest)", id.Obj.RAW_CRAYFISH)
  self.wheatReq = ItemRequirement:new("Wheat (obtainable during quest)", id.Obj.GRAIN)
  self.baitReq = ItemRequirement:new("Fishing bait (obtainable during quest)", id.Obj.FISHING_BAIT)

  self.maggotyFlourReq = ItemRequirement:new("Maggoty Flour", id.Obj.LTEP_MAGGOTY_FLOUR)
  self.expensiveSpicecReq = ItemRequirement:new("Expensive Spices", id.Obj.LTEP_SPICES)
  self.mouthWateringPieReq = ItemRequirement:new("Mouth-watering pie", id.Obj.LTEP_TERRIBLE_PIE_SPICED)
  self.maggotyPieShellReq = ItemRequirement:new("Maggoty pie shell", id.Obj.LTEP_MAGGOTY_PIE_SHELL)
  self.mankyCrayReq = ItemRequirement:new("Manky crayfish", id.Obj.LTEP_MANKY_CRAYFISH)
  self.stinkingPotatoReq = ItemRequirement:new("StinkingPotato", id.Obj.LTEP_STINKING_POTATO)
  self.terriblePieUncookedReq = ItemRequirement:new("Terrible pie (uncooked)", id.Obj.LTEP_TERRIBLE_PIE_UNCOOKED)
  self.terriblePieReq = ItemRequirement:new("Terrible pie (cooked)", id.Obj.LTEP_TERRIBLE_PIE_COOKED)
  self.sealReq = ItemRequirement:new("Seal", id.Obj.LTEP_SEAL)
  self.letterReq = ItemRequirement:new("Forged letter", id.Obj.LTEP_LETTER)

  self.millTopReq = ZoneRequirement:new(self.millTop)
  self.millBottomReq = ZoneRequirement:new(self.millBottom)
  self.pubTopReq = ZoneRequirement:new(self.pubTop)
end

function LetThemEatPie:setupZones()
  self.millBottom = Coords.Zone:new(CoordGrid.new(0, 45, 53, 10, 38), CoordGrid.new(0, 45, 53, 16, 30))
  self.millTop = Coords.Zone:new(CoordGrid.new(1, 45, 53, 10, 38), CoordGrid.new(1, 45, 53, 16, 30))
  self.snowyArea = Coords.Zone:new(CoordGrid.new(0, 44, 54, 53, 16), CoordGrid.new(0, 45, 54, 0, 33))
  self.pubTop = Coords.Zone:new(CoordGrid.new(1, 45, 53, 11, 47), CoordGrid.new(1, 45, 53, 20, 56))

  self.cutsceneZone1 = Coords.Zone:new(CoordGrid.new(1, 200, 0, 0, 0), CoordGrid.new(1, 400, 400, 0, 0))
  self.cutsceneZone2 = Coords.Zone:new(CoordGrid.new(0, 200, 0, 0, 0), CoordGrid.new(0, 400, 400, 0, 0))

  self.pierreCoord = CoordGrid.new(0, 45, 53, 2, 31)
  self.nailsCoord = CoordGrid.new(0, 45, 53, 1, 52)
end

function LetThemEatPie:setupSteps()
  local nails = id.NPC.LTEP_NAILS
  local pierre = id.NPC.LTEP_PIERRE
  local rolo = id.NPC.LTEP_ROLO

  --shared step
  local talkToNails = NpcStep:new(self, "Talk to Nails Newton.", nails, self.nailsCoord)
  self.talkToNails = talkToNails

  local start = NpcStep:new(self, "Speak to Nails Newton in Taverly to start the quest.", nails, self.nailsCoord)
    :addDialogStep("Accept Quest")
  self.startStep = start

  local continueConversation = NpcStep:new(self, "Continue the conversation.", nails, self.nailsCoord):addDialogStep("What do you need")
  self.continueConversation = continueConversation
  start:addSubSteps(continueConversation)

  do
    local goTopMill = DetailedStep:new(
      self,
      "Go to the watermill north-east of the bank, south of the pub and climb the stairs.",
      CoordGrid.new(0, 45, 53, 10, 35)
    )
    self.goTopmill = goTopMill
    local cond = ConditionalStep:new(self, goTopMill, "Make maggoty flour")

    local getPieShell = talkToNails:copy()
    cond:addStep(self.maggotyFlourReq, getPieShell)
    self.getPieShell = getPieShell

    -- bottom but no flour available
    local climbStairs = DetailedStep:new(self, "Climb the stairs."):addTileMarkers(CoordGrid.new(0, 45, 53, 10, 35))
    cond:addStep(
      Logic.AND(
        self.millBottomReq,
        self.baitReq,
        self.wheatReq,
        VarRequirement:new("OMGE_MILL_FLOUR_VALUE", 0, "=="),
        VarRequirement:new("OMGE_MILL_HOPPER_FULL", 0, "==")
      ),
      climbStairs
    )
    goTopMill:addSubSteps(climbStairs)

    -- no flour available, hopper not full
    local hopper = DetailedStep:new(self, "Investigate the hopper.", CoordGrid.new(1, 45, 53, 13, 34))
    cond:addStep(
      Logic.AND(
        self.millTopReq,
        self.baitReq,
        self.wheatReq,
        VarRequirement:new("OMGE_MILL_FLOUR_VALUE", 0, "=="),
        VarRequirement:new("OMGE_MILL_HOPPER_FULL", 0, "==")
      ),
      hopper
    )
    self.investigateHopper = hopper

    -- hopper is full, not yet controlled
    local controls = DetailedStep:new(self, "Operate the controls.", CoordGrid.new(1, 45, 53, 14, 33))
    cond:addStep(
      Logic.AND(self.millTopReq, VarRequirement:new("OMGE_MILL_FLOUR_VALUE", 0, "=="), VarRequirement:new("OMGE_MILL_HOPPER_FULL", 1, "==")),
      controls
    )
    self.operateControls = controls

    -- flour available but still up
    local goDown = DetailedStep:new(self, "Go down the stairs.", CoordGrid.new(1, 45, 53, 10, 34))
    cond:addStep(Logic.AND(self.millTopReq, VarRequirement:new("OMGE_MILL_FLOUR_VALUE", 0, ">")), goDown)

    -- flour available and down
    local collect = DetailedStep:new(self, "Collect the flour from the bin", CoordGrid.new(0, 45, 53, 14, 32))
    cond:addStep(Logic.AND(self.millBottomReq, VarRequirement:new("OMGE_MILL_FLOUR_VALUE", 0, ">")), collect)
    collect:addSubSteps(goDown)
    self.collectFlour = collect

    -- fallbacks to get the bait
    -- TOOD: weird ordering, is this desired?
    local getBait = DetailedStep:new(
      self,
      "Go south-east across the bridge and take some fishing bait from the ground.",
      CoordGrid.new(0, 45, 53, 27, 20)
    )
    cond:addStep(Logic.NOT(self.baitReq), getBait)
    self.getBait = getBait

    local getWheat = DetailedStep:new(self, "Go south and pick some wheat", CoordGrid.new(0, 45, 53, 16, 9))
    cond:addStep(Logic.NOT(self.wheatReq), getWheat)
    self.getWheat = getWheat

    self.maggotyPieShell = cond
  end

  do
    local getFish = DetailedStep:new(self, "Catch a raw crayfish in the lake north-east.", CoordGrid.new(0, 45, 54, 21, 13))
    self.getFish = getFish

    local cond = ConditionalStep:new(self, getFish)
    self.makeFish = cond

    local goToFlax = DetailedStep:new(self, "Go to the flax field and watch the cutscene.", CoordGrid.new(0, 45, 54, 8, 17))
    self.goToFlax = goToFlax

    cond:addStep(self.crayfishReq, goToFlax)

    local finishFish = talkToNails:copy()
    cond:addStep(self.mankyCrayReq, finishFish)
    self.finishFish = finishFish
  end

  do
    local default = Step:new(self, "Make the filling")
    local cond = ConditionalStep:new(self, default)
    self.makePie = cond

    -- Stinky potato making
    local inspectHole = DetailedStep:new(self, "Inspect a hole with a raw potato in the backpack.", CoordGrid.new(0, 44, 54, 53, 19))
    self.inspectHole = inspectHole
    local getStinkingPotato = ConditionalStep:new(self, inspectHole)

    local getPotato = NpcStep:new(
      self,
      "Trade with Head Farmer Jones, at the farm south of Falador, to receive a raw potato.",
      id.NPC.OMGE_SKILL_MASTER_FARMING,
      CoordGrid.new(0, 47, 51, 42, 40)
    )
    self.getPotato = getPotato
    getStinkingPotato:addStep(Logic.NOT(self.potatoReq), getPotato)

    local goSnowyArea = DetailedStep:new(self, "Go to the snowy hunter area north-west", CoordGrid.new(0, 44, 54, 52, 19))
    getStinkingPotato:addStep(Logic.NOT(ZoneRequirement:new(self.snowyArea)), goSnowyArea)
    self.goSnowyArea = goSnowyArea

    cond:addStep(Logic.NOT(self.stinkingPotatoReq), getStinkingPotato)

    -- Terrible pie (uncooked)
    local combine = DetailedStep:new(self, "Use the stinking potato on the maggoty pie shell.")
      :addRequirements({ self.stinkingPotatoReq:setHighlightInInventory(), self.maggotyPieShellReq:setHighlightInInventory() })
    self.makeTerriblePie = combine
    cond:addStep(Logic.NOT(self.terriblePieUncookedReq), combine)
  end

  local cookPie = DetailedStep:new(self, "Go to the oven next to the pub and cook the pie.", CoordGrid.new(0, 45, 53, 17, 48))
  self.cookPie = cookPie

  self.talkAgain = self.talkToNails:copy()

  do
    local pickpocketPierre = NpcStep:new(self, "Pickpocket Foppish Pierre to the south.", pierre, self.pierreCoord)
    self.pickpocketPierre = pickpocketPierre
    local cond = ConditionalStep:new(self, pickpocketPierre)
    self.spicePie = cond

    local spicePie = DetailedStep:new(self, "Use the expensive spices on the pie.")
      :addRequirements({ self.expensiveSpicecReq:setHighlightInInventory(), self.terriblePieReq:setHighlightInInventory() })
    cond:addStep(self.expensiveSpicecReq, spicePie)
    self.useSpicesOnPie = spicePie
  end

  do
    local talkToRolo = NpcStep:new(self, "Talk to Rolo the Stout.", rolo, CoordGrid.new(1, 45, 53, 16, 51))
      :addDialogStep("Squishy")
      :addDialogStep("I think I've had enough")
    self.talkToRolo = talkToRolo
    local cond = ConditionalStep:new(self, talkToRolo)
    self.poisonRolo = cond

    --TODO: improve cutscene/instance detection
    --so for now it jumps back to this step, leading us to putting the dialogue on here.
    local goUpInPub =
      LocStep
        :new(self, "Climb up the stairs in the Pick and Lute tavern.", id.Loc.OMGE_TAVERLY_TAVERN_STAIRS, CoordGrid.new(0, 45, 53, 8, 52))
        :addDialogStep("I think I've had enough")
    self.goUpInPub = goUpInPub

    cond:addStep(
      Logic.NOT(Logic.OR(self.pubTopReq, ZoneRequirement:new(self.cutsceneZone1), ZoneRequirement:new(self.cutsceneZone2))),
      goUpInPub
    )
  end

  do
    local goUpInPub = self.goUpInPub:copy()
    self.goUpToSteal = goUpInPub
    local cond = ConditionalStep:new(self, goUpInPub)
    self.stealSeal = cond

    local deliverSeal = NpcStep:new(self, "Deliver the seal to Nails", nails, self.nailsCoord)
    local deliverCond = ConditionalStep:new(self, deliverSeal, "Deliver the seal to Nails")
    self.deliverSeal = deliverCond

    deliverCond:addStep(
      self.pubTopReq,
      LocStep:new(self, "Go down the stairs.", id.Loc.OMGE_TAVERLY_TAVERN_STAIRS_TOP_EDGE, CoordGrid.new(1, 45, 53, 11, 50))
    )
    cond:addStep(self.sealReq, deliverCond)

    local steal = LocStep:new(self, "Open the chest and steal the seal.", id.Loc.LTEP_CHEST_CLOSED, CoordGrid.new(1, 45, 53, 15, 51))
    self.stealChest = steal
    cond:addStep(self.pubTopReq, steal)
  end

  do
    local deliverToPierre = NpcStep:new(self, "Deliver the forged letter to Foppish Pierre, south of Nails.", pierre, self.pierreCoord)
    self.deliverPierre = deliverToPierre

    local cond = ConditionalStep:new(self, deliverToPierre)
    self.deliverPierreCond = cond

    local talk = self.talkToNails:copy()
    cond:addStep(Logic.NOT(self.letterReq), talk)
    deliverToPierre:addSubSteps(talk)
  end

  self.finish = talkToNails:copy()
end

function LetThemEatPie:loadSteps()
  local steps = {}
  steps[0] = self.startStep

  steps[5] = self.continueConversation
  steps[6] = self.maggotyPieShell

  steps[9] = self.makeFish
  steps[10] = self.makePie
  steps[12] = self.cookPie

  steps[13] = self.talkAgain
  steps[15] = self.spicePie
  steps[20] = self.poisonRolo
  steps[25] = self.stealSeal
  steps[30] = self.deliverPierreCond
  steps[35] = self.finish
  return steps
end

function LetThemEatPie:getSections()
  return {
    Section:new("Starting up", { self.startStep }),
    Section:new(
      "The pie shell",
      { self.getBait, self.getWheat, self.goTopmill, self.investigateHopper, self.operateControls, self.collectFlour, self.getPieShell }
    ),
    Section:new("The filling", {
      self.getFish,
      self.goToFlax,
      self.finishFish,
      self.getPotato,
      self.goSnowyArea,
      self.inspectHole,
      self.makeTerriblePie,
      self.cookPie,
      self.talkAgain,
    }),
    Section:new("Attentive serving", {
      self.pickpocketPierre,
      self.useSpicesOnPie,
      self.goUpInPub,
      self.talkToRolo,
      self.goUpToSteal,
      self.stealChest,
      self.deliverSeal,
      self.deliverPierre,
      self.finish,
    }),
  }
end

function LetThemEatPie:getRequiredItems()
  return {
    self.potatoReq,
    self.crayfishReq,
    self.wheatReq,
    self.baitReq,
  }
end

return LetThemEatPie
