local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Req = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local ZoneRequirement = require("src/requirements/zone")

local C = CoordGrid.new

---@class VisionsOfHavenhythe : QuestHelper
local VisionsOfHavenhythe = QuestHelper:new("Visions of Havenhythe", "QUEST_WENDLE_CONNECTIONS")

function VisionsOfHavenhythe:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.dragonfireMead = ItemRequirement:new("Dragonfire Mead", id.Obj.QUEST_WENDLE_CONNECTIONS_MEAD)
  self.limestoneOrBrickReq = ItemRequirement:new("Limestone", { id.Obj.LIMESTONE, id.Obj.LIMESTONEBRICK }, 10)
  self.limestoneReq = ItemRequirement:new("Limestone", id.Obj.LIMESTONE, 10)
  self.limestoneBrickReq = ItemRequirement:new("Limestone brick", id.Obj.LIMESTONEBRICK, 10)

  self.craftingReq = SkillRequirement:new(SkillType.CRAFTING, 12, true)

  self.lighthouseZoneReq = ZoneRequirement:new(self.level1Lighthouse)

  self.itemReqs = {}
end

function VisionsOfHavenhythe:setupZones()
  self.upstairsRust = Coords.Zone:new(C(1, 47, 51, 29, 0), C(1, 47, 50, 45, 55))
  self.wendlewick = Coords.Zone:new(C(0, 52, 23, 32, 20), C(0, 55, 24, 0, 47))
  self.level1Lighthouse = Coords.Zone:new(C(1, 53, 23, 59, 22), C(1, 54, 23, 6, 38))
end

