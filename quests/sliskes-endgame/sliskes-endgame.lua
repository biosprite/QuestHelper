-- Sliske's Endgame.
-- QUEST_ENDGAME_MAIN (varp 6697): 32 offered, 33 accepted, plus one bit per invitation.
-- QUEST_ENDGAME_MAIN_RESET (varp 6698): 5,10,...,40 through the summit into the
-- labyrinth; puzzle completions set its high bits.
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local MazeData = require("quests/sliskes-endgame/mazedata")
local MazeRouteStep = require("quests/sliskes-endgame/mazeroutestep")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Reward = require("src/rewards")
local Section = require("src/section")
local SectionRequirement = require("quests/sliskes-endgame/sectionrequirement")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

---@class SliskesEndgame: QuestHelper
local SliskesEndgame = QuestHelper:new("Sliske's Endgame", "SLISKES_ENDGAME")

-- The quest config's masterQuestVars is the journal var; track QUEST_ENDGAME_MAIN instead.
local MASTER_VAR = "QUEST_ENDGAME_MAIN"

-- The var carries incidental flags; canonicalize to accepted marker + invitation bits.
local INVITE_MASK = 0x7C0000
---@param value integer
---@return integer
function SliskesEndgame:normalizeProgress(value)
  if value < 33 then return value end
  return 33 + (value & INVITE_MASK)
end

---@return VarType?
function SliskesEndgame:getProgressVar() return var.VarPlayer[MASTER_VAR] end

local RELOMIA_DRAYNOR = 17134
local RELOMIA_HEART = 23808 -- parent 23807
local SEREN_INSTANCE = 21556 -- parent 23907
local SARADOMIN_FALADOR = 23776 -- parent 23775
local ZAMORAK_BKF = 23799 -- parent 23797
local DEATH_OFFICE = 23908
local NOMAD_SUMMIT = 23829
local BEAM_OF_LIGHT = 23876 -- nameless moving NPC, one per labyrinth section
local _LOC_MAZE_BARRIER = 106213 -- QUEST_ENDGAME_LABYRINTH_DOOR_MAGIC
local _LOC_SHADOWCASTER = 106083 -- QUEST_ENDGAME_SHADOWCASTER_ROTATE
local _LOC_SOLUTION_PANEL = 106060 -- QUEST_ENDGAME_PUZZLE_SOLUTION_PANEL

local inSW = SectionRequirement:new(MazeData.sections.SW)
local inMask = SectionRequirement:new(MazeData.sections.MASK)
local outsideMaze = Logic.NOT(RegionRequirement:new())
local LOC_TOV_STAIRS_UP = 92435 -- ELFCITY_TOWER_OF_VOICES_STAIRS_UP
local LOC_FALADOR_LADDER_UP = 11727 -- FAI_FALADOR_CASTLE_LADDER_UP
local LOC_FALADOR_STAIRS = 11734 -- FAI_FALADOR_CASTLE_STAIRS
local LOC_ARMADYL_TOWER_STAIRS = 88810 -- _6AWE2_ARMADYL_TOWER_GF_STAIRS
local LOC_ARMADYL_SURFACE = 106037 -- QUEST_ENDGAME_SURFACE_ARMADYL
local LOC_UNDERWORLD_PORTAL = 127139 -- UNDERWORLD_ENTRANCE
local LOC_DEATHS_HOURGLASS = 96780 -- BSLAY_2014_PORTAL_TIMER_OP

-- QUEST_ENDGAME_MAIN invitation bits
local BIT_SEREN = 1 << 19
local BIT_SARADOMIN = 1 << 18
local BIT_ARMADYL = 1 << 22
local BIT_ZAMORAK = 1 << 20
local BIT_DEATH = 1 << 21
local ACCEPTED = 33

function SliskesEndgame:setupZones()
  -- Source-space zones; ZoneRequirement maps the player's region coord back to source.
  self.serenInstance = Coords.Zone:new(Coords.worldPoint(2176, 3328, 2), Coords.worldPoint(2239, 3391, 2))
  self.armadylInstanceL2 = Coords.Zone:new(Coords.worldPoint(2968, 688, 2), Coords.worldPoint(3007, 727, 2))
  self.armadylInstanceL3 = Coords.Zone:new(Coords.worldPoint(2968, 688, 3), Coords.worldPoint(3007, 727, 3))
  self.deathsOffice = Coords.Zone:new(Coords.worldPoint(384, 640, 0), Coords.worldPoint(447, 703, 0))
  self.faladorCastleGround = Coords.Zone:new(Coords.worldPoint(2954, 3326, 0), Coords.worldPoint(2998, 3358, 0))
  self.faladorCastleFloor1 = Coords.Zone:new(Coords.worldPoint(2954, 3326, 1), Coords.worldPoint(2998, 3358, 1))
end

