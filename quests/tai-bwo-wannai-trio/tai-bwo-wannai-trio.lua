--[[
To reset:

!setvar TBWT_MAIN 0
!setvar TBWT_LUBUFU 0
!setvar TBWT_TAMAYU 0
!setvar TBWT_TIADECHE 0
!setvar TBWT_TINSAY 0

Items:
!give net
!give steel_spear
!give 4dose1agility

Skills:

!skillsetlevel agility 15
!skillsetlevel cooking 30
!skillsetlevel fishing 65

Required quests:

!setvar junglepotion 13
--]]

local CombatEncounter = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local IronmanRequirement = require("src/requirements/ironman")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local loc_CookingFire = { id = id.Loc.FIRE, loc = wp(2790, 3048) }
local var_Lubufu = "TBWT_LUBUFU"
local var_Tamayu = "TBWT_TAMAYU"
local var_Tiadeche = "TBWT_TIADECHE"
local var_Tinsay = "TBWT_TINSAY"
local npc = {
  Tamayu = { id = id.NPC.TBWT_TAMAYU_MULTINPC_JUNGLE, loc = wp(2847, 3047) },
  Tiadeche = { id = id.NPC.TBWT_TIADECHE_MULTINPC_SHORE, loc = wp(2912, 3118) },
  Tinsay = { id = id.NPC.TBWT_TINSAY_MULTINPC_ISLAND, loc = wp(2765, 2977) },
}
local obj = {
  BurntJogreBones = { id = id.Obj.TBWT_BURNT_JOGRE_BONES },
  JogreBones = { id = id.Obj.TBWT_JOGRE_BONES },
  KarambwanVesselBoth = { id = { id.Obj.TBWT_KARAMBWAN_VESSEL, id.Obj.TBWT_KARAMBWAN_VESSEL_LOADED_WITH_KARAMBWANJI } },
  MonkeyCorpse = { id = id.Obj.TBWT_MONKEY_CORPSE },
  RawKarambwanji = { id = id.Obj.TBWT_RAW_KARAMBWANJI },
}

---@class TaiBwoWannaiTrio: QuestHelper
---@field reqs table<string, any>
local TaiBwoWannaiTrio = QuestHelper:new("Tai Bwo Wannai Trio", "TAI_BWO_WANNAI_TRIO")

