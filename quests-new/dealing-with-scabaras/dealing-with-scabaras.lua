local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local BronzeStep = require("quests-new/dealing-with-scabaras/bronze-step")
local DungeonStep = require("quests-new/dealing-with-scabaras/dungeon-puzzle-step")
local LoreReq = require("quests-new/dealing-with-scabaras/lore-requirement")
local MathsStep = require("quests-new/dealing-with-scabaras/maths-step")

local C = CoordGrid.new

---The four challenge rooms are the quest's own, not the step's: the dev tooling lists and edits
---them from here, and the dungeon step reads them back.
---@class DealingWithScabaras: QuestHelper
---@field agilZone Zone
---@field agilLeverZone Zone
---@field strengthZone Zone
---@field thievingZone Zone
---@field combatZone Zone
local DealingWithScabaras = QuestHelper:new("Dealing with Scabaras", "DEALING_WITH_SCABARAS")

function DealingWithScabaras:setupRequirements()
  self.healingReq = ItemRequirement:new("Equipment and high-healing food")
  self.dungReq = ItemRequirement:new("Ugthanki dung (needs a bucket to collect)", id.Obj.FEUD_CAMEL_POOH_BUCKET)
  self.dungReq.notConsumed = true
  self.goldenArtefactsReq =
    ItemRequirement
      :new("Gold artefacts from Pyramid Plunder (unnoted)", { id.Obj.NTK_SEAL_GOLD, id.Obj.NTK_SCARAB_GOLD, id.Obj.NTK_STATUETTE_GOLD }, 10)
      :hideConditioned(VarRequirement:new("SCAB_ST_PP", 1))
  self.pyramidTopReq = ItemRequirement:new("Pyramid top from the agility pyramid", id.Obj.AGILITY_PYRAMID_GOLD_PYRAMID)
    :hideConditioned(VarRequirement:new("SCAB_ST_AP", 1))
  self.bronzeGearReq = ItemRequirement:new("Bronze gear, one type chosen per player", BronzeStep.allBronzeObjs(), 36)

  self.receiptReq = ItemRequirement:new("Artefact receipt", id.Obj.SCAB_RECEIPT)
    :setNote("Simon Templeton will give you another if you have lost it.")
  self.notesReq = LoreReq:new()

  self.ropeReq = ItemRequirement:new("Rope", id.Obj.ROPE)
  self.logsRecommended = ItemRequirement:category("Logs lightable at your firemaking level minus 20", id.Category.LOGS)

  self.craftingReq = SkillRequirement:new(SkillType.CRAFTING, 60, true)

  self.itemReqs = { self.healingReq, self.dungReq, self.goldenArtefactsReq, self.pyramidTopReq, self.bronzeGearReq }

  self.recommendedReqs = {
    ItemRequirement:new("Desert Amulet 2 (teleports to Nardah)", id.Obj.ATDES_AMULET_MED),
    ItemRequirement:new("Salve amulet (e)", id.Obj.LOTR_CRYSTALSHARD_NECKLACE_UPGRADE),
    self.logsRecommended,
    self.ropeReq,
    ItemRequirement:new("Antipoison or super antipoison"),
    ItemRequirement:new("Summer pie or agility potion, for low agility levels"),
    ItemRequirement:category("Prayer potions", id.Category.SETS_POTION_PRAYER),
    ItemRequirement:new("Keris (when melee)", id.Obj.CONTACT_KERIS),
  }
end

function DealingWithScabaras:setupZones()
  self.templeCentre = C(0, 51, 42, 47, 40)
  self.archLoc = C(1, 53, 43, 17, 60)
  self.archZone = Coords.Zone:new(C(1, 52, 43, 50, 35), C(1, 53, 44, 62, 47))
  self.swampLedge = Coords.Zone:new(C(1, 52, 43, 48, 38), C(1, 53, 44, 33, 20))
  self.dungeon = Coords.Zone:new(C(1, 52, 144, 20, 1), C(1, 53, 145, 59, 3))
  self.agilZone = Coords.Zone:new(C(1, 53, 144, 39, 40), C(1, 53, 144, 43, 43))
  self.agilLeverZone = Coords.Zone:new(C(1, 53, 144, 39, 44), C(1, 53, 144, 43, 49))
  self.strengthZone = Coords.Zone:new(C(1, 53, 144, 44, 32), C(1, 53, 144, 38, 25))
  self.thievingZone = Coords.Zone:new(C(1, 53, 144, 31, 32), C(1, 53, 144, 37, 25))
  self.combatZone = Coords.Zone:new(C(1, 53, 144, 37, 40), C(1, 53, 144, 27, 50))
