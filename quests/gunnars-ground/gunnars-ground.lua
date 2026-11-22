local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local FreeInvReq = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Step = require("src/steps/step")

local C = CoordGrid.new

---@class GunnarsGround: QuestHelper
local GunnarsGround = QuestHelper:new("Gunnar's Ground", "GUNNARS_GROUND")

function GunnarsGround:setupRequirements()
  self.craftingReq = SkillRequirement:new(SkillType.CRAFTING, 5)
  self.skullSceptre = ItemRequirement:new("Skull sceptre", id.Obj.SOS_SKULL_SCEPTRE)
  self.lovePoemReq = ItemRequirement:new("Love poem", id.Obj.ROMCOM_LOVE_POEM)
  self.finishedPoemReq = ItemRequirement:new("Love poem", id.Obj.ROMCOM_POEM)
  self.goldRing = ItemRequirement:new("Jeffery's gold ring", id.Obj.ROMCOM_QUEST_RING)
  self.engravedRing = ItemRequirement:new("Engraved ring", id.Obj.ROMCOM_ENGRAVED_RING)
  self.oneFreeInvReq = FreeInvReq:new(1)
  self.itemReqs = {}
end

function GunnarsGround:setupZones() end

function GunnarsGround:setupSteps()
  local dororan = id.NPC.ROMCOM_DORORAN_VILLAGE_MULTI
  local dororanLoc = C(0, 48, 53, 26, 30)
  local gudrun = id.NPC.ROMCOM_GUDRUN_VILLAGE_MULTI
  local gudrunLoc = C(0, 48, 53, 10, 22)

  self.step0 = NpcStep:new(self, "Speak to Dororan, the dwarf just outside the barbarian village.", dororan, dororanLoc)
    :addDialogStep("learn to fly", "Yes", "Angina", "Get to the point", "There must be something you can do")
  self.step5 = NpcStep:new(self, "Continue the dialogue until you receive a scroll.", dororan, dororanLoc, self.oneFreeInvReq)

  do
    local txt = "Go to Edgeville and speak to Jeffery near the furnace."
    local default = NpcStep:new(self, txt, id.NPC.ATVAR_SMITHY_MULTI, C(0, 48, 54, 36, 43)):addDialogStep(
      "here about a gold ring",
      "I was hoping you would trade me a gold ring",
      "This splendid love poem",
      "Yes, he did",
      "Just a plain, gold ring"
    )
    local cond = ConditionalStep:new(self, default, txt)

    cond:addStep(
      self.goldRing,
      NpcStep:new(self, "Take the ring back to Dororan", dororan, dororanLoc)
        :addDialogStep("What do you want me to engrave", "That sounds simple enough")
    )

    cond:addStep(
      Logic.NOT(self.lovePoemReq),
      self.step5:copy():setText("Speak to Dororan to receive the love poem again."):addDialogStep("I lost the poem")
    )
    self.step10 = cond
  end

  do
    local default = DetailedStep:new(self, "Click the 'engrave' option on the ring.", nil, self.goldRing:setHighlightInInventory())
    local cond = ConditionalStep:new(self, default, "Click the 'engrave' option on the ring.")

    cond:addStep(
      Logic.NOT(self.goldRing),
      NpcStep:new(self, "Talk to Dororan to receive the ring again.", dororan, dororanLoc, self.goldRing)
    )

    self.step15 = cond
  end

  do
    local txt = "Talk to Dororan to to show the ring."
    local default = NpcStep:new(self, txt, dororan, dororanLoc, self.engravedRing)
      :addDialogStep("come out perfectly", "Of course", "Very well")
    local cond = ConditionalStep:new(self, default, txt)

    cond:addStep(
      Logic.NOT(self.engravedRing),
      NpcStep:new(self, "Talk to Dororan to receive the ring again.", dororan, dororanLoc, self.engravedRing)
    )
    self.step20 = cond
  end

  do
    local default = NpcStep:new(self, "Speak to Gudrun, west of Dororan.", gudrun, gudrunLoc, self.engravedRing)
      :addDialogStep("Yes", "The ring isn't from me", "A great poet", "So, you want me to talk to your father")
    local cond = ConditionalStep:new(self, default, "Speak to Gudrun, west of Dororan.")

    cond:addStep(
      Logic.NOT(self.engravedRing),
      NpcStep:new(self, "Talk to Dororan to receive the ring again", dororan, dororanLoc, self.engravedRing)
    )
    self.step25 = cond
  end

  self.step30 = NpcStep:new(self, "Talk to Gunthor, in the longhall.", id.NPC.ROMCOM_GUNTHOR_MULTI, C(0, 48, 53, 6, 52)):addDialogStep(
    "I need to speak with you",
    "Your daughter seeks permission to court an outerlander",
    "You're barbarians",
    "Please wait a moment"
  )

  self.step35 = NpcStep:new(self, "Return back to Gudrun.", gudrun, gudrunLoc):addDialogStep("What should we do now")

  self.step40 = NpcStep:new(self, "Speak to Dororan.", dororan, dororanLoc)
    :addDialogStep("No, she liked the ring", "What are we going to do")
  self.step45 = NpcStep:new(self, "Help Dororan write the poem.", dororan, dororanLoc)
    :addDialogStep("sure that's not true", "Cucumber", "More words", "Stray.")
  self.step50 = NpcStep:new(self, "Help Dororan write the poem.", dororan, dororanLoc):addDialogStep("Grass", "More words", "Threat")
  self.step55 = NpcStep:new(self, "Help Dororan write the poem.", dororan, dororanLoc)
    :addDialogStep("Threw the ball", "More words", "Swept to war")
  self.step45:addSubSteps(self.step50, self.step55)

  self.step60 = NpcStep:new(self, "Receive the poem from Dororan.", dororan, dororanLoc)

  do
    local txt = "Give the poem to Gudrun to read to her father."
    local default = NpcStep:new(self, txt, gudrun, gudrunLoc, self.finishedPoemReq)
    local cond = ConditionalStep:new(self, default, txt)

    cond:addStep(
      Logic.NOT(self.finishedPoemReq),
      NpcStep:new(self, "Speak with Dororan to receive the poem again", dororan, dororanLoc, self.finishedPoemReq)
    )

    self.step65 = cond
  end

  self.step70 =
    NpcStep:new(self, "Go through the cutscene and select any answer.", gudrun, gudrunLoc)
      :addDialogStep("Yes", "They're just starting", "Why's that", "Okay, I will", "Why would he do that", "Now's your chance to find out")

  self.step75 = NpcStep:new(self, "Talk to Gudrun again to complete the quest.", id.NPC.ROMCOM_GUDRUN_VILLAGE2_MULTI, gudrunLoc)
    :addDialogStep("I'll see you soon")
