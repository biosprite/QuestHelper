local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

---@class BuyersAndCellars: QuestHelper
local BuyersAndCellars = QuestHelper:new("Buyers and Cellars", "BUYERS_AND_CELLARS")

function BuyersAndCellars:setupRequirements()
  local logs = ItemRequirement:category("Logs (can be obtained during quest)", id.Category.LOGS)
  self.logsReq = logs:setHighlightInInventory()
  self.itemReqs = { logs }

  self.fireBurningReq = LocRequirement:new("Logs burning next to window", {
    id.Loc.BONFIRE_LOGS,
    id.Loc.BONFIRE_ACHEY,
    id.Loc.BONFIRE_OAK,
    id.Loc.BONFIRE_WILLOW,
    id.Loc.BONFIRE_TEAK,
    id.Loc.BONFIRE_ARCTIC_PINE,
    id.Loc.BONFIRE_MAPLE,
    id.Loc.BONFIRE_MAHOGANY,
    id.Loc.BONFIRE_EUCALYPTUS,
    id.Loc.BONFIRE_YEW,
    id.Loc.BONFIRE_MAGIC,
    id.Loc.BONFIRE_BLISTERWOOD,
    id.Loc.BONFIRE_BLUE,
    id.Loc.BONFIRE_GREEN,
    id.Loc.BONFIRE_RED,
    id.Loc.BONFIRE_PURPLE,
    id.Loc.BONFIRE_WHITE,
  }):addCoords({
    CoordGrid.new(0, 50, 49, 9, 16),
    CoordGrid.new(0, 50, 49, 11, 14),
    CoordGrid.new(0, 50, 49, 11, 12),
    CoordGrid.new(0, 50, 49, 2, 14),
    CoordGrid.new(0, 50, 49, 2, 12),
  })

  local thieving = SkillRequirement:new(SkillType.THIEVING, 5)
  self.skillReqs = { thieving }
end

function BuyersAndCellars:setupZones()
  self.thievesGuild = Coords.Zone:new(CoordGrid.new(0, 72, 92, 51, 2), CoordGrid.new(0, 72, 92, 62, 18))
  self.robinLumbrige = CoordGrid.new(0, 50, 50, 12, 8)
  self.southLumbridgeCastle = Coords.Zone:new(CoordGrid.new(0, 50, 50, 1, 2), CoordGrid.new(0, 50, 50, 26, 20))
  self.urhneyHouse = Coords.Zone:new(CoordGrid.new(0, 50, 49, 11, 16), CoordGrid.new(0, 50, 49, 3, 11))
  self.urhneyCoord = CoordGrid.new(0, 50, 49, 6, 13)

  self.thievesEntrance = CoordGrid.new(0, 50, 51, 23, 4)
  self.thievesExit = CoordGrid.new(0, 72, 92, 56, 2)
end

