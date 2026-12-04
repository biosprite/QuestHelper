local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local RELDO = wp(3208, 3494, 0)
local BOOKCASE = wp(3212, 3493, 0)
local BARAEK = wp(3218, 3435, 0)
local HIDEOUT_LADDER = wp(3244, 3383, 0)
local STRAVEN = wp(3247, 9781, 0)
local CHEST = wp(3235, 9761, 0)
local HIDEOUT_LADDER_UP = wp(3244, 9783, 0)
local JONNY = wp(3222, 3395, 0)
local STASH_LADDER = wp(3252, 3384, 0)
local STASH_LADDER_DOWN = wp(3252, 3384, 1)
local CROSSBOWS = wp(3244, 3385, 1)
local CHARLIE = wp(3208, 3391, 0)
local KATRINE = wp(3184, 3385, 0)
local BLACKARM_STAIRS = wp(3188, 3389, 0)
local CUPBOARD = wp(3189, 3385, 1)
local KING_ROALD = wp(3221, 3480, 0)

local RELDOS = { id.NPC.RELDO_NORMAL, id.NPC.RELDO }
local CHESTS = { id.Loc.PHOENIXSHUTCHEST, id.Loc.PHOENIXOPENCHEST }
local CUPBOARDS = { id.Loc.BLACKARMCUPBOARDSHUT, id.Loc.BLACKARMCUPBOARDOPEN }

local HIDEOUT = Zone:new(wp(3230, 9755, 0), wp(3252, 9790, 0))
local STASH = Zone:new(wp(3241, 3378, 1), wp(3254, 3389, 1))
local BLACKARM_UPSTAIRS = Zone:new(wp(3180, 3380, 1), wp(3193, 3393, 1))

---@class ShieldOfArrav: QuestHelper
local ShieldOfArrav = QuestHelper:new("Shield of Arrav", "SHIELD_OF_ARRAV")

function ShieldOfArrav:setupRequirements()
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 20):includeMoneyPouch()
  self.coins10 = ItemRequirement:new("Coins", id.Obj.COINS, 10):includeMoneyPouch()
  self.book = ItemRequirement:new("The Shield of Arrav book", id.Obj.THE_SHIELD_OF_ARRAV):setHighlightInInventory(true)
  self.report = ItemRequirement:new("Intel report", id.Obj.INTELLIGENCE_REPORT):setHighlightInInventory(true)
  self.crossbows = ItemRequirement:new("Phoenix crossbow", id.Obj.PHOENIX_CROSSBOW, 2):setHighlightInInventory(true)
  self.rightHalf = ItemRequirement:new("Broken shield (right)", id.Obj.ARRAVSHIELD1):setHighlightInInventory(true)
  self.leftHalf = ItemRequirement:new("Broken shield (left)", id.Obj.ARRAVSHIELD2):setHighlightInInventory(true)
  self.restoredShield = ItemRequirement:new("Restored shield", id.Obj.QIP_SOA_ARRAVSHIELD_COMPLETE):setHighlightInInventory(true)

  self.charlieNamedIt = DialogRequirement:new("Talk to a lady called Katrine")
  self.katrineSetTheTask = DialogRequirement:new({ "weapon stash just next to a temple", "Come back when you got" })
  self.katrineTookThem = DialogRequirement:new("now a Black Arm Gang member")

  self.toldAboutBlackArm =
    Logic.ONCEOR(VarRequirement:new("BLACKARMGANG", 1, ">=", "VarPlayer", "Charlie has named the hideout"), self.charlieNamedIt)
  self.katrineWantsCrossbows =
    Logic.ONCEOR(VarRequirement:new("BLACKARMGANG", 2, ">=", "VarPlayer", "Katrine has set her task"), self.katrineSetTheTask)
  self.blackArmMember =
    Logic.ONCEOR(VarRequirement:new("BLACKARMGANG", 3, ">=", "VarPlayer", "A Black Arm Gang member"), self.katrineTookThem)

  self.stravenToldOfLoot = VarRequirement:new("QUEST_SHIELD_OF_ARRAV", 1, ">=", "VarPlayer", "Straven has mentioned the gang's treasures")
  self.stravenToldWhereTheyAre =
    VarRequirement:new("QUEST_SHIELD_OF_ARRAV", 2, ">=", "VarPlayer", "Straven has said where the treasures are kept")

  self.inHideout = ZoneRequirement:new(HIDEOUT, false, "In the Phoenix Gang hideout")
  self.inStash = ZoneRequirement:new(STASH, false, "In the weapon stash")
  self.inBlackArmUpstairs = ZoneRequirement:new(BLACKARM_UPSTAIRS, false, "Upstairs in the Black Arm hideout")
end

