local ConditionalStep = require("src/steps/conditional")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local HASSAN_AT = wp(3197, 2771, 0)
local EHSAN_AT = wp(3195, 2771, 0)
local WADUD_AT = wp(3179, 2649, 0)
local AKHOMET_AT = wp(3171, 2729, 0)
local BATAL_AT = wp(3151, 2790, 0)

local HASSAN = id.NPC.OZAN3_HASSAN_MENAPHOS_INSIDE_QUARTERS_MULTI
local EHSAN = id.NPC.MENAPHOS_EHSAN_MERCHANT_LEADER
local WADUD = id.NPC.MENAPHOS_WADUD_SAILOR_LEADER
local AKHOMET = id.NPC.MENAPHOS_AKHOMET_IMPERIAL_LEADER
local BATAL = id.NPC.MENAPHOS_BATAL_SLAVE_LEADER
local PHARAOH = { id.NPC.MENAPHOS_PYRAMID_PHARAOH_MULTI, id.NPC.MENAPHOS_PYRAMID_PHAROAH }
local PALACE_GUARDS = {
  id.NPC.PHARAOH_BOSS_GUARD_1,
  id.NPC.PHARAOH_BOSS_GUARD_2,
  id.NPC.PHARAOH_BOSS_GUARD_3,
  id.NPC.PHARAOH_BOSS_GUARD_4,
}

local TOMB_RANGE = 8

local DISTRICTS = {
  merchant = {
    name = "Merchant",
    tomb = id.Loc.MENAPHOS_TOMB_ENTRANCE_MERCHANT,
    exit = id.Loc.MENAPHOS_TOMB_EXIT_MERCHANT,
    exitAt = wp(2098, 6939, 0),
    tombAt = wp(3226, 2779, 0),
    zones = { Zone:new(wp(3170, 2764, 0), wp(3270, 2825, 0)), Zone:new(wp(3203, 2749, 0), wp(3270, 2763, 0)) },
  },
  imperial = {
    name = "Imperial",
    tomb = id.Loc.MENAPHOS_TOMB_ENTRANCE_IMPERIAL,
    exit = id.Loc.MENAPHOS_TOMB_EXIT_IMPERIAL,
    exitAt = wp(2059, 6939, 0),
    tombAt = wp(3191, 2709, 0),
    zones = { Zone:new(wp(3055, 2686, 0), wp(3202, 2763, 0)), Zone:new(wp(3203, 2686, 0), wp(3270, 2748, 0)) },
  },
  worker = {
    name = "Worker",
    tomb = id.Loc.MENAPHOS_TOMB_ENTRANCE_SLAVE,
    exit = id.Loc.MENAPHOS_TOMB_EXIT_SLAVE,
    exitAt = wp(2076, 6961, 0),
    tombAt = wp(3146, 2782, 0),
    zones = { Zone:new(wp(3070, 2764, 0), wp(3169, 2825, 0)) },
  },
  ports = {
    name = "Ports",
    tomb = id.Loc.MENAPHOS_TOMB_ENTRANCE_PORT,
    exit = id.Loc.MENAPHOS_TOMB_EXIT_PORT,
    exitAt = wp(2076, 6922, 0),
    tombAt = wp(3173, 2634, 0),
    zones = { Zone:new(wp(3070, 2595, 0), wp(3270, 2685, 0)) },
  },
}

---@class PhiteClub: QuestHelper
local PhiteClub = QuestHelper:new("'Phite Club", "PHITE_CLUB")

function PhiteClub:setupRequirements()
  self.combatGear =
    Requirement:new("Combat gear"):setGearPreference("combat"):setTooltip("Both fights hit mostly with magic, so bring Protect from Magic.")
  self.food = Requirement:new("Food"):setGearPreference("food")
  self.freeInvSlot = FreeInventorySlotRequirement:new(1)
  self.itemReqs = { self.combatGear, self.food }

  self.maatFeathers = ItemRequirement:new("Feathers of Ma'at", id.Obj.MENAPHOS_SLAYER_MAAT_FEATHER)
  self.familiar = Requirement:new("Beast of Burden or combat familiar")
  self.emergencyTeleport = Requirement:new("Emergency teleport")
  self.itemRecs = { self.maatFeathers, self.familiar, self.emergencyTeleport }

  self.itemOzanMask = ItemRequirement:new("Ozan's mask", id.Obj.PHARAOH_OZAN_MASK, 1):setHighlightInInventory(true)
  self.itemBloodiedMask = ItemRequirement:new("Bloodied mask", id.Obj.PHARAOH_OZAN_MASK_BLOODIED, 1)
  self.itemImperialSignets = ItemRequirement:new("Imperial signets", id.Obj.PHARAOH_IMPERIAL_SIGNETS, 1)
  self.itemWorkerCertification = ItemRequirement:new("Worker certification", id.Obj.PHARAOH_WORKER_CERTIFICATION, 1)
