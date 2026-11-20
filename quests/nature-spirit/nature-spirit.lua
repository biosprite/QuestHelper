local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local DREZEL_AT = wp(3440, 9895, 0)
local FILLIMAN_AT = wp(3440, 3336, 0)
local SPIRIT_AT = wp(2272, 5338, 0)
local GROTTO_TREE_AT = wp(3439, 3338, 0)
local GROTTO_AT = wp(2271, 5340, 0)
local LOGS_AT = wp(3422, 3337, 0)
local FUNGUS_LOG_AT = wp(3426, 3332, 0)
local FAITH_STONE_AT = wp(3440, 3335, 0)
local SWAMP_GATE_AT = wp(3443, 3458, 0)

local DREZEL = { id.NPC.PRIESTPERILTRAPPEDMONK2, id.NPC.PRIESTPERILTRAPPEDMONK_MULTICHILD }
local MAUSOLEUM_ENTRANCE = { id.Loc.PATERDOMUS_MISTHALIN_ENTRY_TRAPDOOR_CLOSED, id.Loc.PATERDOMUS_MISTHALIN_ENTRY_TRAPDOOR_OPEN }
local SWAMP_GATE = { id.Loc.MORTMYRE_METALGATECLOSED_L, id.Loc.MORTMYRE_METALGATECLOSED_R }
local GROTTO_TREE = { id.Loc.NATURE_SPIRIT_GROTTO_MULTI, id.Loc.NATURE_SPIRIT_GROTTO_SEARCH, id.Loc.NATURE_SPIRIT_GROTTO }
local FILLIMAN = id.NPC.NATURE_SPIRIT_FILLIMAN
local GROTTO_SPIRIT = { id.NPC.NATURE_SPIRIT_FILLIMAN_GROTTO, FILLIMAN }
local FUNGI_ON_LOG = {
  id.Loc.LOG_DRUIDICSPIRIT2,
  id.Loc.LOG_DRUIDICSPIRIT2_VAR1,
  id.Loc.LOG_DRUIDICSPIRIT2_VAR2,
}
local FILLIMAN_CHAT = { "How long have you been a ghost?", "How can I help?" }

---@class NatureSpirit: QuestHelper
local NatureSpirit = QuestHelper:new("Nature Spirit", "NATURE_SPIRIT")

function NatureSpirit:setupZones()
  self.mausoleum = Zone:new(wp(3401, 9878, 0), wp(3445, 9909, 0))
  self.mortMyre = Zone:new(wp(3410, 3270, 0), wp(3535, 3457, 0))
  self.grottoIsland = Zone:new(wp(3436, 3330, 0), wp(3446, 3344, 0))
  self.faithStone = Zone:new(FAITH_STONE_AT)
  self.grotto = Zone:new(wp(2240, 5312, 0), wp(2303, 5375, 0))
end

