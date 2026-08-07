local QuestHelper = require("src/core/helpers/quest")
local NpcStep = require("src/steps/npc")
local ObjectStep = require("src/steps/object")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local ItemReq = require("src/requirements/item")
local VarReq = require("src/requirements/var")
local ZoneReq = require("src/requirements/zone")
local L = require("src/requirements/logic")
local Ids = require("src/ids")
local Coords = require("src/coords")
local Section = require("src/section")

local wp = Coords.worldPoint
local NEVER = { check = function() return false end }

local DemonSlayer = setmetatable({}, { __index = QuestHelper })
DemonSlayer.__index = DemonSlayer

local function new()
  local self = QuestHelper.new(DemonSlayer, "Demon Slayer", "DEMON_SLAYER")

  self.coinReq = ItemReq:new("Coin", 995)
  self.bonesReq = ItemReq:new("Bones (UNNOTED)", 526)
  self.bucketOfWaterReq = ItemReq:new("Bucket of water", 1929)
  self.armourReq = ItemReq:new("Armour", -1)
  self.foodReq = ItemReq:new("Food", Ids.obj("Food"))
  self.silverlightReq = ItemReq:new("Silverlight", 2402)
  self.bucketReq = ItemReq:new("Bucket", 1925)
  self.silverlightKeyReq = ItemReq:new("Silverlight key", Ids.obj("Silverlight key"))

  return self
end

function DemonSlayer:getItemRequirements()
  return { self.coinReq, self.bonesReq, self.bucketOfWaterReq, self.armourReq, self.foodReq }
end

function DemonSlayer:getRewards()
  return { "3 Quest Points", "1 x Silverlight" }
end