end

function DealingWithScabaras:setupSteps()
  local highPriest = id.NPC.ICS_LITTLE_HIPRIEST_TOWN
  local archs = { id.NPC.SCAB_ARCHAEO_1 }

  self.step0 = NpcStep:new(self, "Talk to the High Priest in Sophanem.", highPriest, self.templeCentre):addDialogStep("What news")

  self.step100 = LocStep:new(
    self,
    "Climb the ladder behind the altar and watch the cutscene.",
    id.Loc.SOPHANEM_CITY_TEMPLE_SCAFFOLDING_OP_UP,
    C(0, 51, 42, 53, 41)
  )

  self.step150 = NpcStep:new(self, "Talk to Maisa.", id.NPC.SCAB_MAISA_MULTI, self.templeCentre):addDialogStep("Why are you here")
  self.step200 = NpcStep:new(self, "Talk to the High Priest again.", highPriest, self.templeCentre)
  do
    local hasShortcut = VarRequirement:new("SCAB_SHORTCUT", 1)
    local hasNoShortcut = Logic.NOT(hasShortcut)

    local default = LocStep:new(
      self,
      "Go south-east of the Agility Pyramid and go up the shortcut into Ullek.",
      id.Loc.SCAB_DESERT_FLOOR_ROPE,
      C(0, 52, 44, 53, 9)
    ):setVisibleWhen(hasShortcut)

    self.goShortcut = default
    local cond = ConditionalStep:new(self, default)

    local ifNotShortcutAndRope = LocStep
      :new(
        self,
        "Go into the swamp south-east of Sophanem, go north, climb the fallen pillar and use the rope on the rock in order to unlock the shortcut.",
        id.Loc.SCAB_DESERT_ROCK_NOROPE,
        C(1, 52, 44, 54, 8)
      )
      :addIcon(id.Obj.ROPE)
      :addRecommended(self.ropeReq)
      :setVisibleWhen(hasNoShortcut)

    cond:addStep(
      Logic.AND(hasNoShortcut, ZoneRequirement:new(self.swampLedge), Logic.OR(self.ropeReq, ZoneRequirement:new(self.archZone))),
      ifNotShortcutAndRope
    )
    self.addShortcut = ifNotShortcutAndRope

    local talk = NpcStep:new(self, "Talk to the archaeologists at the camp in Ullek.", archs, self.archLoc)
    cond:addStep(Logic.AND(ZoneRequirement:new(self.archZone), hasShortcut), talk)
    self.talkArchs = talk

    local ifNotShortcut = LocStep:new(
      self,
      "Bring a rope, then go into the swamp south-east, go north and climb the fallen pillar, so you can unlock the shortcut.",
      { id.Loc.SCAB_SWAMP_PILLAR_JUMP, id.Loc.SCAB_SWAMP_PILLAR_JUMP_BLANK },
      C(1, 53, 43, 28, 50)
    )
      :setVisibleWhen(hasNoShortcut)
      :addRecommended(self.ropeReq)
    ifNotShortcutAndRope:addSubSteps(ifNotShortcut)

    cond:addStep(hasNoShortcut, ifNotShortcut)

    self.step215 = cond
  end

  self.step225 = MathsStep:new(self, "Talk to the archaeologists and answer their three maths questions.", archs, self.archLoc)
    :setBaseDialog("feel free to test me")

  self.step300 = NpcStep:new(self, "Talk to the archaeologists again to receive an empty crate.", archs, self.archLoc)

  self.step350 = BronzeStep:new(self, archs, self.archLoc, { self.goldenArtefactsReq, self.pyramidTopReq })

  do
    local hasShortcut = VarRequirement:new("SCAB_SHORTCUT", 1)
    local default = NpcStep:new(self, "Take the receipt back to the archaeologists for a book.", archs, self.archLoc)
      :addRequirements(self.receiptReq)

    local cond = ConditionalStep:new(self, default, "Take the receipt back to the archaeologists for a book.")
    cond:addStep(
      Logic.AND(hasShortcut, ZoneRequirement:new(self.archZone, true)),
      LocStep:new(
        self,
        "Take the receipt south-east of the Agility Pyramid and go up the shortcut into Ullek.",
        id.Loc.SCAB_DESERT_FLOOR_ROPE,
        C(0, 52, 44, 53, 9)
      ):addRequirements(self.receiptReq)
    )
    self.step450 = cond
  end

  do
    local default = NpcStep
      :new(
        self,
        "Kill the scabarites for scabarite notes, pick them up, then click each note to copy it into your research book. You need 4 different pages.",
        {
          id.NPC.SCAB_LOCUST,
          id.NPC.SCAB_LOCUST_LANCE,
          id.NPC.SCAB_LOCUST_BOW,
          id.NPC.SCAB_INSECTOID_LANCER,
          id.NPC.SCAB_INSECTOID_ARCHER,
          id.NPC.SCAB_MUMMY_2,
          id.NPC.SCAB_MUMMY_3,
          id.NPC.SCAB_MUMMY_4,
          id.NPC.SCAB_MUMMY_5,
          id.NPC.SCAB_SKELETON_1,
          id.NPC.SCAB_SKELETON_2,
          id.NPC.SCAB_SKELETON_3,
          id.NPC.SCAB_SKELETON_4,
          id.NPC.SCAB_SKELETON_5,
          id.NPC.SCAB_ZOMBIE,
          id.NPC.SCAB_ZOMBIE_2,
          id.NPC.SCAB_ZOMBIE_3,
        }
      )
      :addRequirements(self.notesReq)
    local cond = ConditionalStep:new(
      self,
      default,
      "Go down the stairs south-west of the archaeologists, kill the scabarites for notes, and click each note to copy the page into your research book until you have 4 different ones. Then go back to the archaeologists."
    )

    cond:addStep(self.notesReq, NpcStep:new(self, "Go back and talk to the archaeologists.", archs, self.archLoc))

    cond:addStep(
      ZoneRequirement:new(self.archZone),
      LocStep:new(self, "Go down the stairs.", id.Loc.SCAB_SWAMP_PILLAR_JUMP, C(1, 53, 43, 28, 51))
    )
    self.step460 = cond
  end

  do
    local scabKey = ItemRequirement:new("Scabarite Key", id.Obj.SCAB_KEY_COPY)
    local default = LocStep:new(self, "Go north and down the stairs into the dungeon.", id.Loc.SCAB_DUNGEON_ENTRANCE, C(1, 53, 44, 19, 32))
      :addRequirements(scabKey)
    local cond = ConditionalStep:new(self, default, "Go north and down the stairs into the dungeon.")
    cond:addStep(Logic.NOT(scabKey), NpcStep:new(self, "Talk with the archaeologists to receive another key.", archs, self.archLoc))

    self.step475 = cond
  end

  do
    local txt =
      "[READ FIRST] This section is a race against time and you can fail the challenges. It is possible that you empty the logs storage box when failing them, so bringing your own logs might be necessary. You can only use logs that are lightable at your firemaking level minus 20. Speak to the Golem (not highlighted) to continue."
    local default = Step:new(self, txt)
    local cond = ConditionalStep:new(self, default, txt)
    cond:addStep(
      ZoneRequirement:new(self.dungeon, true),
      LocStep:new(self, "Enter the dungeon.", id.Loc.SCAB_DUNGEON_ENTRANCE, C(1, 53, 44, 19, 32))
    )

    self.step510 = cond
  end

  self.step515 = DungeonStep:new(self, ZoneRequirement:new(self.dungeon, true), self.logsRecommended)

  do
    local scabHP = { id.NPC.SCAB_HP, id.NPC.SCAB_HP_COMBAT_MAGIC }
    local default = NpcStep:new(
      self,
      "Go to the north-western room while avoiding the traps along the way and speak to the high priest.",
      scabHP,
      C(1, 52, 144, 40, 46)
    )
      :addDialogStep("Conversion, eh", "I do not fear your pathetic beetle-brained magics", "Try to avoid it, using your Agility skill")
      :addTiles({
        C(1, 52, 144, 35, 28),
        C(1, 52, 144, 35, 29),
        C(1, 52, 144, 40, 25),
        C(1, 52, 144, 41, 25),
        C(1, 52, 144, 53, 47),
        C(1, 52, 144, 53, 48),
        C(1, 52, 144, 55, 33),
        C(1, 52, 144, 56, 33),
        C(1, 53, 144, 24, 36),
        C(1, 53, 144, 25, 36),
      }, { colour = 0xFF0000, fill = 0xFF0000, lineWidth = 2, cross = true, blocksRoute = true })
      :addRoute(
        C(1, 53, 144, 28, 36),
        C(1, 53, 144, 9, 36),
        C(1, 53, 144, 9, 29),
        C(1, 52, 144, 60, 29),
        C(1, 52, 144, 58, 31),
        C(1, 52, 144, 58, 33),
        C(1, 52, 144, 40, 33),
        C(1, 52, 144, 40, 44)
      )
    local cond =
      ConditionalStep:new(self, default, "Go to the north-western room while avoiding the traps along the way and talk to the high priest.")

    cond:addStep(
      Logic.AND(ZoneRequirement:new(self.dungeon, true), Logic.NOT(RegionRequirement:new("region check"))),
      LocStep:new(self, "Enter the dungeon.", id.Loc.SCAB_DUNGEON_ENTRANCE, C(1, 53, 44, 19, 32))
    )

    cond:addStep(
      Logic.AND(RegionRequirement:new("Region check"), VarRequirement:new("SCAB_SANITY", 1)),
      NpcStep:new(self, "Continue the dialogue, and attack them when you can.", scabHP)
        :addDialogStep("By all the deities, what is going on here", "I sense the hand of the Devourer in this.")
    )

    cond:addStep(
      Logic.AND(RegionRequirement:new("Region check"), VarRequirement:new("SCAB_SANITY", 2)),
      NpcStep:new(self, "Continue the dialogue, and attack them when you can.", scabHP)
        :addDialogStep("By all the deities, what is going on here", "Sounds like the Devourer dragged you into heresy for her own ends")
    )

    cond:addStep(
      Logic.AND(RegionRequirement:new("Region check"), VarRequirement:new("SCAB_SANITY", 4)),
      NpcStep:new(self, "Continue the dialogue,and attack them when you can.", scabHP)
        :addDialogStep("Conversion, eh", "I sense the hand of the Devourer in this")
    )

    -- SCAB_SANITY is a 3-bit field, so it can hold values the rounds above don't name
    cond:addStep(
      Logic.AND(RegionRequirement:new("Region check"), VarRequirement:new("SCAB_SANITY", 0, ">")),
      NpcStep:new(self, "Continue the dialogue with the high priest once more.", scabHP)
        :addDialogStep("Conversion, eh", "I sense the hand of the Devourer in this")
    )

    self.step575 = cond
  end

  self.step600 = NpcStep:new(self, "Return to the High Priest in Sophanem.", highPriest, self.templeCentre)