---@return nil
function TaiBwoWannaiTrio:setupRequirements()
  self.reqs = {
    combatreq_Jogre = CombatEncounter:new("Jogre", { id.NPC.JOGRE, id.NPC.JOGRE2, id.NPC.JOGRE3 }, 57),
    combatreq_Monkey = CombatEncounter:new("Monkey", id.NPC.MONKEY, 3),
    distancereq_Zembo = DistanceRequirement:new("", wp(2926, 3146), 7),
    ifacereq_Shop = WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true, false),
    objreq_Karambwanji22 = ItemRequirement:new("Raw karambwanji", obj.RawKarambwanji.id, 22):setObtainableDuringQuest(),
    locreq_BurningBones = LocRequirement:new("", id.Loc.BONES_IN_PASTE_FIRE),
    locreq_MusaPointGateClosed = LocRequirement:new("", { id.Loc.FAI_VARROCK_MEMBER_GATEL, id.Loc.FAI_VARROCK_MEMBER_GATER }),
    objreq_AgilityPotion = ItemRequirement:new("Agility potion (4)", id.Obj._4DOSE1AGILITY),
    objreq_Banana = ItemRequirement:new("Banana", id.Obj.BANANA):setHighlightInInventory(),
    objreq_BananaRum = ItemRequirement:new("Banana in rum", id.Obj.TBWT_SLICED_BANANA_IN_KARAMJA_RUM),
    objreq_BurntJogreBones = ItemRequirement:new("Burnt jogre bones", obj.BurntJogreBones.id),
    objreq_BurntJogreBonesGround = GroundItemRequirement:new(obj.BurntJogreBones.id),
    objreq_Coins4 = ItemRequirement:new("Coins", id.Obj.COINS, 4):includeMoneyPouch(),
    objreq_Coins30 = ItemRequirement:new("Coins", id.Obj.COINS, 30):includeMoneyPouch(),
    objreq_CookedMarinatedJogreBones = ItemRequirement:new("Marinated jogre bones", id.Obj.TBWT_BURNT_JOGRE_BONES_MARINATED_IN_KARAMBWANJI),
    objreq_CraftingManual = ItemRequirement:new("Crafting manual", id.Obj.TBWT_CRAFTING_MANUAL),
    objreq_EmptyKarambwanVessel = ItemRequirement:new("Empty karambwan vessel", id.Obj.TBWT_KARAMBWAN_VESSEL):setHighlightInInventory(),
    objreq_FairyRingStaff = ItemRequirement:new(
      "Dramen or Lunar staff for Fairy Rings",
      { id.Obj.DRAMEN_STAFF, id.Obj.LUNAR_MOONCLAN_LIMINAL_STAFF }
    ),
    objreq_JogreBones = ItemRequirement:new("Jogre bones", obj.JogreBones.id):setObtainableDuringQuest(),
    objreq_JogreBonesFloor = GroundItemRequirement:new(obj.JogreBones.id),
    objreq_Karambwanji = ItemRequirement:new("Raw karambwanji", obj.RawKarambwanji.id):setHighlightInInventory(),
    objreq_Karambwanji20 = ItemRequirement:new("Raw karambwanji", obj.RawKarambwanji.id, 20),
    objreq_KarambwanjiPaste = ItemRequirement:new("Karambwanji paste", id.Obj.TBWT_RAW_KARAMBWANJI_PASTE):setHighlightInInventory(),
    objreq_KarambwanVesselFloor = GroundItemRequirement:new(obj.KarambwanVesselBoth.id),
    objreq_KarambwanVesselFull = ItemRequirement:new("Loaded karambwan vessel", id.Obj.TBWT_KARAMBWAN_VESSEL_LOADED_WITH_KARAMBWANJI),
    objreq_KarambwanVesselx1 = ItemRequirement:new("Karambwan vessel", obj.KarambwanVesselBoth.id),
    objreq_KarambwanVesselx2 = ItemRequirement:new("", obj.KarambwanVesselBoth.id, 2),
    objreq_MonkeyCorpse = ItemRequirement:new("Monkey corpse", obj.MonkeyCorpse.id):setHighlightInInventory(),
    objreq_MonkeyCorpseFloor = GroundItemRequirement:new(obj.MonkeyCorpse.id),
    objreq_MonkeySkin = ItemRequirement:new("Monkey skin", id.Obj.TBWT_MONKEY_SKIN):setHighlightInInventory(),
    objreq_PastyJogreBones = ItemRequirement:new("Pasty jogre bones", id.Obj.TBWT_BURNT_JOGRE_BONES_IN_RAW_KARAMBWANJI_PASTE),
    objreq_PestleAndMortar = ItemRequirement:new("Pestle and mortar", id.Obj.PESTLE_AND_MORTAR):includeToolBelt("TOOLBELT_PESTLE_MORTAR"),
    objreq_PoisonKarambwan = ItemRequirement:new("Poison karambwan", id.Obj.TBWT_POORLY_COOKED_KARAMBWAN),
    objreq_PoisonPaste = ItemRequirement:new("Karambwan paste (poison)", id.Obj.TBWT_POISONOUS_KARAMBWAN_PASTE),
    objreq_PoisonSpear = ItemRequirement:new("Poisoned spear", {
      id.Obj.TBWT_IRON_SPEAR_KP,
      id.Obj.TBWT_STEEL_SPEAR_KP,
      id.Obj.TBWT_MITHRIL_SPEAR_KP,
      id.Obj.TBWT_ADAMANT_SPEAR_KP,
      id.Obj.TBWT_RUNE_SPEAR_KP,
      id.Obj.TBWT_DRAGON_SPEAR_KP,
    }),
    objreq_RawKarambwan = ItemRequirement:new("Raw karambwan", id.Obj.TBWT_RAW_KARAMBWAN),
    objreq_Rum = ItemRequirement:new("Karamjan rum", id.Obj.KARAMJA_RUM):setObtainableDuringQuest(),
    objreq_Seaweed = ItemRequirement:new("Seaweed", id.Obj.SEAWEED):setObtainableDuringQuest(),
    objreq_SeaweedSandwich = ItemRequirement:new("Seaweed sandwich", id.Obj.TBWT_SEAWEED_IN_MONKEY_SKIN_SANDWICH),
    objreq_SlicedBanana = ItemRequirement:new("Sliced banana", id.Obj.TBWT_SLICED_BANANA):setObtainableDuringQuest(),
    objreq_SmallFishingNet = ItemRequirement:new("Small fishing net", id.Obj.NET):includeToolBelt("TOOLBELT_SMALL_NET"),
    objreq_Spear = ItemRequirement:new(
      "Spear (iron, steel, mithril, adamant, rune, or dragon)",
      { id.Obj.IRON_SPEAR, id.Obj.STEEL_SPEAR, id.Obj.MITHRIL_SPEAR, id.Obj.ADAMANT_SPEAR, id.Obj.RUNE_SPEAR, id.Obj.DRAGON_SPEAR }
    ),
    questreq_Fairy3 = QuestRequirement:new("FAIRY_TALE_III", ""),
    req_Food = Requirement:new("Food"):setGearPreference("food"),
    req_IsIronman = IronmanRequirement:new(),
    req_Weapons = Requirement:new("Combat gear"):setGearPreference("combat"),
    skillreq_Agility = SkillRequirement:new(SkillType.AGILITY, 15, false, "15 Agility"),
    skillreq_Attack99 = SkillRequirement:new(SkillType.ATTACK, 99, false, "99 Attack"),
    skillreq_AttackStrength130 = Requirement:new("combined level 130 across Attack and Strength"),
    skillreq_Cooking = SkillRequirement:new(SkillType.COOKING, 30, false, "30 Cooking"),
    skillreq_Firemaking = SkillRequirement:new(SkillType.FIREMAKING, 30, true, "30 Firemaking"),
    skillreq_Fishing5 = SkillRequirement:new(SkillType.FISHING, 5, false, "5 Fishing"),
    skillreq_Fishing65 = SkillRequirement:new(SkillType.FISHING, 65, true, "65 Fishing (recommended)")
      :ironman()
      :setNote("To catch another karambwan if you burn the one you are given during the quest."),
    skillreq_Herblore = SkillRequirement:new(SkillType.HERBLORE, 34, true, "34 Herblore")
      :ironman()
      :setNote("For making an agility potion; it can also be obtained as a drop from certain monsters."),
    skillreq_Strength99 = SkillRequirement:new(SkillType.STRENGTH, 99, false, "99 Strength"),
    textreq_GivenAgilityPotion = DialogRequirement:message("You hand over the agility boosting item To Tamayu."),
    textreq_GivenSpear = DialogRequirement:message("You hand the spear"),
    textreq_ICouldHelp = WidgetTextRequirement:new(
      "interface",
      { id.Interface.CHOICE_V2, id.Interface.CHOICE_V2_OVERLAY, id.Interface.CHOICE_V2_FREM },
      { "I could help collect the bait" },
      true,
      false
    ),
    textreq_WhatDoYouDo = WidgetTextRequirement:new(
      "interface",
      { id.Interface.CHOICE_V2, id.Interface.CHOICE_V2_OVERLAY, id.Interface.CHOICE_V2_FREM },
      { "What do you do?" },
      true,
      false
    ),
    varreq_LubufuBelow3 = VarRequirement:new("TBWT_LUBUFU", 3, "<"),
    varreq_TamayuAtMost3 = VarRequirement:new("TBWT_TAMAYU", 3, "<="),
    varreq_TiadecheAtMost2 = VarRequirement:new("TBWT_TIADECHE", 2, "<="),
    varreq_TinsayAtMost4 = VarRequirement:new("TBWT_TINSAY", 4, "<="),
    varreq_TinsayAtMost6 = VarRequirement:new("TBWT_TINSAY", 6, "<="),
    varreq_UnlockedFairyRings = VarRequirement:new("FAIRY2_QUEENCURE_QUEST", 45, ">="),
    zonereq_CairnIsle = ZoneRequirement:new(Zone:new(wp(2752, 2963), wp(2774, 2992))),
    zonereq_CairnIsleBeforeCrossedBridge = ZoneRequirement:new(Zone:new(wp(2775, 2977), wp(2791, 2982))),
    zonereq_InEastKaramja = ZoneRequirement:new({
      Zone:new(wp(2889, 3087), wp(2894, 3097)),
      Zone:new(wp(2893, 3110), wp(2894, 3120)),
      Zone:new(wp(2895, 3085), wp(2904, 3120)),
      Zone:new(wp(2905, 3077), wp(2944, 3120)),
      Zone:new(wp(2907, 3046), wp(2944, 3076)),
      Zone:new(wp(2910, 2990), wp(2916, 3006)),
      Zone:new(wp(2911, 3031), wp(2916, 3045)),
      Zone:new(wp(2914, 2960), wp(2916, 2989)),
      Zone:new(wp(2917, 3021), wp(2944, 3045)),
      Zone:new(wp(2917, 2950), wp(2949, 3020)),
      Zone:new(wp(2945, 3021), wp(2945, 3032)),
      Zone:new(wp(2945, 3048), wp(2946, 3069)),
      Zone:new(wp(2946, 3021), wp(2947, 3028)),
      Zone:new(wp(2947, 3053)),
      Zone:new(wp(2947, 3060), wp(2948, 3067)),
      Zone:new(wp(2950, 3015), wp(2951, 3017)),
      Zone:new(wp(2950, 2950), wp(2979, 3014)),
      Zone:new(wp(2952, 3015), wp(2954, 3016)),
      Zone:new(wp(2960, 3015), wp(2977, 3017)),
      Zone:new(wp(2962, 3018), wp(2976, 3019)),
      Zone:new(wp(2965, 3020), wp(2972, 3020)),
      Zone:new(wp(2968, 3021), wp(2971, 3021)),
    }),
    zonereq_InMusaPoint = ZoneRequirement:new({
      Zone:new(wp(2816, 3136), wp(2917, 3200)),
      Zone:new(wp(2825, 3201), wp(2853, 3206)),
      Zone:new(wp(2918, 3136), wp(2976, 3180)),
    }),
    zonereq_InTimfrakusHut = ZoneRequirement:new(Zone:new(wp(2778, 3084, 1), wp(2786, 3090, 1))),
  }
  self.reqs.invreq_22SlotsForKarambwanji = FreeSlotsRequirement:new({ self.reqs.objreq_Karambwanji22 })
  self.reqs.objreq_IronmanSpear = Logic.OR(self.reqs.skillreq_Attack99, self.reqs.skillreq_Strength99, self.reqs.skillreq_AttackStrength130)
    :ironman()
    :setNote("For obtaining a spear; alternatively they can be received as drops from certain monsters.")
  self.reqs.req_NeedJogreBones = Logic.AND(
    Logic.NOT(self.reqs.objreq_JogreBones),
    Logic.NOT(self.reqs.objreq_BurntJogreBones),
    Logic.NOT(self.reqs.objreq_BurntJogreBonesGround),
    Logic.NOT(self.reqs.objreq_PastyJogreBones),
    Logic.NOT(self.reqs.objreq_CookedMarinatedJogreBones),
    Logic.NOT(self.reqs.locreq_BurningBones)
  )
