local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local Step = require("src/steps/step")

local FollowerRequirement = require("src/requirements/follower")
local FreeInvSlotReq = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local Coords = require("src/coords")
local Section = require("src/section")

local C = CoordGrid.new
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")

---@class JackOfSpades: QuestHelper
local JackOfSpades = QuestHelper:new("The Jack of Spades", "OZAN3")

function JackOfSpades:setupRequirements()
  self.upstairsPalaceReq = ZoneRequirement:new(self.upstairsPalace)
  self.roofReq = ZoneRequirement:new(self.palaceRoof)
  self.portsDistrictReq = ZoneRequirement:new(self.portsDistrict)
  self.imperialDistrictReq = ZoneRequirement:new(self.imperialDistrict)
  self.workerDistrictReq = ZoneRequirement:new(self.workerDistrict)
  self.shiftingTombsReq = ZoneRequirement:new(self.shiftingTombs)

  self.itemReqs = {}
end

function JackOfSpades:setupZones()
  self.upstairsPalace = Coords.Zone:new(C(1, 51, 49, 18, 40), C(1, 51, 49, 39, 14))
  self.palaceRoof = Coords.Zone:new(C(2, 51, 49, 19, 36), C(2, 51, 49, 48, 5))
  self.portsDistrict = Coords.Zone:new(C(0, 48, 40, 53, 49), C(0, 50, 41, 36, 56))
  self.imperialDistrict = Coords.Zone:new(C(0, 50, 42, 50, 15), C(0, 48, 43, 5, 20))
  self.workerDistrict = Coords.Zone:new(C(0, 49, 43, 36, 19), C(0, 48, 43, 41, 63))
  self.shiftingTombs = Coords.Zone:new(C(0, 32, 108, 6, 6), C(0, 32, 108, 52, 48))
end