function NatureSpirit:setupRequirements()
  self.ghostspeakAmulet = ItemRequirement:new("Ghostspeak amulet", { id.Obj.AMULET_OF_GHOSTSPEAK, id.Obj.AMULET_OF_GHOSTSPEAK_ENCHANTED })
  self.silverSickle = ItemRequirement:new("Silver sickle", id.Obj.SILVER_SICKLE):setHighlightInInventory(true):setTooltip(
    "Buy one from the Grand Exchange, or craft one at a furnace with 18 Crafting, a silver bar and a sickle mould after helping Filliman."
  )
  self.itemReqs = { self.ghostspeakAmulet, self.silverSickle }
  self.ghostspeakWorn = self.ghostspeakAmulet:copy():equipped():setHighlightInInventory(true)
  self.mirror = ItemRequirement:new("Mirror", id.Obj.MIRROR)
  self.journal = ItemRequirement:new("Journal", id.Obj.FILLIMAN_JOURNAL)
  self.druidicSpell = ItemRequirement:new("Druidic spell", id.Obj.BLOOM_SPELL):setHighlightInInventory(true)
  self.usedSpell = ItemRequirement:new("A used spell", id.Obj.USED_BLOOM_SPELL):setHighlightInInventory(true)
  self.fungus = ItemRequirement:new("Mort myre fungus", id.Obj.MORTMYREMUSHROOM):setHighlightInInventory(true)
  self.blessedSickle = ItemRequirement:new("Silver sickle (b)", id.Obj.SILVER_SICKLE_BLESSED):setHighlightInInventory(true)
  self.druidPouch = ItemRequirement:new("Druid pouch", { id.Obj.DRUID_POUCH_EMPTY, id.Obj.DRUID_POUCH }):setHighlightInInventory(true)
  self.chargedPouch = ItemRequirement:new("Filled druid pouch", id.Obj.DRUID_POUCH):setHighlightInInventory(true)
  self.threeFungi = self.fungus:copy():quantity(3)
  self.rewardSlots = FreeInventorySlotRequirement:new(3)

  self.inMausoleum = ZoneRequirement:new(self.mausoleum)
  self.inMortMyre = ZoneRequirement:new(self.mortMyre)
  self.onGrottoIsland = ZoneRequirement:new(self.grottoIsland)
  self.fillimanNearby = NpcRequirement:new("Filliman nearby", FILLIMAN)
  self.onFaithStone = ZoneRequirement:new(self.faithStone)
  self.inGrotto = ZoneRequirement:new(self.grotto)
  self.fungusOnLog = LocRequirement:new("Fungi on log", FUNGI_ON_LOG):addCoords(FUNGUS_LOG_AT)
  self.bloomedLogsNearby = LocRequirement:new("Fungi on nearby logs", FUNGI_ON_LOG):addRange(12, LOGS_AT)
  self.visibleGhast = NpcRequirement:new("Attackable ghast nearby", id.NPC.GHAST_VIS, self.mortMyre)
  self.spiritNearby = NpcRequirement:new("Nature Spirit nearby", GROTTO_SPIRIT, self.grotto)
  self.pouchOnGround = GroundItemRequirement:new(id.Obj.DRUID_POUCH_EMPTY, self.grotto)
  self.noPrayer = VarRequirement:new("PRAYER_POINTS", 0)

  self.skillReqs = {
    SkillRequirement:new(SkillType.CRAFTING, 18, true):setNote("To craft a silver sickle"):ironman(),
    SkillRequirement:new(SkillType.SMITHING, 20, true):setNote("To smelt a silver bar"):ironman(),
    SkillRequirement.either(SkillRequirement:new(SkillType.MINING, 20, true), SkillRequirement:new(SkillType.DIVINATION, 22, true))
      :setNote("To mine silver ore, or transmute it from iron ore")
      :ironman(),
  }
end