end

---@return Requirement[]
function TaiBwoWannaiTrio:getRequiredItems()
  return {
    self.reqs.objreq_SmallFishingNet,
    self.reqs.objreq_PestleAndMortar,
    self.reqs.objreq_AgilityPotion,
    self.reqs.objreq_IronmanSpear,
    self.reqs.objreq_Spear,
    self.reqs.req_Weapons,
    self.reqs.objreq_JogreBones,
    self.reqs.objreq_Karambwanji22,
    self.reqs.objreq_Rum,
    self.reqs.objreq_Seaweed,
    self.reqs.objreq_SlicedBanana,
  }
end

---@return Requirement[]
function TaiBwoWannaiTrio:getRecommendedItems()
  return {
    self.reqs.objreq_FairyRingStaff,
    self.reqs.req_Food,
    self.reqs.skillreq_Firemaking,
  }
end

---@return SkillRequirement[]
function TaiBwoWannaiTrio:getSkillRequirements()
  return {
    self.reqs.skillreq_Agility,
    self.reqs.skillreq_Cooking,
    self.reqs.skillreq_Fishing5,
    self.reqs.skillreq_Fishing65,
    self.reqs.skillreq_Herblore,
  }
end

---@return CombatEncounter[]
function TaiBwoWannaiTrio:getCombatRequirements()
  return {
    self.reqs.combatreq_Jogre,
    self.reqs.combatreq_Monkey,
  }
end