end

function GunnarsGround:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[5] = self.step5
  steps[10] = self.step10
  steps[15] = self.step15
  steps[20] = self.step20
  steps[25] = self.step25
  steps[30] = self.step30
  steps[35] = self.step35
  steps[40] = self.step40
  steps[45] = self.step45
  steps[50] = self.step50
  steps[55] = self.step55
  steps[60] = self.step60
  steps[65] = self.step65
  steps[70] = self.step70
  steps[75] = self.step75

  return steps
end

function GunnarsGround:getSkillRequirements() return { self.craftingReq } end

function GunnarsGround:getRequiredItems() return self.itemReqs end

function GunnarsGround:getSections()
  return {
    Section:new("Getting the ring", { self.step0, self.step5, self.step10, self.step15, self.step20 }),
    Section:new("Promoting the courtship", { self.step25, self.step30, self.step35 }),
    Section:new("The poem", { self.step40, self.step45 }),
    Section:new("Sending the poem", { self.step60, self.step65, self.step70, self.step75 }),
  }
end

function GunnarsGround:getCombatRequirements() return {} end

function GunnarsGround:getRewards()
  return {
    Reward:questPoints(5),
    Reward:experience(SkillType.CRAFTING, 300),
    Reward:new("200 xp lamp"),
    Reward:item("Swanky boots"),
  }
end

return GunnarsGround