function NatureSpirit:setupSteps()
  self.enterMausoleum = LocStep:new(self, "Enter the mausoleum north of Paterdomus.", MAUSOLEUM_ENTRANCE)
  self.talkToDrezel = NpcStep:new(self, "Talk to Drezel in the eastern passage beneath Paterdomus.", DREZEL, DREZEL_AT):addDialogStep(
    "Talk about something else.",
    "Is there anything else interesting to do around here?",
    "Accept quest",
    "Yes, I'll go and look for him.",
    "Yes, I'm sure."
  )
  self.talkToDrezel:addSubSteps(self.enterMausoleum)

  self.passHolyBarrier =
    LocStep:new(self, "Pass through the holy barrier south of Drezel.", id.Loc.PIP_UNDERGROUND_WALL_SIDE_WITHPORTAL, wp(3440, 9886, 0))
  self.enterSwamp = LocStep:new(self, "Open the gate into Mort Myre Swamp, south of Paterdomus.", SWAMP_GATE, SWAMP_GATE_AT)
  self.jumpToIsland =
    LocStep:new(self, "Head south through Mort Myre and jump onto the grotto island.", id.Loc.DRUIDJUMP_LOC, wp(3441, 3329, 0))
  self.startQuest = ConditionalStep:new(self, self.enterMausoleum):addStep(self.inMausoleum, self.talkToDrezel)
  local firstTrip =
    ConditionalStep:new(self, self.enterSwamp):addStep(self.inMausoleum, self.passHolyBarrier):addStep(self.inMortMyre, self.jumpToIsland)
  self.travelToGrotto = ConditionalStep:new(self, self.enterSwamp:copy())
    :addStep(self.inMausoleum, self.passHolyBarrier:copy())
    :addStep(self.inMortMyre, self.jumpToIsland:copy())

  self.searchBench = LocStep:new(self, "Search the bench for a mirror.", id.Loc.DRUID_BENCH, wp(3437, 3337, 0))
  self.searchTree = LocStep:new(self, "Search the grotto tree for Filliman's journal.", GROTTO_TREE, GROTTO_TREE_AT)
  self.equipAmulet = DetailedStep:new(self, "Equip your ghostspeak amulet.", nil, self.ghostspeakWorn)
  self.callFilliman = LocStep:new(self, "Try to enter the grotto tree to call Filliman.", GROTTO_TREE, GROTTO_TREE_AT)
    :addDialogStep(table.unpack(FILLIMAN_CHAT))
  self.talkToFilliman = NpcStep:new(self, "Talk to Filliman Tarlock.", FILLIMAN, FILLIMAN_AT, self.ghostspeakWorn)
    :addDialogStep(table.unpack(FILLIMAN_CHAT))
  self.talkToFilliman:addSubSteps(self.equipAmulet, self.callFilliman)
  self.showMirror = NpcStep:new(
    self,
    "Talk to Filliman with the mirror and his journal in your backpack.",
    FILLIMAN,
    FILLIMAN_AT,
    self.mirror,
    self.journal,
    self.ghostspeakWorn
  ):addDialogStep(table.unpack(FILLIMAN_CHAT))
  self.giveJournal =
    NpcStep:new(self, "Talk to Filliman with his journal in your backpack.", FILLIMAN, FILLIMAN_AT, self.journal, self.ghostspeakWorn)
      :addDialogStep(table.unpack(FILLIMAN_CHAT))
  self.helpFilliman = NpcStep:new(self, "Talk to Filliman about becoming a nature spirit.", FILLIMAN, FILLIMAN_AT, self.ghostspeakWorn)
    :addDialogStep(table.unpack(FILLIMAN_CHAT))
  self.returnToDrezel = NpcStep:new(self, "Return to Drezel to be blessed.", DREZEL, DREZEL_AT)
    :addDialogStep("Talk about something else.", "Yes, please")

  local function prepareToTalk(step, text)
    return ConditionalStep:new(self, step, text)
      :addStep(Logic.NOT(self.onGrottoIsland), self.travelToGrotto)
      :addStep(Logic.NOT(self.ghostspeakWorn), self.equipAmulet)
      :addStep(Logic.NOT(self.fillimanNearby), self.callFilliman)
  end

  self.investigateGrotto = ConditionalStep:new(self, prepareToTalk(self.talkToFilliman))
    :addStep(Logic.NOT(self.mirror), self.searchBench)
    :addStep(Logic.NOT(self.journal), self.searchTree)
  self.findGrotto = ConditionalStep:new(self, firstTrip):addStep(self.onGrottoIsland, self.investigateGrotto)
  self.proveFillimanIsDead = prepareToTalk(
    ConditionalStep:new(self, self.showMirror)
      :addStep(Logic.NOT(self.mirror), self.searchBench)
      :addStep(Logic.NOT(self.journal), self.searchTree),
    "Talk to Filliman with the mirror and his journal in your backpack."
  )
  self.returnJournal = prepareToTalk(
    ConditionalStep:new(self, self.giveJournal):addStep(Logic.NOT(self.journal), self.searchTree),
    "Talk to Filliman with his journal in your backpack."
  )
  self.offerHelp = prepareToTalk(self.helpFilliman, "Talk to Filliman about becoming a nature spirit.")

  self.jumpOffIsland = LocStep:new(self, "Jump off the south side of the island.", id.Loc.DRUIDJUMP_LOC, wp(3440, 3331, 0))
    :addCoords({ wp(3440, 3331, 0), wp(3441, 3331, 0) })
  self.leaveSwamp = LocStep:new(self, "Leave Mort Myre through the northern gate.", SWAMP_GATE, SWAMP_GATE_AT)
  self.enterEasternMausoleum =
    LocStep:new(self, "Enter the mausoleum west of the path to Canifis.", id.Loc.MYQ7_PATERDOMUS_TUNNEL_ENTRANCE, wp(3422, 3485, 0))
  self.getBlessed = ConditionalStep:new(self, self.enterEasternMausoleum, "Return to Drezel to be blessed.")
    :addStep(self.inMausoleum, self.returnToDrezel)
    :addStep(self.onGrottoIsland, self.jumpOffIsland)
    :addStep(self.inMortMyre, self.leaveSwamp)
  self.teleportToFilliman = NpcStep:new(self, "Ask Drezel to teleport you to Filliman.", DREZEL, DREZEL_AT)
    :addDialogStep("Talk about something else.", "Yes, please")
  self.exitGrotto = LocStep:new(self, "Exit the grotto.", id.Loc.UNDERGROUND_ROOTWALL_DOOR, wp(2272, 5333, 0))

  local function nearTheLogs(step)
    return ConditionalStep:new(self, self.travelToGrotto)
      :addStep(self.inMausoleum, self.teleportToFilliman)
      :addStep(self.inGrotto, self.exitGrotto)
      :addStep(self.onGrottoIsland, self.jumpOffIsland)
      :addStep(self.inMortMyre, step)
  end

  self.askForSpell = NpcStep:new(self, "Ask Filliman for another druidic spell.", FILLIMAN, FILLIMAN_AT, self.ghostspeakWorn)
    :addDialogStep("Could I have another bloom scroll please?")
  self.getAnotherSpell = prepareToTalk(self.askForSpell)
  self.castSpell =
    DetailedStep:new(self, "Cast the druidic spell beside the rotting log west of the island.", wp(3426, 3331, 0), self.druidicSpell)
  self.bloomLog = ConditionalStep
    :new(self, nearTheLogs(self.castSpell), "Cast the druidic spell beside the rotting log west of the island.")
    :addStep(self.inMausoleum, self.teleportToFilliman)
    :addStep(Logic.NOT(self.druidicSpell), self.getAnotherSpell)
  self.pickFungus = LocStep:new(self, "Pick the fungus from the log.", FUNGI_ON_LOG, FUNGUS_LOG_AT)
  self.harvestFungus = ConditionalStep:new(self, self.bloomLog, "Pick the fungus from the log."):addStep(self.fungusOnLog, self.pickFungus)
  self.showFungus = NpcStep:new(self, "Show the fungus to Filliman.", FILLIMAN, FILLIMAN_AT, self.fungus, self.ghostspeakWorn)
  self.returnFungus = ConditionalStep:new(self, self.harvestFungus, "Show the fungus to Filliman.")
    :addStep(self.fungus, prepareToTalk(self.showFungus))

  self.useFungusOnStone =
    LocStep:new(self, "Use the fungus on the western yellow stone.", id.Loc.STONEDISC_DS_NATURE, wp(3439, 3336, 0), self.fungus)
  self.useSpellOnStone =
    LocStep:new(self, "Use the used spell on the eastern grey stone.", id.Loc.STONEDISC_DS_SPIRIT, wp(3441, 3336, 0), self.usedSpell)
  self.standOnStone = DetailedStep:new(self, "Stand on the southern orange stone.", FAITH_STONE_AT):addTileMarkers(FAITH_STONE_AT)
  self.finishRitual = NpcStep:new(self, "Tell Filliman you've solved the puzzle. Stay on the stone.", FILLIMAN, FILLIMAN_AT)
    :addDialogStep("I think I've solved the puzzle!")
  local ritualSolution = ConditionalStep:new(self, self.standOnStone)
    :addStep(self.fungus, self.useFungusOnStone)
    :addStep(self.usedSpell, self.useSpellOnStone)
    :addStep(self.onFaithStone, self.finishRitual)
  self.stoneRitual = PuzzleWrapperStep:new(self, ritualSolution, DetailedStep:new(self, "Solve Filliman's stone ritual.", FAITH_STONE_AT))
  self.performRitual = prepareToTalk(self.stoneRitual, "Solve Filliman's stone ritual.")

  self.enterGrotto = LocStep:new(self, "Enter the grotto tree.", GROTTO_TREE, GROTTO_TREE_AT)
  self.returnToGrotto = ConditionalStep:new(self, self.travelToGrotto)
    :addStep(self.inMausoleum, self.teleportToFilliman)
    :addStep(self.onGrottoIsland, self.enterGrotto)
  self.goInsideGrotto = ConditionalStep:new(self, self.returnToGrotto, "Enter the grotto tree.")

  local function insideGrotto(step, text) return ConditionalStep:new(self, self.returnToGrotto, text):addStep(self.inGrotto, step) end

  self.searchGrotto = LocStep:new(self, "Search the grotto in the centre.", id.Loc.DRUIDIC_SPIRIT_GROTTO, GROTTO_AT)
    :addDialogStep("Ok, thanks.")
  self.transformFilliman = insideGrotto(self.searchGrotto, "Search the grotto in the centre.")
  self.bringSickle = NpcStep:new(self, "Bring a silver sickle to the Nature Spirit.", GROTTO_SPIRIT, SPIRIT_AT, self.silverSickle)
    :addDialogStep("Ok, thanks.")
  self.obtainSickle = DetailedStep:new(self, "Obtain a silver sickle.", nil, self.silverSickle)

  local function withSickle(step, text)
    return ConditionalStep:new(self, self.obtainSickle, text):addStep(self.silverSickle, insideGrotto(step))
  end

  local handOverSickle = ConditionalStep:new(self, self.searchGrotto):addStep(self.spiritNearby, self.bringSickle)
  self.blessSickle = withSickle(handOverSickle, "Bring a silver sickle to the Nature Spirit.")
  self.dipSickle =
    LocStep:new(self, "Dip a silver sickle in the grotto water to bless it.", id.Loc.DRUIDIC_SPIRIT_GROTTO, GROTTO_AT, self.silverSickle)
  self.replaceSickle = withSickle(self.dipSickle)
  self.askForPouch = NpcStep:new(self, "Talk to the Nature Spirit for a druid pouch.", GROTTO_SPIRIT, SPIRIT_AT)
  self.takePouch = ObjStep:new(self, "Pick up the druid pouch.", id.Obj.DRUID_POUCH_EMPTY, SPIRIT_AT)
  local collectPouch =
    ConditionalStep:new(self, self.searchGrotto):addStep(self.pouchOnGround, self.takePouch):addStep(self.spiritNearby, self.askForPouch)
  self.getPouch = insideGrotto(collectPouch)

  self.bloomSickle = DetailedStep:new(self, "Bloom your blessed sickle beside the logs west of the island.", LOGS_AT, self.blessedSickle)
  self.pickThreeFungi = LocStep:new(self, "Pick three fungi from the logs.", FUNGI_ON_LOG, LOGS_AT, self.threeFungi)
  self.fillPouch = DetailedStep:new(self, "Fill your druid pouch with the fungi.", nil, self.druidPouch, self.threeFungi)
  self.restorePrayer = DetailedStep:new(self, "Restore some Prayer points before blooming.")
  local gatherFungi = ConditionalStep:new(self, self.bloomSickle)
    :addStep(self.bloomedLogsNearby, self.pickThreeFungi)
    :addStep(self.noPrayer, self.restorePrayer)
  self.preparePouch = ConditionalStep:new(self, nearTheLogs(gatherFungi)):addStep(self.threeFungi, self.fillPouch)

  local function withGhastSupplies(step, text)
    return ConditionalStep:new(self, step, text)
      :addStep(Logic.NOT(self.blessedSickle), self.replaceSickle)
      :addStep(Logic.NOT(self.druidPouch), self.getPouch)
  end

  self.fillDruidPouch = withGhastSupplies(self.preparePouch, "Fill your druid pouch with the fungi.")
  self.invokeGhast = NpcStep:new(self, "Invoke a ghast.", id.NPC.GHAST_INVIS, LOGS_AT, self.chargedPouch)
  self.attackGhast = NpcStep:new(self, "Kill the visible ghast.", id.NPC.GHAST_VIS, LOGS_AT)
  local fightGhasts = ConditionalStep:new(self, self.invokeGhast)
    :addStep(self.visibleGhast, self.attackGhast)
    :addStep(Logic.NOT(self.chargedPouch), self.preparePouch)
  self.killGhasts = withGhastSupplies(nearTheLogs(fightGhasts), "Invoke and kill three ghasts.")

  self.finishQuest = NpcStep:new(self, "Talk to the Nature Spirit to finish the quest.", GROTTO_SPIRIT, SPIRIT_AT, self.rewardSlots)
  local searchGrottoToFinish = LocStep:new(self, "Search the grotto to call the Nature Spirit.", id.Loc.DRUIDIC_SPIRIT_GROTTO, GROTTO_AT)
  local claimRewards = ConditionalStep:new(self, searchGrottoToFinish):addStep(self.spiritNearby, self.finishQuest)
  self.returnToSpirit = insideGrotto(claimRewards, "Return to the Nature Spirit to finish the quest.")
