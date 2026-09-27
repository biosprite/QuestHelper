local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local wp = Coords.worldPoint

local PETER = wp(2956, 3207, 0)
local KING_SLIME = wp(2956, 3219, 0)
local QUEEN_SLIME = wp(2960, 3199, 0)
local CAULDRON = wp(2967, 3205, 0)
local THESSALIA = wp(3204, 3417, 0)
local EVA = wp(3250, 3408, 0)
local SHRINKING_MACHINE = wp(3250, 3407, 0)

local PETERS = { id.NPC.VALENTINES2020_MULTI_PETER, id.NPC.VALENTINES2020_NORM_PETER, id.NPC.VALENTINES2020_TOP_HAT_PETER }
local KINGS = {
  id.NPC.VALENTINES2020_MULTI_KING_SLIME,
  id.NPC.VALENTINES2020_NORM_KING_SLIME,
  id.NPC.VALENTINES2020_TOP_HAT_KING_SLIME,
}
local QUEENS = { id.NPC.VALENTINES2020_MULTI_QUEEN_SLIME, id.NPC.VALENTINES2020_NORM_QUEEN_SLIME }
local CAULDRONS = { id.Loc.HETTYCAULDRON, id.Loc.HETTYCAULDRON_NORMAL, id.Loc.HETTYCAULDRON_DRINK }

---@class OnceUponASlime: QuestHelper
local OnceUponASlime = QuestHelper:new("Once Upon a Slime", "ONCE_UPON_A_SLIME")

function OnceUponASlime:setupRequirements()
  self.giantHat = ItemRequirement:new("Giant top hat", id.Obj.VALENTINES2020_GIANT_TOP_HAT):setHighlightInInventory(true)
  self.topHat = ItemRequirement:new("Top hat", id.Obj.VALENTINES2020_REG_TOP_HAT):setHighlightInInventory(true)
  self.pinkGoop = ItemRequirement:new("Pink goop", id.Obj.VALENTINES2020_SLIME_PIECE):setHighlightInInventory(true)
  self.bucket = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY):setHighlightInInventory(true)
  self.purpleGoop = ItemRequirement:new("Bucket of purple goop", id.Obj.VALENTINES2020_LIQUID_BUCKET):setHighlightInInventory(true)

  self.rimmingtonTablets = ItemRequirement:new("Rimmington teleport", id.Obj.POH_TABLET_RIMMINGTONTELEPORT, 3)
  self.varrockTeleports = ItemRequirement:new("Varrock teleport", id.Obj.POH_TABLET_VARROCKTELEPORT, 2)
end

function OnceUponASlime:setupSteps()
  self.talkToPeter = NpcStep:new(self, "Talk to Peter, next to the well in Rimmington.", PETERS, PETER)
    :addDialogStep("Yeah, I know all about it", "Aye, I mean, yes", "Accept Quest")
  self.hearThePlan = NpcStep:new(self, "After the cutscene, continue talking to Peter.", PETERS, PETER)

  self.getTheGiantHat = NpcStep:new(
    self,
    "Talk to Thessalia in her clothing store in Varrock (lodestone: Varrock) for a giant top hat.",
    id.NPC.THESSALIA,
    THESSALIA
  ):addDialogStep("Talk about Once Upon a Slime")
  self.showPeterTheHat = NpcStep:new(self, "Talk to Peter next to the well in Rimmington.", PETERS, PETER, self.giantHat)
  self.backToThessalia = NpcStep:new(self, "Return to Thessalia.", id.NPC.THESSALIA, THESSALIA, self.giantHat)
    :addDialogStep("Talk about Once Upon a Slime")

  self.talkToEva = NpcStep:new(
    self,
    "Talk to Eva, inside the building south of the eastern bank in Varrock (lodestone: Varrock).",
    id.NPC.VALENTINES2020_EVA,
    EVA,
    self.giantHat
  )
  self.shrinkTheHat = LocStep:new(
    self,
    "Shrink Something on the Shrinking Machine. It will automatically put in the hat to shrink it.",
    id.Loc.VALENTINES2020_SHRINK_MACHINE,
    SHRINKING_MACHINE,
    self.giantHat
  ):addDialogStep("Silver Button", "Hot", "Red Button", "Increase", "No", "KSL")
  self.giveTheTopHat = NpcStep:new(self, "Go back to Peter and return the top hat.", PETERS, PETER, self.topHat)

  self.talkToPeterAgain = NpcStep:new(self, "After the cutscene, talk to Peter again.", PETERS, PETER)
  self.pokeTheQueen = NpcStep:new(self, "Poke the Queen Slime for pink goop.", QUEENS, QUEEN_SLIME)
  self.bringPeterTheGoop = NpcStep:new(self, "Talk to Peter.", PETERS, PETER, self.pinkGoop)
  self.fillTheBucket =
    LocStep:new(self, "Use the bucket on the cauldron in Hetty's house, east of the well in Rimmington.", CAULDRONS, CAULDRON, self.bucket)
  self.goopTheKing =
    NpcStep:new(self, "Use the bucket of purple goop on King Slime and watch the cutscene.", KINGS, KING_SLIME, self.purpleGoop)
  self.finishWithPeter = NpcStep:new(self, "After the cutscene, finish talking to Peter.", PETERS, PETER)
end

function OnceUponASlime:loadSteps()
  local steps = {
    [0] = self.talkToPeter,
    [5] = self.hearThePlan,
    [15] = self.getTheGiantHat,
    [20] = self.showPeterTheHat,
    [25] = self.backToThessalia,
    [30] = self.talkToEva,
    [35] = self.shrinkTheHat,
    [40] = self.giveTheTopHat,
    [50] = self.talkToPeterAgain,
    [55] = self.pokeTheQueen,
    [58] = self.bringPeterTheGoop,
    [59] = ConditionalStep:new(self, self.fillTheBucket):addStep(self.purpleGoop, self.goopTheKing),
    [70] = self.goopTheKing,
    [73] = self.finishWithPeter,
  }
  -- Off the slime and Peter morphs: King Slime shows at 7, Queen Slime at 10, the king is hidden for
  -- the top hat cutscene at 46-49 and wears it from 50, Peter wears it at 73-74.
  for v = 1, 74 do
    steps[v] = steps[v] or steps[v - 1]
  end
  return steps
end

function OnceUponASlime:getRecommendedItems() return { self.rimmingtonTablets, self.varrockTeleports } end

function OnceUponASlime:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.item("Cooking XP lamp (2,500 XP)", 1, id.Obj.ONCE_UPON_A_SLIME_REWARD_COOKING_LAMP),
    Rewards.item("Lil Miss Gloop", 1, id.Obj.VALENTINES2020_PET),
    Rewards.unlock("King Slime's Top Hat override, from Eva after the quest"),
  }
end

function OnceUponASlime:getSections()
  return {
    Section:new("Return of the king", {
      self.talkToPeter,
      self.hearThePlan,
    }),
    Section:new("Top hat shenanigans", {
      self.getTheGiantHat,
      self.showPeterTheHat,
      self.backToThessalia,
    }),
    Section:new("Shrinking Machine", {
      self.talkToEva,
      self.shrinkTheHat,
      self.giveTheTopHat,
    }),
    Section:new("Gloop gloop gloop", {
      self.talkToPeterAgain,
      self.pokeTheQueen,
      self.bringPeterTheGoop,
      self.fillTheBucket,
      self.goopTheKing,
      self.finishWithPeter,
    }),
  }
end

return OnceUponASlime