function DemonSlayer:setupSteps()
  local talkToAris = DetailedStep:new(self, "Talk to Gideon Bede inside the church in north-east Varrock.", wp(3204, 3424, 0))
  talkToAris:addDialogStep("The Demon Slayer Quest")
  talkToAris:addDialogStep("Yes.")
  talkToAris:addDialogStep("Ok, here you go.")
  talkToAris:addDialogStep("Okay, where is he? I'll kill him for you!")
  talkToAris:addDialogStep("So how did Wally kill Delrith?")
  talkToAris:addRequirement(self.coinReq)
  self.talkToAris = talkToAris
  local talkToPrysin = NpcStep:new(self, "Talk to Sir Prysin in the south west corner of Varrock Castle.", id.NPC.SIR_PRYSIN, wp(3203, 3472, 0))
  talkToPrysin:addDialogStep("Aris said I should come and talk to you.")
  talkToPrysin:addDialogStep("I need to find Silverlight.")
  talkToPrysin:addDialogStep("He's back and unfortunately I've got to deal with him.")
  talkToPrysin:addDialogStep("So give me the keys!")
  talkToPrysin:addDialogStep("Can you give me your key?")
  self.talkToPrysin = talkToPrysin
  local killDelrithStep = DetailedStep:new(self, "Fight Delrith (level 27) using Silverlight in the Zamorakian Crypt below the Zamorak temple, south of Aubury's Rune Shop.", wp(3227, 3370, 0))
  killDelrithStep:addRequirement(self.silverlightReq)
  killDelrithStep:addRequirement(self.armourReq)
  self.killDelrithStep = killDelrithStep

  local killDelrith = ConditionalStep:new(self, killDelrithStep)

  local getSilverlightBack = NpcStep:new(self, "Get Silverlight back from Sir Prysin in the south west of Varrock Castle.", id.NPC.SIR_PRYSIN, wp(3203, 3472, 0))

  local goAndKillDelrith = ConditionalStep:new(self, getSilverlightBack)
  goAndKillDelrith:addStep(self.silverlightReq, killDelrith)

  local returnToPrysin = NpcStep:new(self, "Return to Sir Prysin in the south west of Varrock Castle.", id.NPC.SIR_PRYSIN, wp(3203, 3472, 0))
  returnToPrysin:addSubSteps(getSilverlightBack)
  returnToPrysin:addRequirement(self.silverlightKeyReq)
  returnToPrysin:addRequirement(self.silverlightKeyReq)
  returnToPrysin:addRequirement(self.silverlightKeyReq)
  self.returnToPrysin = returnToPrysin
  local talkToTraiborn = NpcStep:new(self, "Bring Wizard Traiborn 25 bones in the Wizards' Tower. You don't need to bring them all at once.", id.NPC.TRAIBORN, wp(3114, 3163, 1))
  talkToTraiborn:addDialogStep("Talk about Demon Slayer.")
  talkToTraiborn:addDialogStep("I need to get a key given to you by Sir Prysin.")
  talkToTraiborn:addDialogStep("Well, have you got any keys knocking around?")
  talkToTraiborn:addDialogStep("I'll get the bones for you.")
  local goUpManhole = ObjectStep:new(self, "Bring Wizard Traiborn 25 bones in the Wizards' Tower.", id.Loc.FAI_VARROCK_MANHOLE_LADDER, wp(3237, 9858, 0))
  goUpManhole:addRequirement(self.bonesReq)
  local goUpstairsWizard = ObjectStep:new(self, "Bring Wizard Traiborn 25 bones in the Wizards' Tower.", id.Loc.FAI_WIZTOWER_SPIRALSTAIRS, wp(3104, 3160, 0))
  goUpstairsWizard:addRequirement(self.bonesReq)
  talkToTraiborn:addSubSteps(goUpManhole, goUpstairsWizard)
  talkToTraiborn:addRequirement(self.bonesReq)
  self.talkToTraiborn = talkToTraiborn

  local getThirdKey = ConditionalStep:new(self, goUpstairsWizard)
  getThirdKey:addStep(ZoneReq:new(Coords.Zone:new(wp(3102, 3154, 1), wp(3114, 3165, 1))), talkToTraiborn)
  getThirdKey:addStep(ZoneReq:new(Coords.Zone:new(wp(3151, 9855, 0), wp(3290, 9919, 0))), goUpManhole)

  local pickupSecondKey = ObjectStep:new(self, "Pick up the Rusty Key north of the Sewer entrance.", id.Loc.QIP_DS_SEWER_KEY, wp(3225, 9897, 0))
  self.pickupSecondKey = pickupSecondKey
  local goDownManhole = ObjectStep:new(self, "Go down into Varrock Sewer via the Manhole south east of Varrock Castle.", id.Loc.MANHOLEOPEN, wp(3237, 3458, 0))
  self.goDownManhole = goDownManhole
  local goDownstairsFromRovin2 = ObjectStep:new(self, "Go to the Varrock Castle kitchen.", id.Loc.VARROCK_SPIRALSTAIRS_MIDDLE_TALLER, wp(3203, 3498, 1))
  local goDownstairsFromRovin = ObjectStep:new(self, "Go to the Varrock Castle kitchen.", id.Loc.VARROCK_SPIRALSTAIRSTOP, wp(3203, 3498, 2))
  local goDownFromBucket = ObjectStep:new(self, "Go back down to the kitchen.", id.Loc.VARROCK_SPIRALSTAIRSTOP, wp(3219, 3497, 1))
  local useFilledBucketOnDrain = ObjectStep:new(self, "Use the bucket of water on the drain outside the kitchen.", id.Loc.QIP_DS_QUESTDRAIN_KEY, wp(3225, 3496, 0))
  useFilledBucketOnDrain:addIcon(1929)
  local goUpToBucket = ObjectStep:new(self, "Get a bucket from above the Varrock Castle kitchen.", id.Loc.VARROCK_SPIRALSTAIRS, wp(3219, 3497, 0))
  local pickupBucket = DetailedStep:new(self, "Pick up the bucket nearby.", wp(3221, 3497, 1))
  pickupBucket:addRequirement(self.bucketReq)
  local fillBucket = ObjectStep:new(self, "Use the bucket on the sink.", id.Loc.FAI_VARROCK_POSH_SINK, wp(3224, 3495, 0))
  fillBucket:addIcon(1925)
  fillBucket:addRequirement(self.bucketReq)
  useFilledBucketOnDrain:addSubSteps(goDownstairsFromRovin, goDownstairsFromRovin2, goUpToBucket, pickupBucket, goDownFromBucket, fillBucket)
  useFilledBucketOnDrain:addRequirement(self.bucketOfWaterReq)
  self.useFilledBucketOnDrain = useFilledBucketOnDrain

  local getSecondKey = ConditionalStep:new(self, goUpToBucket)
  getSecondKey:addStep(L.AND(VarReq:player("DELRITH_DRAIN_KEY", 1, "=="), ZoneReq:new(Coords.Zone:new(wp(3151, 9855, 0), wp(3290, 9919, 0)))), pickupSecondKey)
  getSecondKey:addStep(VarReq:player("DELRITH_DRAIN_KEY", 1, "=="), goDownManhole)
  getSecondKey:addStep(ZoneReq:new(Coords.Zone:new(wp(3200, 3490, 1), wp(3206, 3500, 1))), goDownstairsFromRovin2)
  getSecondKey:addStep(ZoneReq:new(Coords.Zone:new(wp(3200, 3494, 2), wp(3206, 3500, 2))), goDownstairsFromRovin)
  getSecondKey:addStep(L.AND(ZoneReq:new(Coords.Zone:new(wp(3207, 3487, 1), wp(3225, 3497, 1))), L.OR(self.bucketReq, self.bucketOfWaterReq)), goDownFromBucket)
  getSecondKey:addStep(self.bucketOfWaterReq, useFilledBucketOnDrain)
  getSecondKey:addStep(self.bucketReq, fillBucket)
  getSecondKey:addStep(ZoneReq:new(Coords.Zone:new(wp(3207, 3487, 1), wp(3225, 3497, 1))), pickupBucket)

  local talkToRovin = NpcStep:new(self, "Talk to Captain Rovin upstairs in the north west of Varrock Castle.", id.NPC.CAPTAIN_ROVIN, wp(3205, 3498, 2))
  talkToRovin:addDialogStep("Yes I know, but this is important.")
  talkToRovin:addDialogStep("There's a demon who wants to invade this city.")
  talkToRovin:addDialogStep("Yes, very.")
  talkToRovin:addDialogStep("It's not them who are going to fight the demon, it's me.")
  talkToRovin:addDialogStep("Sir Prysin said you would give me the key.")
  talkToRovin:addDialogStep("Why did he give you one of the keys then?")
  local goUpToRovin = ObjectStep:new(self, "Talk to Captain Rovin upstairs in the north west of Varrock Castle.", id.Loc.VARROCK_SPIRALSTAIRS_TALLER, wp(3203, 3498, 0))
  local goUpToRovin2 = ObjectStep:new(self, "Talk to Captain Rovin upstairs in the north west of Varrock Castle.", id.Loc.VARROCK_SPIRALSTAIRS_MIDDLE_TALLER, wp(3203, 3498, 1))
  goUpToRovin2:addDialogStep("Climb up")
  talkToRovin:addSubSteps(goUpToRovin, goUpToRovin2)
  self.talkToRovin = talkToRovin

  local getFirstKey = ConditionalStep:new(self, goUpToRovin)
  getFirstKey:addStep(ZoneReq:new(Coords.Zone:new(wp(3200, 3494, 2), wp(3206, 3500, 2))), talkToRovin)
  getFirstKey:addStep(ZoneReq:new(Coords.Zone:new(wp(3200, 3490, 1), wp(3206, 3500, 1))), goUpToRovin2)

  local cond1 = ConditionalStep:new(self, getFirstKey)
  cond1:addStep(VarReq:player("DELRITH_SILVERLIGHT_CASE", 1, "=="), goAndKillDelrith)
  cond1:addStep(NEVER, returnToPrysin)
  cond1:addStep(NEVER, getThirdKey)
  cond1:addStep(NEVER, getSecondKey)

  self.cond1 = cond1
end

function DemonSlayer:loadSteps()
  return {
    [0] = self.talkToAris,
    [1] = self.talkToPrysin,
    [2] = self.cond1,
  }
end

function DemonSlayer:getSections()
  return {
    Section:new("Starting off", { self.talkToAris, self.talkToPrysin }),
    Section:new("Get Rovin's key", { self.talkToRovin }),
    Section:new("Get Prysin's key", { self.useFilledBucketOnDrain, self.goDownManhole, self.pickupSecondKey }),
    Section:new("Get Traiborn's key", { self.talkToTraiborn }),
    Section:new("Kill Delrith", { self.returnToPrysin, self.killDelrithStep }),
  }
end

return new()