function JackOfSpades:setupSteps()
  local emir = id.NPC.OZAN2_PRINCE_ALI_PALACE
  local hassan = { id.NPC.OZAN3_HASSAN_ALKHARID_PALACE_ROOF_MULTI, id.NPC.OZAN3_HASSAN_MENAPHOS_INSIDE_QUARTERS_MULTI }
  local tombs = {
    id.Loc.MENAPHOS_TOMB_ENTRANCE_PORT,
    id.Loc.MENAPHOS_TOMB_ENTRANCE_SLAVE,
    id.Loc.MENAPHOS_TOMB_ENTRANCE_IMPERIAL,
    id.Loc.MENAPHOS_TOMB_ENTRANCE_MERCHANT,
  }

  self.step0 = NpcStep:new(self, "Talk to Emir Ali in Al Kharid palace.", emir, C(0, 51, 49, 28, 12))
    :addDialogStep("Talk about Jack of Spades")
  self.step5 = DetailedStep:new(self, "Continue the dialogue.")
  do
    local continue = self.step5:copy():addDialogStep("Yes")
    self.step5:addSubSteps(continue)
    self.step10 = continue
    local continue2 = continue:copy()
    self.step5:addSubSteps(continue2)
    self.step15 = continue2
  end

  do
    local default = LocStep:new(self, "Go upstairs.", id.Loc.DESERT2012_PALACE_STAIRS_OP_UP, C(0, 51, 49, 36, 21))
    local cond = ConditionalStep:new(self, default, "Go upstairs and talk to Osman.")
    cond:addStep(self.upstairsPalaceReq, NpcStep:new(self, "Talk to Osman.", id.NPC.OZAN3_OSMAN_MULTI))

    self.step20 = cond
  end

  do
    local default = LocStep:new(self, "Go upstairs.", id.Loc.DESERT2012_PALACE_STAIRS_OP_UP, C(0, 51, 49, 36, 21))
    local cond = ConditionalStep:new(self, default, "Go to the roof and speak with Grand Vizier Hassan.")

    cond:addStep(self.roofReq, NpcStep:new(self, "Speak with Grand Vizier Hassan.", hassan):addDialogStep("I know all I need"))
    cond:addStep(
      self.upstairsPalaceReq,
      LocStep:new(self, "Go up the stairs to go to the roof.", id.Loc.DESERT2012_PALACE_EXTERIOR_STAIRS_5X1)
    )

    self.step25 = cond
  end

  do
    local default = NpcStep:new(self, "Speak with Grand Vizier Hassan.", hassan)
    local cond = ConditionalStep:new(self, default, "Speak with Grand Vizier Hassan again and watch the cutscene.")

    cond:addStep(self.roofReq, NpcStep:new(self, "Speak with Grand Vizier Hassan and watch the cutscene.", hassan))
    cond:addStep(
      self.upstairsPalaceReq,
      LocStep:new(self, "Go up the stairs to go to the roof.", id.Loc.DESERT2012_PALACE_EXTERIOR_STAIRS_5X1)
    )

    self.step30 = cond
  end

  do
    local magicCarpetReq = FollowerRequirement:new("Magic Carpet", id.Obj.OZAN3_HASSAN_FOLLOWER_OBJ)
    local followerReq = Logic.NOT(FollowerRequirement:none())
    local wornReq = WornRequirement:new("Nothing on main or off hand", nil, { "MAINHAND", "OFFHAND" })

    local default = NpcStep:new(self, "Speak with Grand Vizier Hassan.", hassan)
    local cond = ConditionalStep:new(
      self,
      default,
      "Speak with Grand Vizier Hassan again, ensuring you have no follower and are not anything in your main and off-hand slots, and ride the carpet to Menaphos."
    )

    cond:addStep(
      magicCarpetReq,
      NpcStep:new(self, "Speak to Hassan while on the carpet to teleport to Menaphos.", id.NPC.OZAN3_HASSAN_FOLLOWER):addDialogStep("Yes.")
    )

    cond:addStep(followerReq, Step:new(self, "Dismiss your follower."))
    cond:addStep(wornReq, Step:new(self, "Unequip your main and off hand."))

    cond:addStep(
      self.roofReq,
      NpcStep:new(self, "Speak with Grand Vizier Hassan to start travelling.", hassan):addDialogStep("Yes, let's go")
    )
    cond:addStep(
      self.upstairsPalaceReq,
      LocStep:new(self, "Go up the stairs to go to the roof.", id.Loc.DESERT2012_PALACE_EXTERIOR_STAIRS_5X1)
    )

    self.step35 = cond
  end

  self.step40 = NpcStep:new(
    self,
    "Speak with Hassan south of the gate and watch or skip the cutscene.",
    id.NPC.OZAN3_HASSAN_MENAPHOS_INSIDE_GATE_MULTI,
    C(0, 50, 44, 7, 2)
  )

  self.step45 = NpcStep:new(
    self,
    "Talk to Ambassador Jabari who is standing just inside Menaphos's north gate.",
    id.NPC.OZAN3_JABARI_MENAPHOS_INSIDE_GATE_MULTI,
    C(0, 50, 43, 7, 57)
  )
  self.step50 = DetailedStep:new(self, "Follow Jabari and Hassan (happens automatically).", C(0, 50, 43, 7, 57))
  self.step55 = NpcStep
    :new(self, "Speak with Hassan, make sure to finish all dialogue. There are brief pauses between the dialogues.", hassan)
    :addDialogStep("Talk about Jack of Spades")

  do
    local default = LocStep:new(self, "RIGHT CLICK the Shifting Tombs and go to the Ports District.", tombs, C(0, 50, 43, 26, 27))
    local cond = ConditionalStep:new(self, default, "Go to the Ports District and speak with 'Admiral' Wadud.")
    cond:addStep(
      self.portsDistrictReq,
      NpcStep:new(self, "Talk to 'Admiral' Wadud.", id.NPC.MENAPHOS_WADUD_SAILOR_LEADER, C(0, 49, 41, 42, 25))
    )

    self.step60 = cond
  end

  do
    local default =
      LocStep:new(self, "RIGHT CLICK the shifting tombs entrance and go to the imperial district.", tombs, C(0, 49, 41, 38, 15))
    local cond = ConditionalStep:new(
      self,
      default,
      "Go to the Imperial district and speak to Commander Akhomet (Imperial). Optional: activate the lodestone east of the exit."
    )
    cond:addStep(
      self.imperialDistrictReq,
      NpcStep:new(
        self,
        "Talk to Commander Akhomet in front of the great pyramid.",
        id.NPC.MENAPHOS_AKHOMET_IMPERIAL_LEADER,
        C(0, 49, 42, 35, 41)
      )
    )

    self.step65 = cond
  end

  do
    local default = LocStep:new(self, "RIGHT CLICK the shifting tombs entrance and go to the worker district.", tombs, C(0, 49, 42, 56, 26))
    local cond = ConditionalStep:new(
      self,
      default,
      "Go to the Worker district and speak to Batal next to the fire pit. Make sure to finish the dialogue, as there is a pause."
    )
    cond:addStep(
      self.workerDistrictReq,
      NpcStep:new(
        self,
        "Talk to Batal in front of the great pyramid. Make sure to finish the dialogue, as there is a pause.",
        id.NPC.MENAPHOS_BATAL_SLAVE_LEADER,
        C(0, 49, 43, 15, 38)
      )
    )

    self.step70 = cond
  end

  do
    local default = LocStep:new(self, "Enter the shifting tombs to go inside.", tombs, C(0, 49, 43, 13, 34))
    local cond = ConditionalStep:new(self, default, "Enter the shifting tombs and talk to the Jack of Spades.")

    cond:addStep(self.shiftingTombsReq, NpcStep:new(self, "Talk to the Jack of Spades.", id.NPC.OZAN3_OZAN_SHIFTING_TOMBS_MULTI))
    self.step75 = cond
  end

  do
    local continue = self.step75:addDialogStep("Why steal from those people", "I've heard enough")
    self.step75:addSubSteps(continue)
    self.step80 = continue
    local continue2 = continue:copy()
    self.step75:addSubSteps(continue2)
    self.step85 = continue2
  end
  do
    ---@type table<string, Requirement>
    local deliveredReqs = {}
    local itemReqs = {}
    local deliveredNames = { { "WORKER", "SLAVE" }, { "MERCHANT", "MERCHANT" }, { "PORTS", "SAILOR" }, { "IMPERIAL", "IMPERIAL" } }
    for _, w in ipairs(deliveredNames) do
      local itemR = ItemRequirement:new(formatStr("Stolen {} item", w[1]:lower()), id.Obj["OZAN3_" .. w[2] .. "_STOLEN_ITEM"])

      deliveredReqs[w[1]] = Logic.AND(VarRequirement:new("OZAN3_OBJECT_RETURNED_" .. w[1], 0), itemR)

      itemReqs[w[1]] = itemR
    end

    local goOut =
      ConditionalStep:gated(self, self.shiftingTombsReq, LocStep:new(self, "Exit the shifting tombs.", id.Loc.MENAPHOS_TOMB_EXIT_SLAVE))

    local goOzanDefault = LocStep:new(self, "Enter the shifting tombs to go inside.", tombs, C(0, 49, 43, 13, 34))
    local goOzan = ConditionalStep:new(self, goOzanDefault)
    goOzan:addStep(
      self.shiftingTombsReq,
      NpcStep:new(self, "Talk to Ozan to receive all the stolen items.", id.NPC.OZAN3_OZAN_SHIFTING_TOMBS_MULTI)
        :addRequirements(FreeInvSlotReq:new(4))
    )
    local cond = ConditionalStep:new(
      self,
      goOzan,
      "Return all of the 4 stolen items to their owners again. Right click the shifting tombs to travel quickly."
    )

    cond:addStep(
      deliveredReqs.WORKER,
      goOut(
        NpcStep:new(self, "Deliver the item back to Batal.", id.NPC.MENAPHOS_BATAL_SLAVE_LEADER, C(0, 49, 43, 15, 38))
          :addRequirements(itemReqs.WORKER)
      )
    )
    cond:addStep(
      deliveredReqs.IMPERIAL,
      goOut(
        NpcStep:new(self, "Deliver the item back to Commander Akhomet.", id.NPC.MENAPHOS_AKHOMET_IMPERIAL_LEADER, C(0, 49, 42, 35, 41))
          :addRequirements(itemReqs.IMPERIAL)
      )
    )
    cond:addStep(
      deliveredReqs.PORTS,
      goOut(
        NpcStep:new(self, "Deliver the item back to 'Admiral' Wadud.", id.NPC.MENAPHOS_WADUD_SAILOR_LEADER, C(0, 49, 41, 42, 25))
          :addRequirements(itemReqs.PORTS)
      )
    )
    cond:addStep(
      deliveredReqs.MERCHANT,
      goOut(
        NpcStep:new(self, "Deliver the item back to Grand Vizier Ehsan.", id.NPC.MENAPHOS_EHSAN_MERCHANT_LEADER, C(0, 49, 43, 61, 19))
          :addRequirements(itemReqs.MERCHANT)
      )
    )

    self.step90 = cond
  end
  self.step95 = NpcStep:new(self, "Talk to Hassan to finish the quest.", hassan):addDialogStep("Talk about Jack of Spades")
end

function JackOfSpades:loadSteps()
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
  steps[80] = self.step80
  steps[85] = self.step85
  steps[90] = self.step90
  steps[95] = self.step95

  return steps
end

function JackOfSpades:getRequiredItems() return self.itemReqs end

function JackOfSpades:getSections()
  return {
    Section:new("New trade deal", { self.step0, self.step5, self.step20, self.step25, self.step30, self.step35 }),
    Section:new("The streets of Menaphos", { self.step40, self.step45, self.step50, self.step55, self.step60, self.step65, self.step70 }),
    Section:new("Shifty", { self.step75, self.step90, self.step95 }),
  }
end

function JackOfSpades:getRewards()
  return {
    Reward.questPoints(1),
    Reward.experience(SkillType.AGILITY, 500),
    Reward.experience(SkillType.CONSTRUCTION, 500),
    Reward.experience(SkillType.DUNGEONEERING, 500),
    Reward.experience(SkillType.THIEVING, 500),
    Reward.unlock("Access to Menaphos"),
    Reward.unlock("Access to the Shifting Tombs"),
  }
end

return JackOfSpades