end

function NatureSpirit:loadSteps()
  return {
    [0] = self.startQuest,
    [5] = self.findGrotto,
    [10] = self.findGrotto,
    [15] = self.findGrotto,
    [20] = self.proveFillimanIsDead,
    [25] = self.returnJournal,
    [30] = self.offerHelp,
    [35] = self.getBlessed,
    [40] = self.bloomLog,
    [45] = self.harvestFungus,
    [50] = self.returnFungus,
    [55] = self.performRitual,
    [60] = self.goInsideGrotto,
    [65] = self.transformFilliman,
    [70] = self.blessSickle,
    [75] = self.fillDruidPouch,
    [80] = self.fillDruidPouch,
    [85] = self.fillDruidPouch,
    [90] = self.killGhasts,
    [95] = self.killGhasts,
    [100] = self.killGhasts,
    [105] = self.returnToSpirit,
  }
end

function NatureSpirit:getCombatRequirements() return { Combat:new("3 Ghasts", id.NPC.GHAST_VIS, 35) } end

function NatureSpirit:getRequiredItems() return self.itemReqs end

function NatureSpirit:getSkillRequirements() return self.skillReqs end

function NatureSpirit:getSections()
  return {
    Section:new("Getting started", { self.talkToDrezel, self.passHolyBarrier, self.enterSwamp, self.jumpToIsland }),
    Section:new("The ghost of the grotto", {
      self.searchBench,
      self.searchTree,
      self.talkToFilliman,
      self.proveFillimanIsDead,
      self.returnJournal,
      self.offerHelp,
    }),
    Section:new("Becoming a nature spirit", {
      self.getBlessed,
      self.bloomLog,
      self.harvestFungus,
      self.returnFungus,
      self.performRitual,
      self.goInsideGrotto,
      self.transformFilliman,
    }),
    Section:new("Killing the ghasts", {
      self.blessSickle,
      self.fillDruidPouch,
      self.killGhasts,
    }, { self.blessedSickle, self.druidPouch }),
    Section:new("Finishing up", { self.returnToSpirit }),
  }
end

function NatureSpirit:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.CRAFTING, 3000, true),
    Reward:experience(SkillType.DEFENCE, 2000, true),
    Reward:experience(SkillType.HITPOINTS, 2000, true),
    Reward:new(
      "Access to Mort Myre Swamp through the gate, which also allows easier access to Mort'ton and the Barrows activity as well as most of Southern Morytania"
    ),
    Reward:new("3 apple pies and 3 meat pies unless they were rotted by the Ghasts"),
    Reward:new("Access to Altar of Nature, where you can replenish and temporarily boost your prayer points by twenty"),
    Reward:new("Access to the Summoning Supplies (Wishing well) shop"),
    Reward:new("Ability to craft silver sickles"),
    Reward:new("Ability to fight Ghasts by using druid pouches"),
    Reward:new("If you lose your blessed sickle you can regain it by dipping a sickle in the Altar of Nature"),
  }
end

return NatureSpirit