function ShieldOfArrav:setupSteps()
  self.talkToReldo = NpcStep:new(self, "Talk to Reldo in the Varrock Palace library.", RELDOS, RELDO)
    :addDialogStep("Talk about 'Shield of Arrav'.", "I'm in search of a quest", "Accept Quest")
  self.searchTheBookcase =
    LocStep:new(self, "Search the east side of the centre bookcase for the dark blue and white book.", id.Loc.QUESTBOOKCASE, BOOKCASE)
  self.readTheBook = DetailedStep:new(self, "Read the book.", nil, self.book)
  self.talkToReldoAgain =
    NpcStep:new(self, "Ask Reldo where to find the Phoenix Gang.", RELDOS, RELDO)
      :addDialogStep("Talk about 'Shield of Arrav'.", "Do you know where I can find the Phoenix Gang", "the Phoenix Gang hideout.")
  self.talkToBaraek = NpcStep:new(self, "Give Baraek 10 coins at his fur stall in Varrock square.", id.NPC.BARAEK, BARAEK, self.coins)
    :addDialogStep(
      "Can you tell me where I can find the Phoenix Gang",
      "the Phoenix Gang hideout.",
      "Alright. Have 10 gold coins",
      "Thanks!"
    )

  self.talkToStraven = NpcStep:new(
    self,
    "Talk to Straven in the Phoenix Gang basement, down a ladder in a house on the south Varrock wall.",
    id.NPC.STRAVEN,
    STRAVEN
  ):addDialogStep("I know who you are!", "I'd like to offer you my services")
  self.askStravenAboutLoot = NpcStep:new(self, "Ask Straven about the gang's treasures.", id.NPC.STRAVEN, STRAVEN)
    :addDialogStep("I've heard you've got some cool treasures in this place.")
  self.askStravenWhereToFind = NpcStep:new(self, "Ask Straven where to find the Black Arm Gang.", id.NPC.STRAVEN, STRAVEN)
    :addDialogStep("Where can I find the Black Arm Gang?")

  self.pickpocketJonny = NpcStep:new(
    self,
    "Pickpocket Jonny the beard in the Blue Moon Inn, north of Varrock's south gate, for his intel.",
    id.NPC.JONNY_THE_BEARD,
    JONNY,
    self.report
  )
  self.returnToStraven = NpcStep:new(self, "Take the intel report to Straven.", id.NPC.STRAVEN, STRAVEN, self.report)
  self.stravenStillWantsIt = NpcStep:new(self, "Take the intel report back to Straven.", id.NPC.STRAVEN, STRAVEN, self.report)
  self.returnToStraven:addSubSteps(self.stravenStillWantsIt)
  self.searchTheChest = LocStep:new(self, "Search the chest in the south-west corner of the hideout for half the shield.", CHESTS, CHEST)

  self.climbToTheStash = LocStep:new(
    self,
    "Climb the ladder in the building east of the hideout entrance. The Weaponsmaster lets Phoenix Gang members in.",
    id.Loc.PHOENIXLADDER_WEAPONSTASH,
    STASH_LADDER
  )
  self.takeTheCrossbows = ObjStep:new(self, "Pick up both Phoenix crossbows off the floor.", id.Obj.PHOENIX_CROSSBOW, CROSSBOWS)
  self.talkToCharlie = NpcStep
    :new(self, "Give Charlie the Tramp 10 coins, north of Varrock's south gate.", id.NPC.TRAMPPG, CHARLIE, self.coins10)
    :addDialogStep("Do you know where I can find the Black Arm Gang hideout", "That sounds fair", "I guess I don't have a choice.")
  self.talkToKatrine = NpcStep:new(self, "Talk to Katrine, down the alley west of Charlie.", id.NPC.KATRINE, KATRINE):addDialogStep(
    "I've heard you're the Black Arm Gang",
    "It was Charlie, the tramp outside.",
    "I want to become a member of your gang",
    "Well, you can give me a try, can't you?",
    "No problem. I'll get you two phoenix crossbows"
  )
  self.giveKatrineTheCrossbows = NpcStep:new(self, "Give Katrine the two Phoenix crossbows.", id.NPC.KATRINE, KATRINE, self.crossbows)
  self.climbTheStairs = LocStep:new(self, "Head north through the door and up the stairs.", id.Loc.FAI_VARROCK_STAIRS, BLACKARM_STAIRS)
    :addCoords(BLACKARM_STAIRS)
  self.searchTheCupboard =
    LocStep:new(self, "Search the cupboard on the eastern wall for the other half of the shield.", CUPBOARDS, CUPBOARD)

  self.combineTheHalves = DetailedStep:new(self, "Use one half of the shield on the other.", nil, self.rightHalf, self.leftHalf)
  self.talkToRoald =
    NpcStep:new(self, "Take the restored shield to King Roald in Varrock Palace.", id.NPC.KING_ROALD, KING_ROALD, self.restoredShield)
      :addDialogStep("Talk about the Shield of Arrav")
end