function SliskesEndgame:setupSteps()
  local talkToRelomia =
    NpcStep:new(self, "Talk to Relomia in Draynor Village and accept the quest.", { RELOMIA_DRAYNOR }, Coords.worldPoint(3093, 3263, 0))
  talkToRelomia:addDialogStep("Sliske's Endgame."):addDialogStep("Accept Quest")
  -- startStep, not self.start: that would shadow Helper:start()
  self.startStep = talkToRelomia

  do
    local travel = LocStep:new(
      self,
      "Climb the stairs in the Tower of Voices in Prifddinas and choose to speak with Seren.",
      { LOC_TOV_STAIRS_UP },
      Coords.worldPoint(2216, 3364, 1)
    )
    travel:addDialogStep("Speak with Seren about Sliske's Endgame.")

    local cond = ConditionalStep:new(self, travel, "Give Seren and Zaros their invitation in the Tower of Voices.")
    cond:addStep(
      ZoneRequirement:new(self.serenInstance),
      NpcStep:new(self, "Talk to Seren.", { SEREN_INSTANCE }, Coords.worldPoint(2206, 3366, 2))
    )
    self.inviteSeren = cond
  end

  do
    local talk =
      NpcStep:new(self, "Talk to Saradomin on the top floor of Falador Castle.", { SARADOMIN_FALADOR }, Coords.worldPoint(2980, 3341, 2))

    local cond = ConditionalStep:new(self, talk, "Talk to Saradomin on the top floor of Falador Castle.")
    cond:addStep(
      ZoneRequirement:new(self.faladorCastleGround),
      LocStep:new(self, "Climb the ladder in the east of Falador Castle.", { LOC_FALADOR_LADDER_UP }, Coords.worldPoint(2994, 3341, 0))
    )
    cond:addStep(
      ZoneRequirement:new(self.faladorCastleFloor1),
      LocStep:new(self, "Go up the staircase west of the ladder.", { LOC_FALADOR_STAIRS }, Coords.worldPoint(2984, 3337, 1))
    )
    self.inviteSaradomin = cond
  end

  -- Armadyl's tower instance reports source level+1, hence the two zone levels
  do
    local travel =
      LocStep:new(self, "Teleport up Armadyl's tower, west of Falador.", { LOC_ARMADYL_TOWER_STAIRS }, Coords.worldPoint(2987, 3272, 0))

    local cond = ConditionalStep:new(self, travel, "Give Armadyl his invitation at the top of his tower.")
    cond:addStep(
      ZoneRequirement:new({ self.armadylInstanceL2, self.armadylInstanceL3 }),
      LocStep:new(self, "Climb the stairs and talk to Armadyl.", { LOC_ARMADYL_SURFACE }, Coords.worldPoint(3004, 716, 3))
    )
    self.inviteArmadyl = cond
  end

  self.inviteZamorak =
    NpcStep:new(self, "Talk to Zamorak inside the Black Knights' Fortress.", { ZAMORAK_BKF }, Coords.worldPoint(3023, 3540, 1))

  do
    local travel = LocStep:new(
      self,
      "Enter Death's Hourglass at the Underworld portal north of the Draynor lodestone.",
      { LOC_DEATHS_HOURGLASS, LOC_UNDERWORLD_PORTAL },
      Coords.worldPoint(3101, 3311, 0)
    )
    travel:addDialogStep("Speak to Death about 'Sliske's Endgame'.")

    local cond = ConditionalStep:new(self, travel, "Give Icthlarin his invitation in Death's office.")
    cond:addStep(
      ZoneRequirement:new(self.deathsOffice),
      NpcStep:new(self, "Talk to Death.", { DEATH_OFFICE }, Coords.worldPoint(411, 675, 0))
    )
    self.inviteDeath = cond
  end

  -- Master var is static from here; QUEST_ENDGAME_MAIN_RESET drives progression.
  do
    local returnRelomia = NpcStep:new(self, "Return to Relomia in Draynor Village.", { RELOMIA_DRAYNOR }, Coords.worldPoint(3093, 3263, 0))
    returnRelomia:addDialogStep("Sliske's Endgame.")
    self.returnRelomia = returnRelomia

    local heartCamp = NpcStep:new(
      self,
      "Bank anything you can't lose, gear up, then meet Relomia at the Heart of Gielinor camp in the Kharidian Desert.",
      { RELOMIA_HEART },
      Coords.worldPoint(3347, 2880, 0)
    )
    heartCamp:addDialogStep("Yes, I am prepared.")
    self.heartCamp = heartCamp

    local summit = Step:new(self, "Watch the summit and pick a side when Sliske asks. Your choice does not lock you out of anything.")
    self.summit = summit

    local killNomad = NpcStep:new(self, "Defeat Nomad. He cannot meaningfully hurt you here — just keep attacking.", { NOMAD_SUMMIT })
    self.killNomad = killNomad

    local reenterMaze = NpcStep:new(
      self,
      "Talk to Relomia at the Heart camp and choose 'Yes.' to re-enter the labyrinth.",
      { RELOMIA_HEART },
      Coords.worldPoint(3347, 2880, 0)
    )
    reenterMaze:addDialogStep("Yes")
    reenterMaze:setVisibleWhen(outsideMaze)
    self.reenterMaze = reenterMaze

    -- anchor = SW puzzle room, used while the beam NPC is unseen
    local mazeSpawn = PuzzleWrapperStep:new(
      self,
      MazeRouteStep:new(
        self,
        "Make your way to the puzzle room and stand in the beam of light.",
        { BEAM_OF_LIGHT },
        Coords.regionRelativePoint(104, 136, 0)
      ),
      "Explore the first area of the labyrinth and solve its puzzle."
    )
    self.mazeSpawn = mazeSpawn

    local toBarrierNE = PuzzleWrapperStep:new(
      self,
      MazeRouteStep:new(self, "Go through the barrier to the north-east.", nil, Coords.regionRelativePoint(119, 190, 0)),
      "Find a way into the next area of the labyrinth."
    )
    self.toBarrierNE = toBarrierNE

    local shadowPuzzle = PuzzleWrapperStep:new(
      self,
      MazeRouteStep:new(
        self,
        "Make your way to the mask room and rotate the four shadow casters so their faces match the solution panel.",
        nil,
        Coords.worldPoint(3927, 6707, 0)
      ),
      "Explore the mask room and solve the shadow-caster puzzle."
    )
    self.shadowPuzzle = shadowPuzzle

    local cond = ConditionalStep:new(self, shadowPuzzle, "Attend Sliske's summit at the Heart of Gielinor.")
    cond:addStep(VarRequirement:new("QUEST_ENDGAME_MAIN_RESET", 10, "<="), returnRelomia)
    cond:addStep(VarRequirement:new("QUEST_ENDGAME_MAIN_RESET", 15, "<="), heartCamp)
    cond:addStep(VarRequirement:new("QUEST_ENDGAME_MAIN_RESET", 20, "<="), summit)
    cond:addStep(VarRequirement:new("QUEST_ENDGAME_MAIN_RESET", 35, "<="), killNomad)
    local backToSWInner = MazeRouteStep:new(
      self,
      "Return south through a barrier to the first area — the beam-of-light puzzle must be solved first.",
      nil,
      Coords.regionRelativePoint(71, 64, 0)
    )
    backToSWInner:addAltTargets(Coords.regionRelativePoint(87, 64, 0), Coords.regionRelativePoint(119, 64, 0))
    local backToSW = PuzzleWrapperStep:new(self, backToSWInner, "Return to the first area of the labyrinth and solve its puzzle.")
    self.backToSW = backToSW

    local wanderBackInner =
      MazeRouteStep:new(self, "Head back through the barriers to the first area — the beam-of-light puzzle must be solved first.")
        :setSeekBoundary(true)
    local wanderBack = PuzzleWrapperStep:new(self, wanderBackInner, "Return to the first area of the labyrinth and solve its puzzle.")
    self.wanderBack = wanderBack

    local preSolve = ConditionalStep:new(self, wanderBackInner)
    preSolve:addStep(inSW, mazeSpawn)
    preSolve:addStep(inMask, backToSWInner)

    cond:addStep(outsideMaze, reenterMaze)
    -- <=40: light puzzle not yet solved; above: SW quadrant exits NE, elsewhere -> mask room
    cond:addStep(VarRequirement:new("QUEST_ENDGAME_MAIN_RESET", 40, "<="), preSolve)
    cond:addStep(inSW, toBarrierNE)
    self.postInvites = cond
  end
