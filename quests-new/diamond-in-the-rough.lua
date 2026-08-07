local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local NpcStep = require("src/steps/npc")
local ObjectStep = require("src/steps/object")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Step = require("src/steps/step")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local Zone = Coords.Zone
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local Zones = require("src/data/zones")

local C = CoordGrid.new

---@class DiamondInTheRough : QuestHelper
local DiamondInTheRough = QuestHelper:new("Diamond in the Rough", "OZAN2")

function DiamondInTheRough:setupRequirements()
  -- TODO: add requirements and add them in the array below
  self.gnomonReq = ItemRequirement:new("Sundial Gnomon", id.Obj.OZAN2_GNOMON)
  self.kharidIb = ItemRequirement:new("Kharid-ib", id.Obj.OZAN2_DIAMOND)

  self.itemReqs = {}
end

function DiamondInTheRough:setupZones()
  self.palace = Zone:new(C(0, 51, 49, 39, 13), C(0, 51, 49, 19, 38))
  self.rooftop = Zone:new(C(2, 51, 49, 18, 8), C(2, 51, 49, 40, 37))
  self.shantayPass = Zones.shantayPass
end

function DiamondInTheRough:setupSteps()
  local ozan = id.NPC.QUEST_DESERT_FINALE_OZAN

  -- TODO: don't have familiar in init step
  self.step0 = NpcStep:new(self, "Talk to Osman in Al Kharid palace.", id.NPC.OSMAN)
  self.step5 = NpcStep:new(self, "Talk to Ozan just outside the palace.", ozan)
  self.step10 = DetailedStep:new(self, "Watch the cutscene.")
  self.step12 = DetailedStep:new(self, "Inspect the Het scales to receive the heavy weight.")
    :addTileMarkers(C(1, 251, 4, 21, 16), C(1, 251, 4, 21, 17), C(1, 251, 4, 20, 16), C(1, 251, 4, 20, 17))

  do
    local climb = DetailedStep:new(self, "Climb the rope.", C(1, 251, 4, 19, 14))
    local con = ConditionalStep:new(self, climb, "Climb the rope and teleport to the Al Kharid lodestone.")

    local tele = Step:new(self, "Home Teleport to the Al Kharid lodestone. You can also parcour the roofs, but this takes longer.")
    con:addStep(ZoneRequirement:new(self.rooftop), tele)

    self.step15 = con
  end

  do
    local goShantay = DetailedStep:new(self, "Head to the Shantay Pass."):addHighlightZone(self.shantayPass)
    local headThrough = DetailedStep:new(self, "Head through the Shantay Pass. Do not interrupt the cutscene.", C(0, 51, 48, 40, 44))

    local ifOzanNotFollows = NpcStep:new(self, "Talk to Ozan at the Al Kharid palace to get him to follow you again.", ozan)

    local cond = ConditionalStep:new(self, goShantay, "Head to to the Shantay pass and go through.")

    cond:addStep(VarRequirement:new("FOLLOWER_OBJ", id.Obj.OZAN1_OZAN_FOLLOWER_OBJ, "~=", "VarPlayer"), ifOzanNotFollows)
    cond:addStep(ZoneRequirement:new(self.shantayPass), headThrough)

    self.step20 = cond
    self.step25 = cond
  end

  self.step30 = DetailedStep:new(self, "Talk to Ozan just south of Shantay Pass"):addDialogStep("Let's keep going")

  do
    local default = ObjectStep:new(self, "Inspect the sundial", id.Loc.OZAN2_SUNDIAL_HET)
    local cond = ConditionalStep:new(self, default, "Inspect the sundial and click the 'x' icon on the outer ring.")

    local clickX = WidgetStep:new(
      self,
      "Click the X symbol on the outer ring.",
      { id = id.Component.OZAN2_SUNDIAL__BUTTON_04, parentID = id.Component.OZAN2_SUNDIAL__BACKGROUND_LAYER },
      "static"
    )
    cond:addStep(WidgetRequirement:new("static", id.Component.OZAN2_SUNDIAL__COM_0, true, false), clickX)

    self.step35 = cond
  end
  self.step40 = DetailedStep:new(self, "Head south-west to the Apmeken sundial.")
  self.step45 = ObjectStep:new(self, "Inspect the sundial.", id.Loc.OZAN2_SUNDIAL_APMEKEN):addDialogStep("Yes")
  self.step50 = DetailedStep:new(self, "Kill the bandits.")
  do
    local default = DetailedStep:new(self, "Pick up the sundial gnomon dropped by the last bandit.")
    local cond = ConditionalStep:new(self, default, "Pick up the sundial gnomon and repair the sundial.")
    cond:addStep(self.gnomonReq, ObjectStep:new(self, "Fix the sundial.", id.Loc.OZAN2_SUDNAIL_APMEKEN))
    self.step55 = cond
  end

  do
    local default = ObjectStep:new(self, "Inspect the sundial", id.Loc.OZAN2_SUNDIAL_HET)
    local cond = ConditionalStep:new(self, default, "Inspect the sundial and click the eye-like icon, bottom-left on the outer ring.")

    local clickEye = WidgetStep:new(
      self,
      "Click the eye-like symbol, bottom-left on the outer ring.",
      { id = id.Component.OZAN2_SUNDIAL__BUTTON_07, parentID = id.Component.OZAN2_SUNDIAL__BACKGROUND_LAYER },
      "static"
    )
    cond:addStep(WidgetRequirement:new("static", id.Component.OZAN2_SUNDIAL__COM_0, true, false), clickEye)

    self.step57 = cond
  end

  self.step60 = DetailedStep:new(self, "Head north-west for a cutscene, north of the fairy ring.")
    :addDialogStep("Reach for the cactus")
    :addDialogStep("Grasp for the rock")
    :addDialogStep("Lasso a nearby")
    :addDialogStep("Call for help")

  --TODO: add relative coords / locs
  self.step65 = DetailedStep:new(self, "Keep entering tunnels until Ozan says he's sitting on something uncomfortable.")

  do
    local default = ObjectStep:new(self, "Inspect the sundial.", id.Loc.OZAN2_SUNDIAL_CRONDIS)
    local cond = ConditionalStep:new(self, default, "Inspect the sundial and click the sun-like icon, bottom-right on the outer ring.")

    local click = WidgetStep:new(
      self,
      "Click the sun-like icon, bottom-right on the outer ring.",
      { id = id.Component.OZAN2_SUNDIAL__BUTTON_10, parentID = id.Component.OZAN2_SUNDIAL__BACKGROUND_LAYER },
      "static"
    )
    cond:addStep(WidgetRequirement:new("static", id.Component.OZAN2_SUNDIAL__COM_0, true, false), click)

    self.step67 = cond
  end

  --TODO: add relative coords
  self.step70 = DetailedStep:new(self, "Enter the tunnel the sun beam points to and walk through til the end.")
  self.step72 = DetailedStep:new(self, "Continue the conversation.")

  --TODO: add bronze scim location in case user does not have slash weap
  self.step75 = NpcStep:new(self, "Slice open any 3 kalphites.", id.NPC.OZAN2_DUNG_KALPHITE_TWINKLING)
  local slice = NpcStep:new(self, "Slice open the twinkling kalphites.", id.NPC.OZAN2_DUNG_KALPHITE_TWINKLING_QUEST)
  self.step76 = slice
  self.step77 = slice
  self.step78 = slice
  do
    local cond = ConditionalStep:new(self, slice:copy(), "Slice open the final twinkling kalphite and pick up the Kharid-ib it drops.")

    -- TODO: add item on tile req or similar
    cond:addStep(self.kharidIb, DetailedStep:new(self, "Pick up the Kharid-ib."))
    self.step79 = cond
  end

  --TODO: test if the rope is correct
  self.step80 = ObjectStep:new(self, "Climb up the rope after the cutscene.", id.Loc.OZAN2_KALPHITE_NURSERY_ROPE_MULTI)
  self.step85 = NpcStep:new(self, "Talk with Leela or Ozan", id.NPC.OZAN2_LEELA_SCABARAS_SUNDIAL_MULTI)
  self.step90 = DetailedStep:new(self, "Continue the conversation until Leela fixes the sundial.")

  do
    local default = ObjectStep:new(self, "Inspect the sundial.", id.Loc.OZAN2_SUNDIAL_SCABARAS)
    local cond = ConditionalStep:new(self, default, "Inspect the sundial and click the pi-like icon, right on the outer ring.")

    local click = WidgetStep:new(
      self,
      "Click the pi-like icon, right on the outer ring.",
      { id = id.Component.OZAN2_SUNDIAL__BUTTON_13, parentID = id.Component.OZAN2_SUNDIAL__BACKGROUND_LAYER },
      "static"
    )
    cond:addStep(WidgetRequirement:new("static", id.Component.OZAN2_SUNDIAL__COM_0, true, false), click)

    self.step92 = cond
  end

  self.step95 = DetailedStep:new(self, "Head south-west and talk to Lady Keli."):addDialogStep("Yes")
  self.step100 = NpcStep:new(self, "Kill Apep and Heru.", { id.NPC.OZAN2_APEP_COMBAT, id.NPC.OZAN2_HERU_COMBAT })
  self.step105 = NpcStep:new(self, "Talk to Prince Ali Mirza.", id.NPC.OZAN2_PRINCE_HELD_BY_APEP)
  local continue = DetailedStep:new(self, "Continue the dialogue with Osman and Leela and watch the cutscene.")
  self.step110 = continue
  self.step112 = continue
  self.step115 = DetailedStep:new(self, "Continue the dialogue with Osman to finish the quest.")