function BuyersAndCellars:setupSteps()
  local darren = { id.NPC.THIGUI_GUILDMASTER }
  local robin = { id.NPC.THIGUI_ROBIN_MULTI }
  local urhney = { id.NPC.FATHER_URHNEY }

  do
    local default = LocStep:new(
      self,
      "Go to the Thieves' Guild north of the house with a furnace in Lumbridge",
      id.Loc.THIGUI_TRAPDOOR,
      self.thievesEntrance
    )

    local cond = ConditionalStep:new(self, default, "Go to the Thieves' Guild and talk to Darren Lightfinger.")

    local speakDarren = NpcStep:new(self, "Talk to Guildmaster Darren Lightfinger.", darren)
    speakDarren:addDialogStep("What are you doing down here"):addDialogStep("And what is it you need done")
    cond:addStep(NPCRequirement:new("Darren Lightfinger", darren), speakDarren)

    self.startStep = cond
  end

  -- This quest only has 1 more variable state, basically: 'has started quest'
  -- The main steps in this quest are separated by THIGUI_HUMBLE
  do
    local default = Step:new(self, "Continue the conversation with Darren")

    local cond = ConditionalStep:new(self, default)
    local acceptTask = NpcStep:new(self, "Accept Darren's first assignment.", darren)
    cond:addStep(VarRequirement:new("THIGUI_HUMBLE", 0, "<="), acceptTask)

    local continueTalkDarren = NpcStep:new(self, "Continue the conversation and listen to Darren's first thieving test.", darren)
    cond:addStep(VarRequirement:new("THIGUI_HUMBLE", 1, "<="), continueTalkDarren)
    self.acceptTask = continueTalkDarren
    self.mainCond = cond
    --continueTalkDarren:addSubSteps(acceptTask)

    local continueTalk = NpcStep:new(self, "Continue the conversation and listen to Darren's first thieving test.", darren)
      :addDialogStep("Let's get down to business")

    cond:addStep(VarRequirement:new("THIGUI_HUMBLE", 5, "<="), continueTalk)

    -- gtr = go to robin
    local gtrDefault = LocStep:new(self, "Exit the Thieves' Guild", id.Loc.THIGUI_LADDER, self.thievesExit)
    local gtrCond = ConditionalStep:new(self, gtrDefault, "Go to Chief Thief Robin, south of the Lumbridge castle")

    gtrCond:addStep(
      Logic.AND(NPCRequirement:new("Chief Thief Robin", robin), ZoneRequirement:new(self.southLumbridgeCastle)),
      NpcStep:new(self, "Talk to Chief Thief Robin.", robin):addDialogStep("Go ahead")
    )

    gtrCond:addStep(
      ZoneRequirement:new(self.thievesGuild, true),
      NpcStep:new(self, "Head south of the Lumbridge castle, within the walls.", robin):addHighlightZones(self.southLumbridgeCastle)
    )
    self.goToRobin = gtrCond

    cond:addStep(VarRequirement:new("THIGUI_HUMBLE", 7, "<="), self.goToRobin)

    local urhneyDefault = DetailedStep:new(self, "Go south to Father Urhney in Lumbridge swamp.", self.urhneyCoord)
    local urhneyCond = ConditionalStep:new(self, urhneyDefault, "Talk to Father Urhney in his house south of Lumbridge swamp")

    urhneyCond:addStep(
      ZoneRequirement:new(self.urhneyHouse),
      NpcStep:new(self, "Talk to Father Urhney", urhney):addDialogStep("Nice chalice"):addDialogStep("Can I have a look at it")
    )

    cond:addStep(VarRequirement:new("THIGUI_HUMBLE", 10, "<="), urhneyCond)
    self.talkToUrhney = urhneyCond

    local windowCoord = CoordGrid.new(0, 50, 49, 9, 16)
    local fireDefault = DetailedStep:new(self, "Stand in front of a window of Urhney's house.", windowCoord)
    local fireCond = ConditionalStep:new(self, fireDefault, "Light a fire in front of one of the windows of Father Urhney's house")

    local openChalice = DetailedStep:new(self, "Open the Chalice case.", CoordGrid.new(0, 50, 49, 3, 15))
    self.openChalice = openChalice
    fireCond:addStep(ItemRequirement:new("Complex Key", id.Obj.THIGUI_CHALICE_KEY), openChalice)

    local lightFire = DetailedStep:new(self, "Light a fire in front of a window of Urhney's house.", windowCoord, self.logsReq)
    fireCond:addStep(Logic.AND(self.logsReq, ZoneRequirement:new(Coords.Zone:new(windowCoord))), lightFire)
    self.lightFire = lightFire

    local pickpocket = NpcStep:new(self, "RIGHT-CLICK Pickpocket Father Urhney.", urhney)
    fireCond:addStep(DialogRequirement:new("Ha, now's my chance to pick"), pickpocket)
    self.pickpocket = pickpocket

    local talkWhileFire =
      NpcStep:new(self, "Talk to Father Urhney while the fire burns.", urhney):addDialogStep("Nice chalice"):addDialogStep("Fire")
    fireCond:addStep(self.fireBurningReq, talkWhileFire)
    self.talkWhileFire = talkWhileFire

    local chopLogs = DetailedStep:new(self, "Chop a nearby tree for some logs.", CoordGrid.new(0, 50, 49, 14, 13))
    fireCond:addStep(Logic.NOT(self.logsReq), chopLogs)
    lightFire:addSubSteps(chopLogs)

    cond:addStep(VarRequirement:new("THIGUI_HUMBLE", 22, "<="), fireCond)

    local deliverDefault = LocStep:new(self, "Return to the Thieves' Guild.", id.Loc.THIGUI_TRAPDOOR)
    local deliverCond = ConditionalStep:new(self, deliverDefault, "Deliver the chalice back to Darren in the Thieves' Guild.")

    deliverCond:addStep(
      ZoneRequirement:new(self.thievesGuild),
      NpcStep:new(self, "Talk to Darren.", darren):addDialogStep("I'd like to talk about the caper")
    )
    self.deliver = deliverCond

    cond:addStep(VarRequirement:new("THIGUI_HUMBLE", 25, "<="), deliverCond)
  end
end

function BuyersAndCellars:getSections()
  return {
    Section:new("Getting started", { self.startStep, self.acceptTask }),
    Section:new(
      "Stealing the chalice",
      { self.goToRobin, self.talkToUrhney, self.lightFire, self.talkWhileFire, self.pickpocket, self.openChalice },
      self.logsReq
    ),
    Section:new("Handing in", { self.deliver }),
  }
end

function BuyersAndCellars:loadSteps()
  local steps = {}

  steps[0] = self.startStep
  steps[5] = self.mainCond
  return steps
end

function BuyersAndCellars:getRequiredItems() return self.itemReqs end
function BuyersAndCellars:getSkillRequirements() return self.skillReqs end
function BuyersAndCellars:getRewards()
  return {
    Reward:experience(SkillType.THIEVING, 500),
    Reward:new("Access to the Thieves' guild and collect Hanky points"),
  }
end

return BuyersAndCellars