end

function SliskesEndgame:loadSteps()
  local steps = {}

  steps[0] = self.startStep
  steps[32] = self.startStep -- quest offered but not accepted

  -- Key each invitation-bit subset to the first god still missing.
  local gods = {
    { BIT_SEREN, self.inviteSeren },
    { BIT_SARADOMIN, self.inviteSaradomin },
    { BIT_ARMADYL, self.inviteArmadyl },
    { BIT_ZAMORAK, self.inviteZamorak },
    { BIT_DEATH, self.inviteDeath },
  }
  for mask = 0, 31 do
    local key, nextGod = ACCEPTED, nil
    for i, god in ipairs(gods) do
      if (mask >> (i - 1)) & 1 == 1 then
        key = key + god[1]
      elseif nextGod == nil then
        nextGod = god[2]
      end
    end
    steps[key] = nextGod or self.postInvites
  end

  return steps
end

function SliskesEndgame:getSections()
  return {
    Section:new("Starting off", { self.startStep }),
    Section:new("Delivering invitations", {
      self.inviteSeren,
      self.inviteSaradomin,
      self.inviteArmadyl,
      self.inviteZamorak,
      self.inviteDeath,
    }),
    Section:new("The summit", { self.returnRelomia, self.heartCamp, self.summit, self.killNomad }),
    Section:new("The labyrinth", { self.reenterMaze, self.mazeSpawn, self.toBarrierNE, self.shadowPuzzle }),
  }
end

function SliskesEndgame:getRewards()
  return {
    Reward:questPoints(3),
    Reward:new("5x 250,000 XP lamps"),
    Reward:new("Ring of Whispers, Necklace of Shadows"),
    Reward:new("3 off-hand Catalyst fragments (Hunter, Farming, Runecrafting)"),
    Reward:new("Tiny Sliske bobblehead pet"),
  }
end

return SliskesEndgame