end

function PhiteClub:setupZones()
  self.zoneShiftingTombsLobby = Zone:new(wp(2057, 6921, 0), wp(2100, 6963, 0))
  self.inShiftingTombsLobby = ZoneRequirement:new(self.zoneShiftingTombsLobby)

  self.inDistrict = {}
  for _, d in pairs(DISTRICTS) do
    self.inDistrict[d] = ZoneRequirement:new(d.zones)
  end
end

---@param step Step
---@param target table
---@return ConditionalStep
function PhiteClub:viaTombs(step, target)
  local cond = ConditionalStep:new(self, step, step:getText()[1]):addStep(self.inShiftingTombsLobby, self:exitTombs(target))
  local travelText = "Right-click the Shifting Tombs entrance and choose Travel " .. target.name .. " District."
  for _, d in pairs(DISTRICTS) do
    if d ~= target then cond:addStep(self.inDistrict[d], LocStep:new(self, travelText, d.tomb, d.tombAt):setMaxRange(TOMB_RANGE)) end
  end
  return cond
end

---@param district table
---@return LocStep
function PhiteClub:exitTombs(district)
  local text = "Leave the Shifting Tombs through the " .. district.name .. " district exit."
  return LocStep:new(self, text, district.exit, district.exitAt):setMaxRange(TOMB_RANGE)
end