---@return nil
function TaiBwoWannaiTrio:setupSteps()
  local reqs = self.reqs
  -- Helper Steps --
  self.step_TalkToTimfraku = NpcStep:new(self, "Talk to Timfraku.", id.NPC.TBWT_TIMFRAKU, wp(2780, 3090, 1)):addTele()

  self.step_ClimbUpLadder = LocStep
    :new(self, "Climb up the ladder of the house north-west of Tai Bwo Wannai.", id.Loc.LADDER, wp(2782, 3087))
    :setMaxRange(1)
    :addTele()

  self.step_TalkToTimfraku1 = self.step_TalkToTimfraku:copy():addDialogStep("I")

  self.step_Stage0 = ConditionalStep:new(
    self,
    self.step_TalkToTimfraku1,
    "Climb up the ladder of the house north-west of Tai Bwo Wannai and speak to Timfraku to start the quest."
  ):addStep(Logic.NOT(reqs.zonereq_InTimfrakusHut), self.step_ClimbUpLadder)

  self.step_FishKarambwanji = NpcStep:new(
    self,
    "Fish at the pond south of Tai Bwo Wannai until you have 22 raw karambwanji.",
    id.NPC.KARAMJA_KARAMBWANJI_NET,
    wp(2791, 3019)
  )
    :addRequirements(reqs.objreq_SmallFishingNet)
    :addIcon(id.Obj.NET)

  self.step_TalkToLubufu = NpcStep:new(self, "Talk to Lubufu.", id.NPC.TBWT_LUBUFU, wp(2772, 3170)):addTele()

  self.step_FillVessel = Step:new(self, "Use a raw karambwanji on one of the empty vessels.")
    :addRequirements({ reqs.objreq_EmptyKarambwanVessel, reqs.objreq_Karambwanji })

  self.step_CrossLogWestToEast =
    LocStep:new(self, "Cross over the river into eastern Karamja using the log balance.", id.Loc.ZQ_LOGBALANCE, wp(2907, 3049))
      :setMaxRange(1)

  self.step_TalkToTiadeche = NpcStep:new(self, "Talk to Tiadeche on the northern shore.", npc.Tiadeche.id, npc.Tiadeche.loc)
  self.step_TalkToTamayu = NpcStep:new(self, "Talk to Tamayu.", npc.Tamayu.id, npc.Tamayu.loc)
  self.step_ClimbRocksToCairn = LocStep:new(self, "Climb the rocks to Cairn Isle.", id.Loc.ZQCLIMBINGROCKS, wp(2794, 2979))
  self.step_TalkToTinsay = NpcStep:new(self, "Talk to Tinsay.", npc.Tinsay.id, npc.Tinsay.loc):addDialogStep("Yes")

  -- Remaining steps --
  -- Stage 1 Steps
  local guard_ReturnToTimfraku = ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_InTimfrakusHut), self.step_ClimbUpLadder)
  self.step_TalkToTimfraku2 =
    guard_ReturnToTimfraku(self.step_TalkToTimfraku:copy():addDialogStep("Trufitus", "So far"), "Talk to Timfraku.")

  -- Stage 2 Steps
  self.step_TalkToTimfraku3 = guard_ReturnToTimfraku(self.step_TalkToTimfraku:copy():addDialogStep("Accept Quest"), "Talk to Timfraku.")

  -- Stage 3 Steps
  self.step_CrossBridgeBack =
    DetailedStep:new(self, "Surge / dive across the bridge.<br><br>Alternatively Fairy Ring DKP is next to Tiadeche.", wp(2786, 2979))

  self.step_ClimbRocksToCairn2 = self.step_ClimbRocksToCairn:copy():setText("Climb down the rocks.")

  self.step_GiveManualToTiadeche =
    ConditionalStep:new(self, self.step_TalkToTiadeche, "Return to Tiadeche on eastern Karamja and give him the crafting manual.")
      :addStep(reqs.zonereq_CairnIsle, self.step_CrossBridgeBack)
      :addStep(reqs.zonereq_CairnIsleBeforeCrossedBridge, self.step_ClimbRocksToCairn2)
      :addStep(Logic.NOT(reqs.zonereq_InEastKaramja), self.step_CrossLogWestToEast)
      :addRequirements(reqs.objreq_CraftingManual)

  self.step_ClimbDownLadder = LocStep:new(self, "Climb down the ladder.", id.Loc.LADDERTOP_FIX, wp(2782, 3087, 1))
  self.step_LeaveHutGetKarambwanji =
    ConditionalStep:new(self, self.step_FishKarambwanji, "Fish at the pond south of Tai Bwo Wannai until you have 22 raw karambwanji.")
      :addStep(reqs.zonereq_InTimfrakusHut, self.step_ClimbDownLadder)
      :addRequirements(reqs.invreq_22SlotsForKarambwanji)

  self.step_TalkToLubufu2 = self.step_TalkToLubufu
    :copy()
    :addDialogStep("Yes!", "What does Karambwan taste like?")
    :addRequirements(FreeInventorySlotRequirement:new(1))

  self.step_TalkToLubufu1 = self.step_TalkToLubufu
    :copy()
    :addDialogStep(
      "I wasn't going anywhere...",
      "What's a whippersnapper?",
      "Talk about him...",
      "What do you do?",
      "I could help collect the bait.",
      "You sound like you could do with the help."
    )
    :addDialogStepWithExclusion("Who are you?", reqs.textreq_WhatDoYouDo)
    :addDialogStepWithExclusion("What do you use for bait?", reqs.textreq_ICouldHelp)

  self.step_TalkToLubufu3 = self.step_TalkToLubufu:copy():addRequirements(reqs.objreq_Karambwanji20)

  self.step_TalkToLubufu4 = self.step_TalkToLubufu:copy():addDialogStep("What do you do with your Karambwan?")

  self.step_TalkToLubufu5 = self.step_TalkToLubufu:copy():addDialogStep("What do you use to catch Karambwan?")

  self.step_TalkToLubufu6 = self.step_TalkToLubufu:copy():addDialogStep("What does Karambwan taste like?")

  self.step_LubufuDialogues = ConditionalStep:new(self, self.step_TalkToLubufu2, "Talk to Lubufu north-east of the Karamja lodestone.")
    :addStep(VarRequirement:new(var_Lubufu, 3, "<"), self.step_TalkToLubufu1)
    :addStep(VarRequirement:new(var_Lubufu, 3), self.step_TalkToLubufu3)
    :addStep(VarRequirement:new(var_Lubufu, 4), self.step_TalkToLubufu4)
    :addStep(VarRequirement:new(var_Lubufu, 5), self.step_TalkToLubufu5)
    :addStep(VarRequirement:new(var_Lubufu, 6), self.step_TalkToLubufu6)

  self.step_PickUpVessel = ObjStep:new(self, "Pick up the karambwan vessel you dropped.", obj.KarambwanVesselBoth.id)
  self.step_DropKarambwanVessel = Step:new(self, "Drop the karambwan vessel.")
    :addRequirements(reqs.objreq_KarambwanVesselx1:copy():setHighlightInInventory():setRightClick())

  self.step_TalkToLubufu7 = self.step_TalkToLubufu:copy():addDialogStep("I've lost my", "...")

  self.step_ObtainSecondVessel =
    ConditionalStep
      :new(self, self.step_PickUpVessel, "Drop the Karambwan vessel, ask Lubufu for another one, then pick up the one you dropped.")
      :addStep(Logic.AND(reqs.objreq_KarambwanVesselx1, Logic.NOT(reqs.objreq_KarambwanVesselFloor)), self.step_DropKarambwanVessel)
      :addStep(Logic.NOT(reqs.objreq_KarambwanVesselx1), self.step_TalkToLubufu7)

  self.step_Lubufu = ConditionalStep:new(self, self.step_FillVessel)
    :addStep(
      Logic.AND(Logic.OR(reqs.zonereq_InTimfrakusHut, Logic.NOT(reqs.objreq_Karambwanji22)), VarRequirement:new(var_Lubufu, 3, "<=")),
      self.step_LeaveHutGetKarambwanji
    )
    :addStep(VarRequirement:new(var_Lubufu, 10, "<"), self.step_LubufuDialogues)
    :addStep(Logic.NOT(reqs.objreq_KarambwanVesselx2), self.step_ObtainSecondVessel)

  self.step_TalkToTiadeche2 =
    self.step_TalkToTiadeche:copy():setText("Talk to Tiadeche to receive a raw karambwan - save this for later."):addDialogStep("Yes")

  self.step_UseLoadedVesselTiadeche =
    NpcStep:new(self, "Use the karambwan vessel with the karambwanji in it on Tiadeche.", npc.Tiadeche.id, npc.Tiadeche.loc)
      :addDialogStep("Is there anything I can do to help?")
      :addRequirements(reqs.objreq_KarambwanVesselFull:copy():setHighlightInInventory())
      :addIcon(id.Obj.TBWT_KARAMBWAN_VESSEL_LOADED_WITH_KARAMBWANJI)

  self.step_TiadecheCatchKarambwan = ConditionalStep:new(
    self,
    self.step_TalkToTiadeche2,
    "Use the karambwan vessel with the karambwanji in it on Tiadeche and continue the conversation to receive a raw karambwan."
  ):addStep(VarRequirement:new(var_Tiadeche, 2), self.step_UseLoadedVesselTiadeche)

  self.step_CrossLogWestToEast1 = self.step_CrossLogWestToEast:copy():setText(
    "Cross over the river into eastern Karamja using the log balance.<br><br>Alternatively Fairy Ring DKP is next to Tiadeche."
  )

  self.step_EastKaramjaTiadeche = ConditionalStep:new(
    self,
    self.step_TalkToTiadeche,
    "Cross over the river into eastern Karamja using the log balance and talk to Tiadeche on the northern shore."
  ):addStep(Logic.NOT(reqs.zonereq_InEastKaramja), self.step_CrossLogWestToEast1)

  self.step_Tiadeche = ConditionalStep:new(self, self.step_TiadecheCatchKarambwan)
    :addStep(VarRequirement:new(var_Tiadeche, 1, "<="), self.step_EastKaramjaTiadeche)

  self.step_ApplyPasteToSpear = Step:new(self, "Use the karambwan paste (poison) on the spear."):addRequirements({
    reqs.objreq_Spear:copy():setHighlightInInventory(),
    reqs.objreq_PoisonPaste:copy():setHighlightInInventory():setRightClick(),
  })

  self.step_ObtainRawKarambwan = Step:new(self, "Obtain another raw karambwan from other players / the grand exchange.")
  self.step_FishKarambwan = NpcStep
    :new(
      self,
      "Fish at the fishing spot north-east of the Karamja lodestone near Lubufu to catch a karambwan.<br><br>You may wish to catch multiple in case you burn it.",
      id.NPC.LUBUFU_KARAMBWAN,
      wp(2768, 3165)
    )
    :addTele()
    :addRequirements(reqs.skillreq_Fishing65)
    :addIcon(id.Obj.TBWT_KARAMBWAN_VESSEL_LOADED_WITH_KARAMBWANJI)

  self.step_TrainToCatchKarambwan = Step:new(self, "Train Fishing to level 65 to catch a replacement raw karambwan.")
  self.step_KarambwanIroman = ConditionalStep:new(self, self.step_ObtainRawKarambwan)
    :addStep(reqs.skillreq_Fishing65, self.step_FishKarambwan)
    :addStep(reqs.req_IsIronman, self.step_TrainToCatchKarambwan)

  self.step_FishKarambwanji2 = self.step_FishKarambwanji:copy():setText(
    "Fish at the pond south of Tai Bwo Wannai until you have a raw karambwanji.<br><br>You may wish to catch multiple in case you burn the karambwan."
  )

  self.step_GetRawKarambwan = ConditionalStep:new(self, self.step_KarambwanIroman)
    :addStep(
      Logic.AND(Logic.NOT(reqs.objreq_Karambwanji), Logic.NOT(reqs.objreq_KarambwanVesselFull), reqs.skillreq_Fishing65),
      self.step_FishKarambwanji2
    )
    :addStep(Logic.AND(Logic.NOT(reqs.objreq_KarambwanVesselFull), reqs.skillreq_Fishing65), self.step_FillVessel)

  self.step_TradeJiminua =
    NpcStep:new(self, "Trade Jiminua south of the Karamja lodestone for a pestle and mortar.", id.NPC.JIMINUA, wp(2766, 3120))
      :setRightClick()
      :addTele()

  self.step_BuyPestleAndMortar = ShopStep:new(self, "Buy a pestle and mortar.", id.Obj.PESTLE_AND_MORTAR)
    :addRequirements(reqs.objreq_Coins4)

  self.step_CookPoisonKarambwan = LocStep:new(
    self,
    "Cook the raw karambwan on the fire south of Tai Bwo Wannai to get poison karambwan.",
    loc_CookingFire.id,
    loc_CookingFire.loc
  )
    :allowMultipleHighlights()
    :makes(id.Obj.TBWT_POORLY_COOKED_KARAMBWAN)

  self.step_GrindPoisonKarambwan =
    Step:new(self, "Right click the poison karambwan and grind it to make a poisonous paste.<br><br>BE CAREFUL NOT TO EAT IT.")
      :addRequirements({ reqs.objreq_PoisonKarambwan:copy():setHighlightInInventory():setRightClick(), reqs.objreq_PestleAndMortar })
      :makes(id.Obj.TBWT_POISONOUS_KARAMBWAN_PASTE)

  self.step_PoisonSpear =
    ConditionalStep
      :new(self, self.step_ApplyPasteToSpear, "Cook a raw karambwan, grind the raw karambwan, and apply the paste to the spear.")
      :addStep(Logic.NOR(reqs.objreq_RawKarambwan, reqs.objreq_PoisonKarambwan, reqs.objreq_PoisonPaste), self.step_GetRawKarambwan)
      :addStep(Logic.NOR(reqs.objreq_PestleAndMortar, reqs.ifacereq_Shop), self.step_TradeJiminua)
      :addStep(Logic.AND(Logic.NOT(reqs.objreq_PestleAndMortar), reqs.ifacereq_Shop), self.step_BuyPestleAndMortar)
      :addStep(Logic.NOR(reqs.objreq_PoisonKarambwan, reqs.objreq_PoisonPaste), self.step_CookPoisonKarambwan)
      :addStep(Logic.NOT(reqs.objreq_PoisonPaste), self.step_GrindPoisonKarambwan)

  self.step_PickUpJogreBones = ObjStep:new(self, "Pick up the jogre bones.", obj.JogreBones.id)
  self.step_KillJogre = NpcStep:new(self, "Kill a jogre.", { id.NPC.JOGRE, id.NPC.JOGRE2, id.NPC.JOGRE3 }, wp(2924, 3049))
    :setAllowMultipleHighlights(false)
    :addRequirements(reqs.req_Weapons)
    :addRecommended(reqs.req_Food)

  self.step_Jogre = ConditionalStep:new(self, self.step_PickUpJogreBones, "Head south, kill a jogre, and take the jogre bones.")
    :addStep(Logic.NOR(reqs.objreq_JogreBones, reqs.objreq_JogreBonesFloor), self.step_KillJogre)

  self.step_AddBananaToRum = Step:new(self, "Use the Karamjan rum on the sliced bananas (be careful not to eat the bananas).")
    :addRequirements({ reqs.objreq_SlicedBanana:copy():setHighlightInInventory(), reqs.objreq_Rum:copy():setHighlightInInventory() })

  self.step_TakeBoat = NpcStep:new(
    self,
    "Go to Port Sarim and travel to Karamja with Captain Tobias on the Port Sarim docks.",
    id.NPC.CAPTAIN_TOBIAS,
    wp(3028, 3217)
  )
    :addTele()
    :addDialogStep("Karamja")

  self.step_BuyRum = ShopStep:new(self, "Buy Karamjan rum.", id.Obj.KARAMJA_RUM):addRequirements(reqs.objreq_Coins30)

  self.step_TradeZembo =
    NpcStep:new(self, "Trade Zembo in the Musa Point bar.", id.NPC.MM16_ZAMBO_SHOP, wp(2922, 3147)):setRightClick():addDialogStep("Yes")

  self.step_BuyRumFromShop = ConditionalStep:new(self, self.step_BuyRum)
    :addStep(Logic.NAND(reqs.ifacereq_Shop, reqs.distancereq_Zembo), self.step_TradeZembo)

  self.step_PickBanana = LocStep:new(
    self,
    "Pick a banana from the Musa Point banana tree plantation.",
    { id.Loc.BANANATREEFULL, id.Loc.BANANATREEFOUR, id.Loc.BANANATREETHREE, id.Loc.BANANATREETWO, id.Loc.BANANATREEONE },
    wp(2918, 3155)
  )

  self.step_SliceBanana = Step:new(self, "Slice the banana into banana slices (be careful not to eat it).")
    :addRequirements(reqs.objreq_Banana)
    :makes(id.Obj.TBWT_SLICED_BANANA)

  self.step_BananaRum =
    ConditionalStep:new(self, self.step_AddBananaToRum, "Buy some Karamjan rum at the bar in Musa Point and use a sliced banana on it.")
      :addStep(Logic.NOT(reqs.zonereq_InMusaPoint), self.step_TakeBoat)
      :addStep(Logic.NOT(reqs.objreq_Rum), self.step_BuyRumFromShop)
      :addStep(Logic.NOR(reqs.objreq_Banana, reqs.objreq_SlicedBanana), self.step_PickBanana)
      :addStep(Logic.NOT(reqs.objreq_SlicedBanana), self.step_SliceBanana)

  self.step_MusaPointToWestKaramja = LocStep:new(
    self,
    "Teleport to the Karamja lodestone or open the gate west of Musa Point to get to Brimhaven.",
    { id.Loc.FAI_VARROCK_MEMBER_GATEL, id.Loc.FAI_VARROCK_MEMBER_GATER },
    wp(2816, 3182)
  )
    :setMaxRange(5)
    :addTele(Lodestones.Karamja)

  self.step_GetSeaweed =
    ObjStep:new(self, "Pick up some seaweed on the coast of Karamja, south-west of the Karamja lodestone.", id.Obj.SEAWEED, wp(2756, 3075))
      :setAllowMultiple()
      :addTele()

  self.step_GatheringItems = ConditionalStep:new(self, self.step_PoisonSpear)
    :addStep(reqs.req_NeedJogreBones, self.step_Jogre)
    :addStep(Logic.NOT(reqs.objreq_BananaRum), self.step_BananaRum)
    :addStep(Logic.AND(reqs.locreq_MusaPointGateClosed, reqs.zonereq_InMusaPoint), self.step_MusaPointToWestKaramja)
    :addStep(Logic.NOT(reqs.objreq_Seaweed), self.step_GetSeaweed)

  self.step_UseMonkeyCorpseOnTamayu = NpcStep:new(self, "Use the monkey corpse on Tamayu.", npc.Tamayu.id, npc.Tamayu.loc)
    :addRequirements(reqs.objreq_MonkeyCorpse)
    :addIcon(id.Obj.TBWT_MONKEY_CORPSE)

  self.step_KillMonkey = NpcStep:new(self, "Kill a monkey nearby.", id.NPC.MONKEY, wp(2843, 3041))
    :setAllowMultipleHighlights(false)
    :addRecommended(reqs.req_Weapons)

  self.step_PickUpMonkeyCorpse = ObjStep:new(self, "Pick up the monkey corpse.", obj.MonkeyCorpse.id)
  self.step_GetMonkeySkin = ConditionalStep:new(self, self.step_UseMonkeyCorpseOnTamayu, "Kill a monkey and use the corpse on Tamayu.")
    :addStep(Logic.NOR(reqs.objreq_MonkeyCorpseFloor, reqs.objreq_MonkeyCorpse), self.step_KillMonkey)
    :addStep(Logic.NOT(reqs.objreq_MonkeyCorpse), self.step_PickUpMonkeyCorpse)

  self.step_TalkToTamayu1 = self.step_TalkToTamayu
    :copy()
    :setText("Talk to Tamayu at the mine north-east of Shilo Village.")
    :addDialogStep("When will you succeed", "Yes")

  self.step_UseSpearOnTamayu = NpcStep:new(self, "Use the poisoned spear on Tamayu.", npc.Tamayu.id, npc.Tamayu.loc)
    :addDialogStep("Yes,")
    :addRequirements(reqs.objreq_PoisonSpear:copy():setHighlightInInventory())
    :addIcon(id.Obj.TBWT_IRON_SPEAR_KP)

  self.step_UseAgilityPotionOnTamayu =
    NpcStep:new(self, "USE a 4-dose agility potion on Tamayu. Be careful not to drink it. ", npc.Tamayu.id, npc.Tamayu.loc)
      :addDialogStep("Yes")
      :addRequirements(reqs.objreq_AgilityPotion:copy():setHighlightInInventory():setRightClick())
      :addIcon(id.Obj._4DOSE1AGILITY)

  self.step_GiveTamayuItems = ConditionalStep
    :new(self, self.step_UseSpearOnTamayu, "Give Tamayu the agility potion and the poisoned spear.")
    :addStep(Logic.NOT(reqs.textreq_GivenAgilityPotion), self.step_UseAgilityPotionOnTamayu)

  self.step_TalkToTamayu2 =
    self.step_TalkToTamayu:copy():setText("Talk to Tamayu to go on the next hunt with him."):addDialogStep("Take me on your next hunt")

  self.step_Tamayu = ConditionalStep:new(self, self.step_GetMonkeySkin)
    :addStep(VarRequirement:new(var_Tamayu, 2, "<="), self.step_TalkToTamayu1)
    :addStep(
      Logic.AND(Logic.OR(reqs.textreq_GivenAgilityPotion, reqs.objreq_PoisonSpear), Logic.NOT(reqs.textreq_GivenSpear)),
      self.step_GiveTamayuItems
    )
    :addStep(VarRequirement:new(var_Tamayu, 3), self.step_TalkToTamayu2)

  self.step_GetCraftingManual = NpcStep
    :new(self, "Use the karambwan vessel on Tinsay to get a crafting manual.", npc.Tinsay.id, npc.Tinsay.loc)
    :addRequirements(reqs.objreq_KarambwanVesselx1:copy():setHighlightInInventory())
    :addIcon(id.Obj.TBWT_KARAMBWAN_VESSEL)

  self.step_TalkToTinsay2 = self.step_TalkToTinsay
    :copy()
    :setText("Talk to Tinsay and give him the Karamjan rum with bananas.")
    :addRequirements(reqs.objreq_BananaRum)

  self.step_TalkToTinsay3 =
    self.step_TalkToTinsay:copy():setText("Talk to Tinsay and give him the seaweed sandwich."):addRequirements(reqs.objreq_SeaweedSandwich)

  self.step_TalkToTinsay4 = self.step_TalkToTinsay
    :copy()
    :setText("Talk to Tinsay and give him the marinated jogre bones.")
    :addRequirements(reqs.objreq_CookedMarinatedJogreBones)

  self.step_GiveTinsayItems = ConditionalStep:new(
    self,
    self.step_GetCraftingManual,
    "Talk to Tinsay, give him all the items he requests, then use the karambwan vessel on him to get a crafting manual."
  )
    :addStep(VarRequirement:new(var_Tinsay, 1, "<="), self.step_TalkToTinsay)
    :addStep(VarRequirement:new(var_Tinsay, 2), self.step_TalkToTinsay2)
    :addStep(VarRequirement:new(var_Tinsay, 3), self.step_TalkToTinsay)
    :addStep(VarRequirement:new(var_Tinsay, 4), self.step_TalkToTinsay3)
    :addStep(VarRequirement:new(var_Tinsay, 5), self.step_TalkToTinsay)
    :addStep(VarRequirement:new(var_Tinsay, 6), self.step_TalkToTinsay4)

  self.step_MakeSeaweedSandwich = Step:new(self, "Use your seaweed on the monkey skin to make a seaweed sandwich.")
    :addRequirements({ reqs.objreq_Seaweed:copy():setHighlightInInventory(), reqs.objreq_MonkeySkin })

  self.step_CookPastyBones = LocStep
    :new(
      self,
      "Right-click the pasty jogre bones and use them on the fire south of Tai Bwo Wannai to cook them.<br><br>Be careful not to bury them.",
      loc_CookingFire.id,
      loc_CookingFire.loc
    )
    :allowMultipleHighlights()
    :addRequirements(reqs.objreq_PastyJogreBones:copy():setHighlightInInventory():setRightClick())
    :makes(id.Obj.TBWT_JOGRE_BONES_MARINATED_IN_KARAMBWANJI)
    :addIcon(id.Obj.TBWT_BURNT_JOGRE_BONES_IN_RAW_KARAMBWANJI_PASTE)

  self.step_FishKarambwanji3 =
    self.step_FishKarambwanji:copy():setText("Fish at the pond south of Tai Bwo Wannai until you have a raw karambwanji.")

  self.step_GrindKarambwanji = Step:new(self, "Right click the raw karambwanji and grind it to make a paste.")
    :addRequirements({ reqs.objreq_Karambwanji, reqs.objreq_PestleAndMortar })
    :makes(id.Obj.TBWT_RAW_KARAMBWANJI_PASTE)

  self.step_ApplyPasteToBones =
    Step:new(self, "Apply the karambwanji paste to the burnt jogre bones.")
      :addRequirements({ reqs.objreq_BurntJogreBones:copy():setHighlightInInventory(), reqs.objreq_KarambwanjiPaste })

  self.step_PastyJogreBones = ConditionalStep
    :new(self, self.step_CookPastyBones, "Apply raw karambwanji paste to the burnt jogre bones and cook them.")
    :addStep(Logic.NOR(reqs.objreq_Karambwanji, reqs.objreq_KarambwanjiPaste, reqs.objreq_PastyJogreBones), self.step_FishKarambwanji3)
    :addStep(Logic.NOR(reqs.objreq_KarambwanjiPaste, reqs.objreq_PastyJogreBones), self.step_GrindKarambwanji)
    :addStep(Logic.NOT(reqs.objreq_PastyJogreBones), self.step_ApplyPasteToBones)

  self.step_PickUpBurntJogreBones = ObjStep:new(self, "Pick up the burnt jogre bones.", obj.BurntJogreBones.id)
  self.step_FurnaceJogreBones = Step:new(self, "Go to any furnace and use your jogre bones on it. Be careful not to bury them.")
    :addRequirements(reqs.objreq_JogreBones:copy():setHighlightInInventory())
    :addDialogStep("Yes")

  self.step_LightJogreBones = Step:new(self, "Right-click the jogre bones, light them, and wait for the fire to burn out.")
    :addRequirements(reqs.objreq_JogreBones:copy():setHighlightInInventory())

  self.step_ObtainBurntJogreBones = ConditionalStep
    :new(self, self.step_PickUpBurntJogreBones, "Burn your jogre bones to obtain burnt jogre bones.")
    :addStep(
      Logic.NOR(reqs.skillreq_Firemaking, reqs.locreq_BurningBones, reqs.objreq_BurntJogreBonesGround, reqs.objreq_BurntJogreBones),
      self.step_FurnaceJogreBones
    )
    :addStep(Logic.NOR(reqs.objreq_BurntJogreBonesGround, reqs.objreq_BurntJogreBones), self.step_LightJogreBones)

  self.step_MarinatedJogreBones =
    ConditionalStep:new(self, self.step_PastyJogreBones)
      :addStep(Logic.NOR(reqs.objreq_BurntJogreBones, reqs.objreq_PastyJogreBones), self.step_ObtainBurntJogreBones)

  self.step_CrossBridge = DetailedStep:new(self, "Surge / dive across the bridge.", wp(2771, 2979))
  self.step_GoToCairn = ConditionalStep
    :new(self, self.step_CrossBridge, "Climb the rocks to Cairn Isle and then surge/dive across the bridge.")
    :addStep(Logic.NOT(reqs.zonereq_CairnIsleBeforeCrossedBridge), self.step_ClimbRocksToCairn)

  self.step_Tinsay = ConditionalStep:new(self, self.step_GiveTinsayItems)
    :addStep(Logic.AND(Logic.NOT(reqs.objreq_SeaweedSandwich), reqs.varreq_TinsayAtMost4), self.step_MakeSeaweedSandwich)
    :addStep(Logic.AND(Logic.NOT(reqs.objreq_CookedMarinatedJogreBones), reqs.varreq_TinsayAtMost6), self.step_MarinatedJogreBones)
    :addStep(Logic.AND(Logic.NOT(reqs.zonereq_CairnIsle), VarRequirement:new(var_Tiadeche, 6, "<")), self.step_GoToCairn)

  self.step_Stage3 = ConditionalStep:new(self, self.step_GiveManualToTiadeche)
    :addStep(
      Logic.OR(
        Logic.AND(Logic.NOT(reqs.objreq_KarambwanVesselx2), reqs.varreq_TiadecheAtMost2),
        Logic.AND(Logic.NOT(reqs.objreq_KarambwanVesselFull), reqs.varreq_TiadecheAtMost2),
        Logic.AND(Logic.NOT(reqs.objreq_KarambwanVesselx1), VarRequirement:new(var_Tiadeche, 4)),
        Logic.AND(Logic.NOT(reqs.objreq_CraftingManual), VarRequirement:new(var_Tiadeche, 5), Logic.NOT(reqs.objreq_KarambwanVesselx1))
      ),
      self.step_Lubufu
    )
    :addStep(VarRequirement:new(var_Tiadeche, 3, "<="), self.step_Tiadeche)
    :addStep(
      Logic.OR(
        Logic.AND(Logic.NOT(reqs.objreq_BananaRum), VarRequirement:new(var_Tinsay, 2, "<=")),
        Logic.AND(Logic.NOT(reqs.objreq_PoisonSpear), Logic.NOT(reqs.textreq_GivenSpear), reqs.varreq_TamayuAtMost3),
        Logic.AND(reqs.req_NeedJogreBones, reqs.varreq_TinsayAtMost6),
        Logic.AND(Logic.NOT(reqs.objreq_Seaweed), Logic.NOT(reqs.objreq_SeaweedSandwich), reqs.varreq_TinsayAtMost4)
      ),
      self.step_GatheringItems
    )
    :addStep(
      Logic.OR(
        reqs.varreq_TamayuAtMost3,
        Logic.AND(Logic.NOT(reqs.objreq_MonkeySkin), Logic.NOT(reqs.objreq_SeaweedSandwich), reqs.varreq_TinsayAtMost4)
      ),
      self.step_Tamayu
    )
    :addStep(
      Logic.AND(
        VarRequirement:new(var_Tinsay, 7, "<="),
        Logic.OR(VarRequirement:new(var_Tiadeche, 4, "<="), Logic.NOT(reqs.objreq_CraftingManual)),
        VarRequirement:new(var_Tiadeche, 6, "<")
      ),
      self.step_Tinsay
    )

  -- Stage 4, 5 Steps
  self.step_TalkToTimfraku4 = self.step_TalkToTimfraku:copy():addDialogStep("Eternal gratitude accepted.")

  self.step_CrossLogEastToWest =
    LocStep:new(self, "Cross over the river into western Karamja using the log balance.", id.Loc.ZQ_LOGBALANCE, wp(2909, 3049))
      :setMaxRange(1)

  self.step_Stage4 = ConditionalStep:new(self, self.step_TalkToTimfraku4, "Return to Timfraku in his house north-west of Tai Bwo Wannai.")
    :addStep(reqs.zonereq_InEastKaramja, self.step_CrossLogEastToWest)
    :addStep(Logic.NOT(reqs.zonereq_InTimfrakusHut), self.step_ClimbUpLadder)
  self.step_TalkToTimfraku2:setOverviewStep(self.step_Stage0)
  self.step_TalkToTimfraku3:setOverviewStep(self.step_Stage0)