function VisionsOfHavenhythe:setupSteps()
  self.step0 =
    NpcStep
      :new(self, "Speak to the bartender at the Rusty Anchor tavern in Port Sarim.", id.NPC.RUSTYANCHOR_BARTENDER, C(0, 47, 50, 37, 57))
      :addDialogStep("Visions of Havenhythe")
  self.step3 = DetailedStep:new(self, "Continue the conversation with the bartender.")
  self.step6 = DetailedStep:new(self, "Drink the Dragonfire Mead and watch the cutscene afterwards.")
    :addItemRequirements(self.dragonfireMead:setHighlightInInventory())

  do
    local default = self.step0:copy()
    local cond = ConditionalStep:new(self, default, "Go downstairs and speak to the bartender again.")

    cond:addStep(ZoneRequirement:new(self.upstairsRust), LocStep:new(self, "Go downstairs.", id.Loc.PORT_SARIM_RUSTY_ANCHOR_DOOR))
    self.step9 = cond
  end

  self.step12 =
    NpcStep:new(self, "Speak to Sullivan near the entrance of the tavern.", id.NPC.QUEST_WENDLE_CONNECTIONS_SULLIVAN_PORT_SARIM_MULTI)
  self.step15 =
    NpcStep:new(self, "Speak to Captain Lorris and convince him to sail to Havenhythe.", id.NPC.CAPTAIN_LORRIS, C(0, 47, 50, 20, 21))
  do
    local default =
      self.step15:copy():setText("Continue the conversation with Captain Lorris to leave towards Havenhythe."):addDialogStep("I'm ready")
    local cond = ConditionalStep:new(self, default, "Let Captain Lorris take you to Havenhythe and speak to Old Man Jocko on the dock.")
    cond:addStep(
      ZoneRequirement:new(self.wendlewick),
      NpcStep:new(self, "Talk to Old Man Jocko on the dock.", id.NPC.WENDLE_FISHERMAN_OLD, C(0, 53, 23, 16, 59))
        :addDialogStep("Talk about 'Visions of Havenhythe'")
    )
    self.step18 = cond
  end

  self.step21 = NpcStep:new(self, "Head towards the centra and speak to Adam.", id.NPC.WENDLE_LEADER_CARPENTER, C(0, 54, 24, 26, 37))
    :addDialogStep("What do we do now")
  self.step24 = NpcStep:new(
    self,
    "Head south towards the Shrine of Inanna and talk to Shrine Tender Joanna.",
    id.NPC.WENDLE_PRIESTESS,
    C(0, 55, 22, 25, 17)
  )
  self.step27 = LocStep:new(self, "Pray at the altar of Inanna.", id.Loc.WENDLE_ALTAR, C(0, 55, 22, 23, 15))
  self.step30 = self.step24:copy():setText("Return to Joanna and speak with her.")
  self.step33 = self.step21:copy():setText("Return to Adam and speak with him."):setDialogSteps({})
  self.step36 = NpcStep:new(self, "Speak to Zeke, in the building east of the well.", id.NPC.WENDLE_LEADER_HUNTER, C(0, 54, 25, 40, 29))

  do
    local default = NpcStep:new(
      self,
      "Head west and kill 10 juvenile boulder crab, picking up the limestone they drop.",
      { id.NPC.QUEST_WENDLE_CONNECTIONS_SANDCRAB_MULTI, id.NPC.SANDCRAB_SMALL },
      C(0, 53, 24, 29, 27)
    )
      :setAllowMultipleHighlights(false)
      :addItemRequirements(self.limestoneOrBrickReq)

    self.boulderStep = default

    local cond = ConditionalStep:new(self, default)

    local adamConvert = NpcStep:new(
      self,
      "Go to Adam to get him to convert the 10 limestone into limestone bricks.",
      id.NPC.WENDLE_LEADER_CARPENTER,
      C(0, 54, 24, 26, 37)
    )

    local limestoneCond = ConditionalStep:new(
      self,
      adamConvert,
      "Convert the limestone into limestone bricks (Adam can do this for you) and hand them to Zeke."
    )

    -- TODO: fix the item req: we actually want limestone brick but need limestone highlighted
    local craft = DetailedStep:new(self, "Convert the limestone into limestone brick.", nil, self.limestoneReq:setHighlightInInventory())

    limestoneCond:addStep(self.craftingReq, craft)
    self.limestoneStep = limestoneCond

    local backToZeke =
      NpcStep:new(self, "Go back to Zeke and hand in the limestone bricks.", id.NPC.WENDLE_LEADER_HUNTER, C(0, 54, 25, 40, 29))
    backToZeke:addSubSteps(adamConvert, craft)
    cond:addStep(self.limestoneBrickReq, backToZeke)

    cond:addStep(self.limestoneOrBrickReq, limestoneCond)

    self.backToZekeStep = backToZeke
    self.step39 = cond
  end

  do
    local default = LocStep:new(self, "Go up the ladders in the lighthouse.", id.Loc.WENDLE_LIGHTHOUSE_STAIRS_UP, C(0, 53, 23, 59, 22))
    local cond = ConditionalStep:new(self, default, "Go up the lighthouse and speak to Esther.")

    cond:addStep(self.lighthouseZoneReq, NpcStep:new(self, "Speak to Esther.", id.NPC.WENDLE_LEADER_HERBALIST))
    self.step42 = cond
  end

  do
    local default = LocStep:new(self, "Build the lodestone.", id.Loc.WENDLE_LODESTONE_HOTSPOT, C(0, 54, 23, 5, 48))
      :addItemRequirements(self.limestoneBrickReq)
    local cond = ConditionalStep:new(self, default, "Go down and build the lodestone north of the lighthouse.")

    local goDown = LocStep:new(self, "Go down the stairs.", id.Loc.WENDLE_LIGHTHOUSE_STAIRS_DOWN)
    cond:addStep(self.lighthouseZoneReq, goDown)

    self.step45 = cond
  end
  self.step48 = Step:new(self, "Watch the cutscene.")
end

function VisionsOfHavenhythe:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[3] = self.step3
  steps[6] = self.step6
  steps[9] = self.step9
  steps[12] = self.step12
  steps[15] = self.step15
  steps[18] = self.step18
  steps[21] = self.step21
  steps[24] = self.step24
  steps[27] = self.step27
  steps[30] = self.step30
  steps[33] = self.step33
  steps[36] = self.step36
  steps[39] = self.step39
  steps[42] = self.step42
  steps[45] = self.step45
  steps[48] = self.step48

  return steps
end

function VisionsOfHavenhythe:getCombatRequirements()
  return {
    Req:new("10 juvenile boulder crabs (level 1)"),
  }
end

function VisionsOfHavenhythe:getRequiredItems() return self.itemReqs end

function VisionsOfHavenhythe:getSections()
  return {
    Section:new("Setting sail", { self.step0, self.step3, self.step6, self.step9, self.step12, self.step15 }),
    Section:new("Call of the great wolf", { self.step18, self.step21, self.step24, self.step27, self.step30, self.step33 }),
    Section:new(
      "Building along the coast",
      { self.step36, self.boulderStep, self.limestoneStep, self.backToZekeStep, self.step42, self.step45, self.step48 }
    ),
  }
end

function VisionsOfHavenhythe:getRewards()
  return {
    Reward.questPoints(1),
    Reward.unlock("Wendlewick lodestone"),
  }
end

return VisionsOfHavenhythe