function PhiteClub:setupSteps()
  self.startQuest = NpcStep:new(
    self,
    "Talk to Grand Vizier Hassan in Ehsan's house in the Merchant district of Menaphos and accept the quest.",
    HASSAN,
    HASSAN_AT
  ):addDialogStep("Talk about 'Phite Club.", "Accept Quest")

  self.osmanConversation = NpcStep:new(
    self,
    "Continue the conversation with Osman, Hassan and Ehsan. If you left it, talk to Grand Vizier Hassan again.",
    HASSAN,
    HASSAN_AT
  ):addDialogStep(
    "Talk about 'Phite Club.",
    "A city brimming with riches and luxuries, that seems content.",
    "I don't really notice anything.",
    "A hive of villainy obscured by wilful decadence.",
    "I'll help if I get to end him."
  )

  self.talkToEhsan = self:viaTombs(
    NpcStep:new(self, "Talk to Grand Vizier Ehsan, leader of the Merchant district, in her house.", EHSAN, EHSAN_AT):addDialogStep(
      "Talk about 'Phite Club.",
      "That's quite an antiquated worldview.",
      "I have a favour to ask, please hear me out.",
      "You must be kidding."
    ),
    DISTRICTS.merchant
  )

  self.talkToWadud = self:viaTombs(
    NpcStep:new(self, "Talk to 'Admiral' Wadud, leader of the Ports district.", WADUD, WADUD_AT):addDialogStep(
      "Talk about 'Phite Club.",
      "He's an honourable and competent man.",
      "He's better than the alternative.",
      "Osman loves the sea."
    ),
    DISTRICTS.ports
  )

  self.talkToAkhomet = self:viaTombs(
    NpcStep:new(self, "Talk to Commander Akhomet, leader of the Imperial district, outside the Grand Pyramid.", AKHOMET, AKHOMET_AT)
      :addDialogStep("Talk about 'Phite Club."),
    DISTRICTS.imperial
  )

  self.talkToBatal = self:viaTombs(
    NpcStep:new(self, "Talk to Batal, leader of the Worker district.", BATAL, BATAL_AT):addDialogStep("Talk about 'Phite Club."),
    DISTRICTS.worker
  )

  self.persuadeLeaders = ConditionalStep:new(self, self.talkToBatal)
    :addStep(VarRequirement:new("PHARAOH_MERCHANT_PERSUADE_TALKED", 0), self.talkToEhsan)
    :addStep(VarRequirement:new("PHARAOH_PORTS_PERSUADE_TALKED", 0), self.talkToWadud)
    :addStep(VarRequirement:new("PHARAOH_IMPERIAL_PERSUADE_TALKED", 0), self.talkToAkhomet)

  self.enterShiftingTombs = LocStep:new(
    self,
    "Akhomet wants the Jack of Spades dealt with. Enter the Shifting Tombs in the Worker district to find Ozan.",
    DISTRICTS.worker.tomb,
    DISTRICTS.worker.tombAt
  )

  self.talkToOzan =
    NpcStep
      :new(self, "Talk to Ozan in the Shifting Tombs about the Jack of Spades.", id.NPC.OZAN3_OZAN_SHIFTING_TOMBS_MULTI, wp(2078, 6951, 0))
      :addRequirements(self.freeInvSlot)

  self.getOzanMask = ConditionalStep:new(self, self.enterShiftingTombs):addStep(self.inShiftingTombsLobby, self.talkToOzan)

  self.exitShiftingTombs = self:exitTombs(DISTRICTS.merchant)

  self.useMaskOnBlood = self:viaTombs(
    LocStep:new(
      self,
      "Use Ozan's mask on the bucket of blood by the butcher in the Merchant district.",
      id.Loc.PHARAOH_BUTCHER_BUCKET,
      wp(3212, 2775, 0),
      self.itemOzanMask
    ):addIcon(id.Obj.PHARAOH_OZAN_MASK),
    DISTRICTS.merchant
  )
  self.bloodyMask = ConditionalStep:new(self, self.useMaskOnBlood):addStep(self.inShiftingTombsLobby, self.exitShiftingTombs)

  self.giveMaskToAkhomet = self:viaTombs(
    NpcStep:new(
      self,
      "Bring the bloodied mask to Commander Akhomet to fake the Jack of Spades' death.",
      AKHOMET,
      AKHOMET_AT,
      self.itemBloodiedMask
    ):addDialogStep("Talk about 'Phite Club."),
    DISTRICTS.imperial
  )

  self.giveSignetsToBatal = self:viaTombs(
    NpcStep:new(self, "Bring the Imperial signets to Batal in the Worker district.", BATAL, BATAL_AT, self.itemImperialSignets)
      :addDialogStep("Talk about 'Phite Club."),
    DISTRICTS.worker
  )

  self.giveCertificationToWadud = self:viaTombs(
    NpcStep
      :new(self, "Bring the worker certification to 'Admiral' Wadud in the Ports district.", WADUD, WADUD_AT, self.itemWorkerCertification)
      :addDialogStep("Talk about 'Phite Club."),
    DISTRICTS.ports
  )

  self.tellEhsanStrikeOver = self:viaTombs(
    NpcStep:new(self, "Tell Grand Vizier Ehsan that the sailors' strike is over.", EHSAN, EHSAN_AT):addDialogStep("Talk about 'Phite Club."),
    DISTRICTS.merchant
  )

  self.talkToHassanToConfront = self:viaTombs(
    NpcStep:new(
      self,
      "Gear up, then tell Grand Vizier Hassan in Ehsan's house you're ready to confront the Pharaoh. "
        .. "Dying in the fight is not safe: your gravestone appears west of the Shifting Tombs entrance.",
      HASSAN,
      HASSAN_AT
    )
      :addDialogStep("Talk about 'Phite Club.", "Yes, let's go confront the Pharaoh.")
      :addRequirements(self.itemReqs)
      :addRecommended(self.maatFeathers, self.familiar, self.emergencyTeleport),
    DISTRICTS.merchant
  )

  self.throneRoomCutscene = NpcStep:new(
    self,
    "Watch the confrontation in the Pharaoh's throne room. If you closed the dialogue, talk to the Pharaoh to continue.",
    PHARAOH
  )

  self.killPalaceGuards = NpcStep:new(
    self,
    "Kill the four Menaphite palace guards. Use Protect from Magic and kill the melee guards first. "
      .. "Once they're dead, dying to the Pharaoh doesn't make you fight them again.",
    PALACE_GUARDS
  )
    :addRequirements(self.itemReqs)
    :addRecommended(self.maatFeathers, self.familiar, self.emergencyTeleport)

  self.defeatPharaoh = NpcStep:new(
    self,
    'Defeat the Pharaoh. Use Protect from Magic. When he says "Kneel" or "Usurpers!", use Freedom, '
      .. "and step off green fire as soon as it appears.",
    id.NPC.PHARAOH_BOSS
  )
    :addRequirements(self.itemReqs)
    :addRecommended(self.maatFeathers, self.familiar, self.emergencyTeleport)

  self.choosePharaohFate = NpcStep:new(
    self,
    "Decide the Pharaoh's fate: execute, exile, enslave or imprison him. The choice is up to you. "
      .. "If you closed the dialogue, talk to the Pharaoh to continue.",
    id.NPC.MENAPHOS_PYRAMID_PHAROAH_UNMASKED
  ):addDialogStep("Execute the Pharaoh.", "Exile the Pharaoh.", "Enslave the Pharaoh.", "Imprison the Pharaoh.")

  self.amascutCutscene = NpcStep:new(
    self,
    "Watch the cutscene with Amascut and Jabari to finish the quest. "
      .. "If you skipped it, talk to Grand Vizier Hassan in Ehsan's house to watch it.",
    HASSAN,
    HASSAN_AT
  ):addDialogStep("Talk about 'Phite Club.")