end

function DealingWithScabaras:loadSteps()
  local steps = {}

  steps[0] = self.step0
  steps[100] = self.step100
  steps[150] = self.step150
  steps[200] = self.step200
  steps[215] = self.step215
  steps[225] = self.step225
  -- for some reason step 250 is the same as 225?
  local cp = self.step225:copy()
  self.step225:addSubSteps(cp)
  steps[250] = cp
  steps[300] = self.step300

  steps[350] = self.step350
  local cp2 = self.step350:copy()
  self.step350:addSubSteps(cp2)
  steps[400] = cp2
  steps[450] = self.step450
  steps[460] = self.step460
  steps[475] = self.step475
  steps[510] = self.step510
  steps[515] = self.step515
  -- the vault opening bumps the var mid-objective, so 525 is still the walk to the high priest
  steps[525] = self.step575
  steps[575] = self.step575
  steps[600] = self.step600

  return steps
end

function DealingWithScabaras:getSections()
  return {
    Section:new("Running errands", {
      self.step0,
      self.step100,
      self.step150,
      self.step200,
      self.goShortcut,
      self.addShortcut,
      self.talkArchs,
      self.step225,
      self.step300,
    }, {}, { self.ropeReq }),
    Section:new("Distressing bronze gear", {
      self.step350:getCrateStep(),
      self.step350:getBronzeGatherStep(),
      self.step350:getUgthankiStep(),
      self.step350:getDistressStep(),
      self.step350:getFillPlainStep(),
      self.step350:getArchDistressStep(),
      self.step350:getFillStep(),
      self.step350:getTurnInStep(),
    }, { self.dungReq, self.step350:getBronzeReq(), self.goldenArtefactsReq, self.pyramidTopReq }),
    Section:new("Collecting scabarite notes", { self.step450, self.step460, self.step475 }),
    Section:new("Dungeon puzzles", { self.step510, table.unpack(self.step515:getIndividualSteps()) }, {}, { self.logsRecommended }),
    Section:new("Vault area", { self.step575, self.step600 }, {}, { self.healingReq }),
  }