---@param step Step
---@param going string
---@param row Step? The listed step to light, when it is not the one being walked to.
---@return ConditionalStep
function ShieldOfArrav:inTheHideout(step, going, row)
  local down = LocStep:new(self, "Climb down the ladder " .. going .. ".", id.Loc.FAI_VARROCK_LADDER_DEEP, HIDEOUT_LADDER)
    :addCoords(HIDEOUT_LADDER)
  local owner = row or step
  owner:addSubSteps(down)
  return ConditionalStep:new(self, down):addStep(self.inHideout, step)
end

---@param step Step
---@param going string
---@return ConditionalStep
function ShieldOfArrav:aboveGround(step, going)
  local out = LocStep:new(self, "Climb out of the hideout " .. going .. ".", id.Loc.PHOENIXLADDER, HIDEOUT_LADDER_UP)
  local down = LocStep
    :new(self, "Climb down from the weapon stash " .. going .. ".", id.Loc.FAI_VARROCK_LADDER_TALLER_TOP, STASH_LADDER_DOWN)
    :addCoords(STASH_LADDER_DOWN)
  step:addSubSteps(out, down)
  return ConditionalStep:new(self, step):addStep(self.inHideout, out):addStep(self.inStash, down)
end

---@return ConditionalStep
function ShieldOfArrav:joinTheBlackArm()
  local AND = Logic.AND
  return ConditionalStep:new(self, self:aboveGround(self.climbToTheStash, "to fetch the crossbows"))
    :addStep(Logic.NOT(self.stravenToldOfLoot), self:inTheHideout(self.askStravenAboutLoot, "back to Straven"))
    :addStep(Logic.NOT(self.stravenToldWhereTheyAre), self:inTheHideout(self.askStravenWhereToFind, "back to Straven"))
    :addStep(AND(self.blackArmMember, self.inBlackArmUpstairs), self.searchTheCupboard)
    :addStep(self.blackArmMember, self.climbTheStairs)
    :addStep(AND(self.crossbows, self.katrineWantsCrossbows), self:aboveGround(self.giveKatrineTheCrossbows, "to reach Katrine"))
    :addStep(AND(self.crossbows, self.toldAboutBlackArm), self:aboveGround(self.talkToKatrine, "to reach Katrine"))
    :addStep(self.crossbows, self:aboveGround(self.talkToCharlie, "to reach Charlie"))
    :addStep(self.inStash, self.takeTheCrossbows)
end

function ShieldOfArrav:loadSteps()
  local findTheBook = ConditionalStep:new(self, self.searchTheBookcase):addStep(self.book, self.readTheBook)

  local meetStraven = self:inTheHideout(self.talkToStraven, "south-east of Varrock, between the two pubs")

  local handItOver = self:inTheHideout(self.returnToStraven, "back to Straven")
  local proveYourLoyalty = ConditionalStep:new(self, self:aboveGround(self.pickpocketJonny, "to reach the Blue Moon Inn"))
    :addStep(self.report, handItOver)

  local toTheKing = self:aboveGround(self.talkToRoald, "to reach the palace")
  local catchUpWithStraven = self:inTheHideout(self.stravenStillWantsIt, "back to Straven", self.returnToStraven)
  local getBothHalves = ConditionalStep:new(self, self:inTheHideout(self.searchTheChest, "back to the hideout"))
    :addStep(self.restoredShield, toTheKing)
    :addStep(Logic.AND(self.rightHalf, self.leftHalf), self.combineTheHalves)
    :addStep(self.report, catchUpWithStraven)
    :addStep(self.rightHalf, self:joinTheBlackArm())

  return {
    [0] = self.talkToReldo,
    [1] = findTheBook,
    [2] = self.talkToReldoAgain,
    [3] = self.talkToBaraek,
    [4] = meetStraven,
    [5] = proveYourLoyalty,
    [6] = getBothHalves,
  }
end

function ShieldOfArrav:getRequiredItems() return { self.coins } end

function ShieldOfArrav:getRewards()
  return {
    Rewards:questPoints(1),
    Rewards:item("Coins", 1200, id.Obj.COINS),
    Rewards:new("5 kudos and an antique lamp from Historian Minas, for members"),
  }
end

function ShieldOfArrav:getSections()
  return {
    Section:new("A librarian's quest", {
      self.talkToReldo,
      self.searchTheBookcase,
      self.readTheBook,
      self.talkToReldoAgain,
      self.talkToBaraek,
    }),
    Section:new("The Phoenix Gang", {
      self.talkToStraven,
      self.pickpocketJonny,
      self.returnToStraven,
      self.searchTheChest,
    }),
    Section:new("The Black Arm Gang", {
      self.askStravenAboutLoot,
      self.askStravenWhereToFind,
      self.climbToTheStash,
      self.takeTheCrossbows,
      self.talkToCharlie,
      self.talkToKatrine,
      self.giveKatrineTheCrossbows,
      self.climbTheStairs,
      self.searchTheCupboard,
    }),
    Section:new("Finishing up", {
      self.combineTheHalves,
      self.talkToRoald,
    }),
  }
end

return ShieldOfArrav