end

function PhiteClub:loadSteps()
  return {
    [0] = self.startQuest,
    [5] = self.osmanConversation,
    [10] = self.persuadeLeaders,
    [15] = self.persuadeLeaders,
    [20] = self.persuadeLeaders,
    [25] = self.persuadeLeaders,
    [30] = self.getOzanMask,
    [40] = self.bloodyMask,
    [45] = self.giveMaskToAkhomet,
    [50] = self.giveSignetsToBatal,
    [55] = self.giveCertificationToWadud,
    [60] = self.tellEhsanStrikeOver,
    [65] = self.talkToHassanToConfront,
    [70] = self.throneRoomCutscene,
    [75] = self.throneRoomCutscene,
    [80] = self.killPalaceGuards,
    [82] = self.defeatPharaoh,
    [85] = self.choosePharaohFate,
    [90] = self.amascutCutscene,
    [95] = self.amascutCutscene,
  }
end

function PhiteClub:getCombatRequirements()
  return {
    Combat:new("4 Menaphite palace guards", PALACE_GUARDS, 105),
    Combat:new("Pharaoh", id.NPC.PHARAOH_BOSS, 200),
  }
end

function PhiteClub:getRequiredItems() return self.itemReqs end

function PhiteClub:getRecommendedItems() return self.itemRecs end

function PhiteClub:getSections()
  return {
    Section:new("Getting started", {
      self.startQuest,
      self.osmanConversation,
    }),
    Section:new("One small favour", {
      self.talkToEhsan,
      self.talkToWadud,
      self.talkToAkhomet,
      self.talkToBatal,
      self.enterShiftingTombs,
      self.talkToOzan,
      self.exitShiftingTombs,
      self.useMaskOnBlood,
      self.giveMaskToAkhomet,
      self.giveSignetsToBatal,
      self.giveCertificationToWadud,
      self.tellEhsanStrikeOver,
    }, { self.freeInvSlot }),
    Section:new("Confronting the Pharaoh", {
      self.talkToHassanToConfront,
      self.throneRoomCutscene,
      self.killPalaceGuards,
      self.defeatPharaoh,
    }, self.itemReqs, self.itemRecs),
    Section:new("Finale", {
      self.choosePharaohFate,
      self.amascutCutscene,
    }),
  }
end

function PhiteClub:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("Access to Soul Altar"),
    Reward:new("Access from Sophanem to Menaphos via the bridge between the two"),
    Reward:new("Pharaoh Mask and Sceptre overrides"),
    Reward:new("Relic of Tumeken, giving 15,000 base reputation with a faction in Menaphos of your choice"),
    Reward:new("Menaphos reputation gain increased to 200%"),
  }
end

return PhiteClub