end

function DealingWithScabaras:getRequiredItems() return self.itemReqs end

function DealingWithScabaras:getSkillRequirements()
  return {
    SkillRequirement:new(SkillType.AGILITY, 50),
    SkillRequirement:new(SkillType.FIREMAKING, 21),
    SkillRequirement:new(SkillType.STRENGTH, 60),
    SkillRequirement:new(SkillType.THIEVING, 60),
  }
end

function DealingWithScabaras:getRecommendedItems() return self.recommendedReqs end

function DealingWithScabaras:getCombatRequirements()
  return {
    Combat:new("High Priest of Scabaras", id.NPC.SCAB_HP, 179),
    Combat:new("Giant scarab, possibly many times", id.NPC.SCAB_SCARAB_BOSS, 92),
    Combat:new("Locust lancers", id.NPC.SCAB_LOCUST_LANCE, 77),
    Combat:new("Locust rangers", id.NPC.SCAB_LOCUST_BOW, 77),
    Combat:new("Scabaras lancers", id.NPC.SCAB_INSECTOID_LANCER, 77),
    Combat:new("Scabaras rangers", id.NPC.SCAB_INSECTOID_ARCHER, 77),
    Combat:new("Mummies", { id.NPC.SCAB_MUMMY_2, id.NPC.SCAB_MUMMY_5, id.NPC.SCAB_MUMMY_3, id.NPC.SCAB_MUMMY_4 }, 74),
    Combat:new(
      "Skeletons",
      { id.NPC.SCAB_SKELETON_1, id.NPC.SCAB_SKELETON_2, id.NPC.SCAB_SKELETON_3, id.NPC.SCAB_SKELETON_4, id.NPC.SCAB_SKELETON_5 },
      70
    ),
    Combat:new("Dried zombies", { id.NPC.SCAB_ZOMBIE, id.NPC.SCAB_ZOMBIE_2, id.NPC.SCAB_ZOMBIE_3 }, 67),
  }
end

function DealingWithScabaras:getRewards()
  return {
    Reward.questPoints(1),
    Reward.experience(SkillType.STRENGTH, 7000),
    Reward.experience(SkillType.AGILITY, 7000),
    Reward.experience(SkillType.PRAYER, 7000),
    Reward.experience(SkillType.THIEVING, 7000),
    Reward.unlock("The ability to craft an enchanted water tiara"),
  }
end

return DealingWithScabaras