end

---@return table<integer, Step>
function TaiBwoWannaiTrio:loadSteps()
  return {
    [0] = self.step_Stage0,
    [1] = self.step_TalkToTimfraku2,
    [2] = self.step_TalkToTimfraku3,
    [3] = self.step_Stage3,
    [4] = self.step_Stage4,
    [5] = self.step_Stage4,
  }
end

---@return Section[]
function TaiBwoWannaiTrio:getSections()
  return {
    Section:new("Lubufu", {
      self.step_Stage0,
      self.step_LeaveHutGetKarambwanji,
      self.step_LubufuDialogues,
      self.step_ObtainSecondVessel,
      self.step_FillVessel,
    }, {
      self.reqs.objreq_SmallFishingNet,
      self.reqs.invreq_22SlotsForKarambwanji,
    }),
    Section:new("Tiadeche", {
      self.step_EastKaramjaTiadeche,
      self.step_TiadecheCatchKarambwan,
    }, {
      self.reqs.objreq_KarambwanVesselFull,
    }),
    Section:new("Gathering Items", {
      self.step_Jogre,
      self.step_BananaRum,
      self.step_GetSeaweed,
      self.step_PoisonSpear,
    }, {
      self.reqs.req_Weapons,
      self.reqs.objreq_Spear,
      self.reqs.objreq_PestleAndMortar,
      self.reqs.objreq_Coins30,
    }, {
      self.reqs.req_Food,
    }),
    Section:new("Tamayu", {
      self.step_TalkToTamayu1,
      self.step_GiveTamayuItems,
      self.step_TalkToTamayu2,
      self.step_GetMonkeySkin,
    }, {
      self.reqs.objreq_AgilityPotion,
      self.reqs.objreq_PoisonSpear,
    }),
    Section:new("Tinsay", {
      self.step_MakeSeaweedSandwich,
      self.step_ObtainBurntJogreBones,
      self.step_PastyJogreBones,
      self.step_GoToCairn,
      self.step_GiveTinsayItems,
      self.step_GiveManualToTiadeche,
      self.step_Stage4,
    }, {
      self.reqs.objreq_SmallFishingNet,
      self.reqs.objreq_PestleAndMortar,
    }),
  }
end

---@return Reward[]
function TaiBwoWannaiTrio:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.FISHING, 1500),
    Reward:item("coins", 2000, id.Obj.COINS),
    Reward:new("Ability to fight the shaikahan"),
    Reward:new("Access to the Smithing section of Otto's barbarian training"),
    Reward:new("Ability to claim additional experience from the 3 brothers from the quest"),
  }
end

return TaiBwoWannaiTrio
