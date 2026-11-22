--[[To reset:
!setvar HUNDRED_MAIN_QUEST_VAR 4
!setvar HUNDRED_MINIONSKILLED_TALLY 0
!setvar HUNDRED_FINALE_WARNING_SPAM 0
!setvar HUNDRED_ALREADY_COMPLETED 0
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local FollowerRequirement = require("src/requirements/follower")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local portal = id.Loc.HUNDRED_PORTAL_MULTI
local portalLoc = wp(3209, 3218, 0)

local agrith = id.NPC.HUNDRED_MINION1
local agrithLoc = wp(1892, 5355, 2)
local flambeed = id.NPC.HUNDRED_MINION2
local flambeedLoc = wp(1901, 5356, 2)
local karamel = id.NPC.HUNDRED_MINION3
local karamelLoc = wp(1903, 5360, 2)
local dessourt = id.NPC.HUNDRED_MINION4
local dessourtLoc = wp(1903, 5358, 2)
local motherAir = id.NPC.HUNDRED_MINION5_AIR
local motherWater = id.NPC.HUNDRED_MINION5_WATER
local motherMelee = id.NPC.HUNDRED_MINION5_MELEE
local motherEarth = id.NPC.HUNDRED_MINION5_EARTH
local motherFire = id.NPC.HUNDRED_MINION5_FIRE
local motherRanged = id.NPC.HUNDRED_MINION5_RANGED
local motherLoc = wp(1901, 5363, 2)
local culinaromancer = id.NPC.HUNDRED_CULINAROMANCER_FINAL
local culinaromancerLoc = wp(1900, 5358, 2)

---@class DefeatingTheCulinaromancer: QuestHelper
local DefeatingTheCulinaromancer = QuestHelper:new("Recipe for Disaster: Defeating the Culinaromancer", "RECIPE_FOR_DISASTER_BOSS")

function DefeatingTheCulinaromancer:setupZones() self.arena = Zone:new(wp(1889, 5345, 2), wp(1910, 5366, 2)) end

function DefeatingTheCulinaromancer:setupRequirements()
  self.iceGloves = ItemRequirement:new("Ice gloves", id.Obj.ICE_GLOVES)
  self.iceGlovesWorn = self.iceGloves:copy():equipped():setHighlightInInventory()
  self.noFollower = FollowerRequirement:none()

  self.inArena = ZoneRequirement:new(self.arena)
  self.agrithKilled = VarRequirement:new("HUNDRED_MINIONSKILLED_TALLY", 1, ">=")
  self.flambeedKilled = VarRequirement:new("HUNDRED_MINIONSKILLED_TALLY", 2, ">=")
  self.karamelKilled = VarRequirement:new("HUNDRED_MINIONSKILLED_TALLY", 3, ">=")
  self.dessourtKilled = VarRequirement:new("HUNDRED_MINIONSKILLED_TALLY", 4, ">=")
  self.motherKilled = VarRequirement:new("HUNDRED_MINIONSKILLED_TALLY", 5, ">=")

  self.motherIsWater = NpcRequirement:new("Gelatinnoth Mother is blue", motherWater)
  self.motherIsMelee = NpcRequirement:new("Gelatinnoth Mother is orange", motherMelee)
  self.motherIsEarth = NpcRequirement:new("Gelatinnoth Mother is brown", motherEarth)
  self.motherIsFire = NpcRequirement:new("Gelatinnoth Mother is red", motherFire)
  self.motherIsRanged = NpcRequirement:new("Gelatinnoth Mother is green", motherRanged)

  self.itemReqs = {
    self.iceGloves,
  }
  self.itemRecs = {
    Requirement:new("Hybrid armour"),
    Requirement:new("Magic weapon"),
    Requirement:new("Ranged weapon"),
    Requirement:new("Melee weapon"),
    Requirement:new("Food"),
  }
end

function DefeatingTheCulinaromancer:setupSteps()
  self.finishOthers = DetailedStep:new(self, "Free everyone in the Lumbridge Castle dining room first.")
  self.enterPortal =
    LocStep:parent(self, "Use the portal in the Lumbridge Castle dining room.", portal, portalLoc, self.iceGloves, self.noFollower)
      :addTele()

  self.killAgrith = NpcStep:new(self, "Kill Agrith-Na-Na.", agrith, agrithLoc)
  self.killFlambeed = NpcStep:new(self, "Kill Flambeed.", flambeed, flambeedLoc, self.iceGlovesWorn)
  self.killKaramel = NpcStep:new(self, "Kill Karamel.", karamel, karamelLoc)
  self.killDessourt = NpcStep:new(self, "Kill Dessourt.", dessourt, dessourtLoc)
  self.killMotherAir = NpcStep:new(self, "Kill the Gelatinnoth Mother. Use:<br><br>AIR SPELLS", motherAir, motherLoc)
    :addIcon({ sprite = id.Sprite.AIF_MAGIC_STANDARD_ICONS_32 })
  self.killMotherWater = NpcStep:new(self, "Kill the Gelatinnoth Mother. Use:<br><br>WATER SPELLS", motherWater, motherLoc)
    :addIcon({ sprite = id.Sprite.AIF_MAGIC_STANDARD_ICONS_33 })
  self.killMotherMelee = NpcStep:new(self, "Kill the Gelatinnoth Mother. Use:<br><br>MELEE", motherMelee, motherLoc)
    :addIcon({ sprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_0 })
  self.killMotherEarth = NpcStep:new(self, "Kill the Gelatinnoth Mother. Use:<br><br>EARTH SPELLS", motherEarth, motherLoc)
    :addIcon({ sprite = id.Sprite.AIF_MAGIC_STANDARD_ICONS_34 })
  self.killMotherFire = NpcStep:new(self, "Kill the Gelatinnoth Mother. Use:<br><br>FIRE SPELLS", motherFire, motherLoc)
    :addIcon({ sprite = id.Sprite.AIF_MAGIC_STANDARD_ICONS_35 })
  self.killMotherRanged = NpcStep:new(self, "Kill the Gelatinnoth Mother. Use:<br><br>RANGED", motherRanged, motherLoc)
    :addIcon({ sprite = id.Sprite.STATICONS_HIGH_RES_CLEAN_3 })
  self.killCulinaromancer = NpcStep:new(self, "Kill the Culinaromancer.", culinaromancer, culinaromancerLoc)

  self.killMother = ConditionalStep:new(self, self.killMotherAir, "Kill the Gelatinnoth Mother. Match your attack to her colour.")
    :addStep(self.motherIsWater, self.killMotherWater)
    :addStep(self.motherIsMelee, self.killMotherMelee)
    :addStep(self.motherIsEarth, self.killMotherEarth)
    :addStep(self.motherIsFire, self.killMotherFire)
    :addStep(self.motherIsRanged, self.killMotherRanged)

  self.defeatAll = ConditionalStep:new(self, self.killAgrith)
    :addStep(Logic.NOT(self.inArena), self.enterPortal)
    :addStep(self.motherKilled, self.killCulinaromancer)
    :addStep(self.dessourtKilled, self.killMother)
    :addStep(self.karamelKilled, self.killDessourt)
    :addStep(self.flambeedKilled, self.killKaramel)
    :addStep(self.agrithKilled, self.killFlambeed)
end

function DefeatingTheCulinaromancer:loadSteps()
  return {
    [0] = self.finishOthers, --from step 0 to 3 the quest is actually another cooks quest. But since something says that the main var starts from 0, this fails tests
    [1] = self.finishOthers,
    [2] = self.finishOthers,
    [3] = self.finishOthers,
    [4] = self.defeatAll,
  }
end

function DefeatingTheCulinaromancer:getQuestRequirements()
  local reqs = QuestHelper.getQuestRequirements(self)
  reqs[#reqs + 1] = QuestRequirement:new("DESERT_TREASURE", "Desert Treasure")
  reqs[#reqs + 1] = QuestRequirement:new("HORROR_FROM_THE_DEEP", "Horror from the Deep")
  return reqs
end

function DefeatingTheCulinaromancer:getGeneralRequirements()
  return {
    Requirement:new("176 Quest Points"),
    Requirement:new("Necromancy doesn't work on the Gelatinnoth Mother"),
  }
end

function DefeatingTheCulinaromancer:getRequiredItems() return self.itemReqs end

function DefeatingTheCulinaromancer:getRecommendedItems() return self.itemRecs end

function DefeatingTheCulinaromancer:getCombatRequirements()
  return {
    Combat:new("Agrith-Na-Na", agrith, 89),
    Combat:new("Flambeed", flambeed, 89),
    Combat:new("Karamel", karamel, 89),
    Combat:new("Dessourt", dessourt, 92),
    Combat:new("Gelatinnoth Mother", { motherAir, motherWater, motherMelee, motherEarth, motherFire, motherRanged }, 91),
    Combat:new("Culinaromancer", culinaromancer, 98),
  }
end

function DefeatingTheCulinaromancer:getSections()
  return {
    Section:new("Agrith-Na-Na", { self.finishOthers, self.enterPortal, self.killAgrith }),
    Section:new("Flambeed", { self.killFlambeed }),
    Section:new("Karamel", { self.killKaramel }),
    Section:new("Dessourt", { self.killDessourt }),
    Section:new("Gelatinnoth Mother", { self.killMother }),
    Section:new("The Culinaromancer", { self.killCulinaromancer }),
  }
end

function DefeatingTheCulinaromancer:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("Antique lamp (20,000 XP in a skill above 50)", 1, id.Obj.HUNDRED_REWARDLAMP),
    Reward:new("Full access to the Culinaromancer's chest"),
  }
end

return DefeatingTheCulinaromancer