end

function DiamondInTheRough:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[5] = self.step5
  steps[10] = self.step10
  steps[12] = self.step12
  steps[15] = self.step15
  steps[20] = self.step20
  steps[25] = self.step25
  steps[30] = self.step30
  steps[35] = self.step35
  steps[40] = self.step40
  steps[45] = self.step45
  steps[50] = self.step50
  steps[55] = self.step55
  steps[57] = self.step57
  steps[60] = self.step60
  steps[65] = self.step65
  steps[67] = self.step67
  steps[70] = self.step70
  steps[72] = self.step72
  steps[75] = self.step75
  steps[76] = self.step76
  steps[77] = self.step77
  steps[78] = self.step78
  steps[79] = self.step79
  steps[80] = self.step80
  steps[85] = self.step85
  steps[90] = self.step90
  steps[92] = self.step92
  steps[95] = self.step95
  steps[100] = self.step100
  steps[105] = self.step105
  steps[110] = self.step110
  steps[112] = self.step112
  steps[115] = self.step115

  return steps
end

function DiamondInTheRough:getRequiredItems() return self.itemReqs end

function DiamondInTheRough:getSections()
  return {
    Section:new("Stealing the diamond yet again", { self.step0, self.step5, self.step10, self.step12, self.step15 }),
    Section:new(
      "Following the sundials",
      { self.step20, self.step30, self.step35, self.step40, self.step45, self.step50, self.step55, self.step57, self.step60 }
    ),
    Section:new("The Kalphite Nursery", {
      self.step65,
      self.step67,
      self.step70,
      self.step72,
      self.step75,
      self.step76,
      self.step79,
      self.step80,
      self.step85,
      self.step90,
      self.step92,
    }),
    Section:new("Encountering Lady Keli", { self.step95, self.step100, self.step105, self.step110, self.step115 }),
  }
end

function DiamondInTheRough:getRewards()
  return {
    Reward.questPoints(1),
    Reward.experience("Agility", 250),
    Reward.experience("Thieving", 250),
    Reward.experience("Constitution", 250),
    Reward.item("250 combat XP lamp"),
    Reward.unlock("Access to the Kalphite Nursery"),
  }
end

return DiamondInTheRough
