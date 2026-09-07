local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local IfaceWalk = require("src/render/ifacewalk")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local Shapes = require("src/render/shapes")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local TOWER_ENTRANCE = wp(3101, 3170, 0)
local BEAM = wp(3102, 3155, 0)
local BEAM_TOP = wp(3102, 3155, 2)
local BRIDGE = wp(3104, 3187, 0)
local TRAIBORN = wp(3092, 3159, 2)
local SEDRIDOR = wp(3096, 3147, 2)
local ELLARON = wp(3110, 3159, 2)
local EAST_BOOKCASE = wp(3112, 3155, 0)
local ORGAN = wp(3101, 3138, 0)
local SEASHORE_DOOR = wp(3132, 3168, 0)
local SHRINE_ROOM = wp(1697, 6112, 0)
local GUARDIAN = wp(1683, 6112, 0)
local GUARDIANS_DOOR = wp(1684, 6111, 0)
local BRIDGE_STATUE = wp(1628, 6104, 0)
local SPIRAL_STAIRS = wp(1623, 6111, 0)
local STAIRWELL_DOOR = wp(1637, 6111, 0)
local EXIT_STAIRS = wp(1706, 6111, 0)
local CHAMBER = wp(1620, 6176, 0)
local CIRCLE = wp(1622, 6176, 0)
local CHAMBER_STAIRS = wp(1609, 6174, 0)
local RUINS_ENTRANCE = wp(3129, 3168, 0)

local ARIANE_AT_THE_DOOR = { id.NPC.ARIANE1_ARIANE_APPEARANCE, id.NPC.ARIANE1_ARIANE_AT_ENTRANCE }
local ARIANE_ON_THE_BRIDGE = { id.NPC.ARIANE1_ARIANE_APPEARANCE_DEJECTED, id.NPC.ARIANE1_ARIANE_OUTSIDE_TOWER }
local ARIANE_AT_THE_RUINS = { id.NPC.ARIANE1_ARIANE_APPEARANCE, id.NPC.ARIANE1_ARIANE_OUTSIDE_BASEMENT_ENTRANCE }
local ARIANE_IN_THE_SHRINE = { id.NPC.ARIANE1_ARIANE_IN_SHRINE_ROOM }
local ARIANE_IN_THE_CHAMBER = {
  id.NPC.ARIANE1_ARIANE_IN_SPELLCASTING_CHAMBER,
  id.NPC.ARIANE1_ARIANE_IN_STAIRWELL,
  id.NPC.ARIANE1_ARIANE_STRUCK_DOWN,
}
local TRAIBORNS = { id.NPC.ARIANE1_TRAIBORN_APPEARANCE, id.NPC.ARIANE1_TRAIBORN, id.NPC.LOVE_WIZARDSTOWER_TRAIBORN }
local SEDRIDORS = {
  id.NPC.ARIANE1_SEDRIDOR,
  id.NPC.ARIANE1_SEDRIDOR_STANDING,
  id.NPC.ARIANE1_ARCHMAGE_SEDRIDOR_IN_LIBRARY,
  id.NPC.ARIANE1_ARCHMAGE_SEDRIDOR_STANDING_APPEARANCE,
  id.NPC.LOVE_WIZARDSTOWER_SEDRIDOR,
}
local ELLARONS = { id.NPC.ARIANE1_ELLARON_APPEARANCE, id.NPC.ARIANE1_ELLARON, id.NPC.ARIANE2_ELLARON_SCRIPTED_SEQUENCE }
local LIBRARY_VORTEX = id.NPC.ARIANE1_LIBRARY_WRAITH
local VORTICES = { "Blue vortex", "Red vortex", "Green vortex", "Grey vortex" }
local RUNE_GUARDIAN = id.NPC.ARIANE1_RUNE_GUARDIAN

local BEAMS = {
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_APPEARANCE_NORMAL,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0_WITH_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_WITH_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_NO_OPS,
}
local BOOKCASE = id.Loc.WIZTOWER2012_LIBRARY_BOOKCASE
local GRAND_ORGANS = { id.Loc.WIZTOWER2012_GRAND_ORGAN, id.Loc.WIZTOWER2012_GRAND_ORGAN_OP, id.Loc.WIZTOWER2012_GRAND_ORGAN_NOOP }
local SEASHORE_DOORS = {
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR,
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR_CLOSED,
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR_OPENING,
}
local STATUES = {
  id.Loc.ARIANE_STATUE_BRIDGE_MULTI,
  id.Loc.ARIANE_STATUE_BRIDGE_STILL,
  id.Loc.ARIANE_STATUE_BRIDGE_MOVING,
  id.Loc.ARIANE_STATUE_BRIDGE_MOVED,
}
local STAIRS_DOWN = id.Loc.ARIANE_DOOR_SPIRAL_STAIRS_DOWN
local MAGIC_CIRCLE = id.Loc.ARIANE_MAGIC_CIRCLE
local RUINS_EXIT = id.Loc.ARIANE_BASEMENT_RUINS_ENTRANCE_STAIRS_OP
local STAIRS_UP = id.Loc.ARIANE_DOOR_LEVEL1_SPIRAL_STAIRS_1A

local ARIANE_BRIDGE_LINES = {
  "I've spoken to some of the wizards...",
  "Wizard Traiborn said something came through the library floor.",
  "Then let's get down there and investigate!",
  "I'll get right on it.",
}

local WIZARD_LINES = {
  "Have you seen anything unusual lately?",
  "In the power beam?",
  "Where do these things come from?",
  "Ariane says the tower is in danger.",
  "What are you going to do?",
  "Thanks.",
}

local ORGAN_KEYBOARD = id.Interface.ARIANE1_ORGAN_KEYBOARD
local ORGAN_ROOT = 22
local CHART_FIRST, CHART_LAST = 133, 151
---@alias OrganNote { name: string, times: integer, key: integer }
---@type OrganNote[]
local ORGAN_NOTES = {
  { name = "B", times = 10, key = 51 },
  { name = "A#", times = 7, key = 117 },
  { name = "G#", times = 1, key = 116 },
  { name = "G", times = 1, key = 49 },
}

---@type table<string, { [1]: string, [2]: string }> the mark written beside an answer, and its colour
local ORDER_MARKS = { Blue = { "B", "3399ff" }, Green = { "G", "33cc33" }, Red = { "R", "ff3333" }, Grey = { "GR", "bbbbbb" } }
---@type { [1]: string, [2]: string }[] the start of each answer and the order it counts for
local ORDER_ANSWERS = {
  { "Cheat only enough", "Green" },
  { "Cheat as much as I can", "Red" },
  { "Don't cheat, as I wouldn't learn", "Grey" },
  { "Don't cheat, as it would be wrong", "Blue" },
  { "Destroy the diary without reading", "Blue" },
  { "Copy out the most important", "Green" },
  { "Pretend to destroy the diary", "Red" },
  { "Put the diary in the library", "Grey" },
  { "Challenge the wizard to a magical duel", "Blue" },
  { "Try to reason with the villagers", "Grey" },
  { "Appeal to the wizard's better nature", "Green" },
  { "Play practical jokes", "Red" },
  { "Constantly challenge him", "Red" },
  { "Show patience and compassion", "Blue" },
  { "Concentrate on his weaknesses", "Green" },
  { "Give him the resources", "Grey" },
  { "Study the ritual and make up my own mind", "Grey" },
  { "Stop the ritual", "Blue" },
  { "Make sure the demonic influence", "Green" },
  { "Go ahead with the ritual", "Red" },
  { "Compassion.", "Blue" },
  { "Balance.", "Green" },
  { "Power.", "Red" },
  { "Knowledge.", "Grey" },
}

local BEAM_TILES = { wp(3102, 3155, 0), wp(3103, 3155, 0), wp(3102, 3156, 0), wp(3103, 3156, 0) }

---@param helper Helper
---@param text string
---@param ids integer[]
---@param at CoordGrid
---@param ... Requirement
---@return NpcStep
local function ariane(helper, text, ids, at, ...) return NpcStep:new(helper, text, ids, at, ...):setAllowMultipleHighlights(false) end

---@param step NpcStep
---@return NpcStep
local function nameTheOrders(step)
  local render = step.render
  function step:nameTheOrders()
    IfaceWalk.walk(id.Interface.CHOICE_V2, function(comp)
      local text = comp.content
      if type(text) ~= "string" or text:find("<col=", 1, true) then return end
      for _, answer in ipairs(ORDER_ANSWERS) do
        if text:find(answer[1], 1, true) then
          local mark = ORDER_MARKS[answer[2]]
          pcall(function() comp.content = text .. " <col=" .. mark[2] .. ">(" .. mark[1] .. ")</col>" end)
          return
        end
      end
    end)
  end
  function step:render(overlay)
    self:nameTheOrders()
    render(self, overlay)
  end
  return step
end
--TODO: Remove in the future
---@param step LocStep
---@return LocStep
local function boxTheVortices(step)
  local renderContent = step._renderContent
  ---@return { c: CoordFine, id: string, w: integer, l: integer }[]
  function step:vortexTiles()
    local tiles = {}
    for _, name in ipairs(VORTICES) do
      for _, npc in ipairs(NPCList.ByName(name) or {}) do
        local bb = npc.aabb
        if bb ~= nil then
          local w, l = math.max(bb.width, Shapes.TILE_SIZE), math.max(bb.length, Shapes.TILE_SIZE)
          local c = CoordFine.new(npc.coordGrid.level, npc.position)
          c.position = c.position - Vector3.new(w / 2, 0, l / 2)
          tiles[#tiles + 1] = { c = c, id = "vortex:" .. tostring(npc.uid), w = w, l = l }
        end
      end
    end
    return tiles
  end
  function step:_renderContent(overlay)
    renderContent(self, overlay)
    self:_renderDynamicTiles(overlay, self:vortexTiles(), true)
  end
  return step
end

local BOTTOM_ROW = 129

---@param step LocStep
---@return LocStep
local function outlinesTheOrgan(step)
  local shutDown = step.shutDown
  function step:dropOutline()
    if self.outline then pcall(function() self.outline:Destroy() end) end
    self.outline, self.host = nil, nil
  end
  ---@return table? the organ interface while it is open
  function step:openOrgan()
    local ok, organ = pcall(function() return ui.Interfaces:GetInterface(ORGAN_KEYBOARD) end)
    self.organ = ok and organ or nil
    if self.organ == nil then self:dropOutline() end
    return self.organ
  end
  ---@param comp integer? a component of the organ, nil to hide the outline
  function step:outlineComponent(comp)
    local host = self.organ:GetComponent(ORGAN_ROOT)
    if host ~= self.host then self:dropOutline() end
    self.host = host
    local key = comp and host and self.organ:GetComponent(comp)
    if key == nil then
      if self.outline then self.outline.hidden = true end
      return
    end
    self.outline = self.outline or ui.Rectangle.new(host)
    if self.outline == nil then return end
    self.outline.fill = false
    self.outline.outlineThickness = 3
    self.outline.colour = Vector4.new(0, 1, 1, 1)
    self.outline:SetPos(key.x, key.y)
    self.outline:SetSize(key.width, key.height, 0.0, 0.0)
    self.outline:MoveToFront()
    self.outline.hidden = false
  end
  function step:shutDown()
    self:dropOutline()
    self.organ = nil
    shutDown(self)
  end
  return step
end

---@param helper RuneMysteries
---@return LocStep
local function distractAtTheOrgan(helper)
  local s = outlinesTheOrgan(
    LocStep:new(
      helper,
      "Go back to the organ on the ground floor of the tower and play any key on the bottom row, over and over, until the cutscenes have run.",
      GRAND_ORGANS,
      ORGAN
    )
  )
  local render = s.render
  function s:render(overlay)
    if self:openOrgan() ~= nil then self:outlineComponent(BOTTOM_ROW) end
    render(self, overlay)
  end
  return s
end

---@param helper RuneMysteries
---@return LocStep
local function playTheOrgan(helper)
  local s = outlinesTheOrgan(
    LocStep:new(
      helper,
      "Read both books, then play the organ at the south end of the ground floor. Press B ten times, A sharp seven times, G sharp once and G once, in any order, then take the key. The small black keys are the sharps.",
      GRAND_ORGANS,
      ORGAN,
      helper.harmonyBook,
      helper.waterBook
    )
  )
  local render, getActiveText = s.render, s.getActiveText
  ---@return table<string, integer>
  function s:chart()
    local counts = {}
    for n = CHART_FIRST, CHART_LAST do
      local comp = self.organ:GetComponent(n)
      local note = comp and type(comp.content) == "string" and comp.content:match("^%s*(%S+)%s*$") or nil
      if note then counts[note] = (counts[note] or 0) + 1 end
    end
    return counts
  end
  ---@return OrganNote?, integer
  function s:nextNote()
    local counts = self:chart()
    for _, note in ipairs(ORGAN_NOTES) do
      local played = counts[note.name] or 0
      if played < note.times then return note, played end
    end
    return nil, 0
  end
  function s:followTheChart()
    if self:openOrgan() == nil then
      self.note, self.played = nil, 0
    else
      self.note, self.played = self:nextNote()
      self:outlineComponent(self.note and self.note.key)
    end
  end
  function s:render(overlay)
    self:followTheChart()
    render(self, overlay)
  end
  function s:getActiveText()
    if self.organ == nil then return getActiveText(self) end
    if self.note == nil then return "Take the key from the organ." end
    return "Press " .. self.note.name .. ", " .. self.played .. " of " .. self.note.times .. " played."
  end
  return s
end

---@class RuneMysteries: QuestHelper
local RuneMysteries = QuestHelper:new("Rune Mysteries", "ARIANE1")

function RuneMysteries:setupZones()
  self.towerGround = Zone:new(wp(3088, 3134, 0), wp(3118, 3175, 0))
  self.towerTop = Zone:new(wp(3088, 3134, 2), wp(3118, 3175, 2))
  self.ruins = Zone:new(wp(1600, 6090, 0), wp(1710, 6190, 0))
  self.stairwell = Zone:new(wp(1610, 6095, 0), wp(1683, 6125, 0))
  self.chamber = Zone:new(wp(1605, 6150, 0), wp(1660, 6190, 0))
end

function RuneMysteries:setupRequirements()
  self.mindspike = ItemRequirement:new("Tower mindspike (air), Borann drops his by the beam", id.Obj.ARIANE1_MINDSPIKE_AIR):includeWorn()
  self.basementKey = ItemRequirement:new("Wizards' Tower basement key", id.Obj.ARIANE1_BASEMENT_KEY):setHighlightInInventory(true)
  self.harmonyBook = ItemRequirement:new("The Harmony of the Runes", id.Obj.ARIANE1_MAGIC_MUSIC_BOOK):setHighlightInInventory(true)
  self.waterBook = ItemRequirement:new("The Runes of the Spells of Water", id.Obj.ARIANE1_WATER_SPELLS_BOOK):setHighlightInInventory(true)
  self.bothBooks = Logic.AND(self.harmonyBook, self.waterBook)

  self.itemReqs = {}

  self.onTheTopFloor = ZoneRequirement:new(self.towerTop, false, "On the top floor of the tower")
  self.inTheTower = ZoneRequirement:new(self.towerGround, false, "On the ground floor of the tower")
  self.inTheRuins = ZoneRequirement:new(self.ruins, false, "In the ruins")
  self.inTheStairwell = ZoneRequirement:new(self.stairwell, false, "In the stairwell room")
  self.inTheChamber = ZoneRequirement:new(self.chamber, false, "In the spellcasting chamber")

  self.libraryFight = VarRequirement:player("ARIANE1_LIBRARY_SEQUENCE_IN_PROGRESS", 1)
  self.spokenToTraiborn = VarRequirement:player("ARIANE1_SPOKEN_TO_TRAIBORN", 1)
  self.spokenToSedridor = VarRequirement:player("ARIANE1_SPOKEN_TO_SEDRIDOR", 1)
  self.spokenToEllaron = VarRequirement:player("ARIANE1_SPOKEN_TO_ELLARON", 1)
  self.orderJoined = VarRequirement:player("ARIANE1_ORDER_JOINED", 1, ">=")
  self.feltSomething = DialogRequirement:new({ "surely you feel something" }, true, true)
  self.wishedForMoreTime = DialogRequirement:new({ "spend more time exploring the ruins" }, true, true)
end

function RuneMysteries:setupSteps()
  self.talkToAriane = ariane(self, "Talk to Ariane in the entrance to the Wizards' Tower.", ARIANE_AT_THE_DOOR, TOWER_ENTRANCE)
    :addDialogStep("What's happening here?")
    :addDialogStep("What can I do to help?")
    :addDialogStep("Accept Quest")

  self.lureTheVortex = NpcStep
    :new(
      self,
      "Pick up the Tower mindspike Borann dropped, attack the vortex with any spell and lure it into the middle of the energy beam. Stand on the far side of the beam so it comes to you, and take off any ranged, melee or necromancy armour if it will not come.",
      LIBRARY_VORTEX,
      BEAM,
      self.mindspike
    )
    :addTileMarkers(table.unpack(BEAM_TILES))
    :addDialogStep("Okay, I'll deal with this!")

  self.talkToArianeOutside = ariane(self, "Talk to Ariane on the bridge outside.", ARIANE_ON_THE_BRIDGE, BRIDGE)
    :addDialogStep("What do you want me to do?")
    :addDialogStep("I'll get on it.")
  self.clearTheLibrary = ConditionalStep:new(self, self.talkToArianeOutside):addStep(self.libraryFight, self.lureTheVortex)

  self.ascendTheBeam = LocStep:new(self, "Ascend the beam twice.", BEAMS, BEAM):addDialogStep("I'll get on it.")
  self.talkToTraiborn = NpcStep:new(self, "Talk to Wizard Traiborn in the north-west room.", TRAIBORNS, TRAIBORN)
  self.talkToSedridor = NpcStep:new(self, "Talk to Archmage Sedridor in the south room.", SEDRIDORS, SEDRIDOR)
  self.talkToEllaron = NpcStep:new(self, "Talk to Wizard Ellaron in the north-east room.", ELLARONS, ELLARON)
  self.descendTheBeam = LocStep:new(self, "Descend the beam twice, or right-click it and choose the bottom floor.", BEAMS, BEAM_TOP)
  for _, step in ipairs({ self.talkToTraiborn, self.talkToSedridor, self.talkToEllaron, self.descendTheBeam }) do
    for _, line in ipairs(WIZARD_LINES) do
      step:addDialogStep(line)
    end
  end
  self.talkToArianeAgain = ariane(self, "Go back down and tell Ariane on the bridge what Traiborn saw.", ARIANE_ON_THE_BRIDGE, BRIDGE)
  for _, line in ipairs(ARIANE_BRIDGE_LINES) do
    self.talkToArianeAgain:addDialogStep(line)
  end
  self.askTheWizards = ConditionalStep:new(self, self.ascendTheBeam)
  self.reportToAriane = ConditionalStep:new(self, self.talkToArianeAgain):addStep(self.onTheTopFloor, self.descendTheBeam)
  local wizards = {
    { self.spokenToTraiborn, self.talkToTraiborn },
    { self.spokenToSedridor, self.talkToSedridor },
    { self.spokenToEllaron, self.talkToEllaron },
  }
  self.askTheWizards:addStep(Logic.AND(self.spokenToTraiborn, self.spokenToSedridor, self.spokenToEllaron), self.reportToAriane)
  for _, w in ipairs(wizards) do
    self.askTheWizards:addStep(Logic.AND(self.onTheTopFloor, Logic.NOT(w[1])), w[2])
  end

  self.askEllaronAboutTheRuins = NpcStep:new(self, "Talk to Wizard Ellaron about getting into the old tower.", ELLARONS, ELLARON)
    :addDialogStep("How can I get into the old tower?")
    :addDialogStep("You do know, though?")
    :addDialogStep("You mean the rumour about Water Surge?")
    :addDialogStep("What do you mean, the key lies in understanding Water Surge?")
    :addDialogStep("It's such a pity you couldn't help me. Maybe I'll visit the library.")
  self.ascendToEllaron = LocStep:new(self, "Ascend the beam twice to Wizard Ellaron.", BEAMS, BEAM)
  for _, line in ipairs(ARIANE_BRIDGE_LINES) do
    self.ascendToEllaron:addDialogStep(line)
  end
  self.goUpToEllaron = ConditionalStep:new(self, self.ascendToEllaron):addStep(self.onTheTopFloor, self.askEllaronAboutTheRuins)

  self.searchTheBookcase = LocStep:new(
    self,
    "Search the easternmost bookcase on the ground floor for The Harmony of the Runes and The Runes of the Spells of Water.",
    BOOKCASE,
    EAST_BOOKCASE
  ):addCoords(EAST_BOOKCASE)
  self.playTheOrgan = playTheOrgan(self)
  self.talkToArianeWithTheKey =
    ariane(self, "Head to the north side of the island and talk to Ariane.", ARIANE_ON_THE_BRIDGE, BRIDGE, self.basementKey)
      :addDialogStep("I've got the key to the ruins.")
      :addDialogStep("We should find out all we can.")
  self.findTheKey = ConditionalStep:new(self, self.searchTheBookcase)
    :addStep(self.basementKey, self.talkToArianeWithTheKey)
    :addStep(self.bothBooks, self.playTheOrgan)

  self.enterTheSeashoreDoor =
    LocStep:new(self, "Head east and enter the door on the seashore.", SEASHORE_DOORS, SEASHORE_DOOR, self.basementKey)
  self.talkToArianeInTheShrine = ariane(self, "Talk to Ariane.", ARIANE_IN_THE_SHRINE, SHRINE_ROOM)
    :addDialogStepWithExclusion("We should keep our minds on the job.", self.feltSomething)
    :addDialogStepWithExclusion("Yes, it's inspiring.", self.wishedForMoreTime)
    :addDialogStep("Okay, what should we do now?")

  self.enterTheRuins = ConditionalStep:new(self, self.enterTheSeashoreDoor):addStep(self.inTheRuins, self.talkToArianeInTheShrine)
  self.talkToTheGuardian = nameTheOrders(
      NpcStep:new(
        self,
        "Talk to the rune guardian. Its questions pick your order, title and hat. Answers are marked B, G, R or GR for Blue, Green, Red or Grey, so choose the title you want.",
        RUNE_GUARDIAN,
        GUARDIAN
      )
    )
    :addDialogStep("Okay, what should we do now?")
    :addDialogStep("I'm ready to be tested.")
  self.enterTheGuardiansDoor = LocStep:new(self, "Enter the door behind the rune guardian.", id.Loc.ARIANE_DOOR_OP, GUARDIANS_DOOR)
    :addCoords(GUARDIANS_DOOR)
  self.climbBehindTheStatue = LocStep:new(
    self,
    "Walk down the stairs to the gap in front of Ariane, then climb behind the statue on the wall above it and push it down.",
    STATUES,
    BRIDGE_STATUE
  )
    :addDialogStep("I'm making us a bridge.")
    :addDialogStep("Do you have a better idea?")
  self.crossAndClimbDown =
    LocStep:new(self, "Cross the fallen statue and climb down the staircase.", { STAIRS_DOWN, table.unpack(STATUES) }, SPIRAL_STAIRS)
  self.testWithTheGuardian = ConditionalStep:new(self, self.enterTheSeashoreDoor)
    :addStep(self.inTheStairwell, self.climbBehindTheStatue)
    :addStep(Logic.AND(self.inTheRuins, self.orderJoined), self.enterTheGuardiansDoor)
    :addStep(self.inTheRuins, self.talkToTheGuardian)
  self.goDownToTheChamber = ConditionalStep:new(self, self.enterTheSeashoreDoor)
    :addStep(self.inTheStairwell, self.crossAndClimbDown)
    :addStep(self.inTheRuins, self.enterTheGuardiansDoor)

  self.talkToArianeBelow = ariane(self, "Talk to Ariane.", ARIANE_IN_THE_CHAMBER, CHAMBER):addDialogStep("I wish I could have seen it.")
  self.lureAVortexIntoTheCircle = boxTheVortices(
    LocStep:new(
      self,
      "Use magic to lure a vortex into Ariane's circle and keep it there until the circle disappears. Attacking one draws it to you.",
      MAGIC_CIRCLE,
      CIRCLE
    )
  )
  ---@diagnostic disable-next-line: inject-field
  self.lureTheVortex.markerArrows = false
  self.talkToArianeAfterTheVortex = ariane(self, "Talk to Ariane again.", ARIANE_IN_THE_CHAMBER, CHAMBER)
    :addDialogStep("Never mind the history, what does that mean for us?")
    :addDialogStep("Okay, so what do we do?")
    :addDialogStep("Okay, I'll do that now.")
  local function downInTheChamber(step) return ConditionalStep:new(self, self.goDownToTheChamber):addStep(self.inTheChamber, step) end
  self.meetArianeBelow = downInTheChamber(self.talkToArianeBelow)
  self.trapAVortex = downInTheChamber(self.lureAVortexIntoTheCircle)
  self.hearArianeOut = downInTheChamber(self.talkToArianeAfterTheVortex)

  self.distractSedridor = distractAtTheOrgan(self)
  self.leaveTheChamber = LocStep:new(self, "Climb the staircase on the west side of the chamber.", STAIRS_UP, CHAMBER_STAIRS)
  self.backThroughTheDoors = LocStep:new(
    self,
    "Cross the fallen statue and go back east through the doors to the shrine room.",
    { id.Loc.ARIANE_DOOR_OP, table.unpack(STATUES) },
    STAIRWELL_DOOR
  )
  self.climbOutOfTheRuins =
    LocStep:new(self, "Take the exit at the east end of the shrine room and go back to the tower.", RUINS_EXIT, EXIT_STAIRS)
  self.talkToArianeToFinish = ariane(
    self,
    "Talk to Ariane on the east side of the island, at the entrance to the ruins.",
    ARIANE_AT_THE_RUINS,
    RUINS_ENTRANCE
  ):addDialogStep("Is there a reward?")
  self.delaySedridor = ConditionalStep:new(self, self.distractSedridor)
    :addStep(self.inTheChamber, self.leaveTheChamber)
    :addStep(self.inTheStairwell, self.backThroughTheDoors)
    :addStep(self.inTheRuins, self.climbOutOfTheRuins)
  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function RuneMysteries:loadSteps()
  local steps = {
    [0] = self.talkToAriane,
    [10] = self.clearTheLibrary,
    [30] = self.talkToArianeOutside,
    [40] = self.askTheWizards,
    [50] = self.goUpToEllaron,
    [60] = self.findTheKey,
    [90] = self.enterTheRuins,
    [101] = self.testWithTheGuardian,
    [120] = self.meetArianeBelow,
    [130] = self.trapAVortex,
    [140] = self.hearArianeOut,
    [150] = self.delaySedridor,
    [160] = self.talkToArianeToFinish,
    [170] = self.questComplete,
  }
  -- There alot of weird bumps to the main var...So this accounts for those by 1 incremental bumps
  for v = 1, 169 do
    steps[v] = steps[v] or steps[v - 1]
  end
  return steps
end

function RuneMysteries:getRequiredItems() return self.itemReqs end
function RuneMysteries:getRecommendedItems() return {} end

function RuneMysteries:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.item("Magic lamp (250 xp)", 1, id.Obj.ARIANE1_MAGIC_LAMP),
    Rewards.experience("Runecrafting", 250),
    Rewards.item("Tower mindspike", 1, id.Obj.ARIANE1_MINDSPIKE_AIR),
    Rewards.item("First tower hat", 1, id.Obj.ARIANE1_REWARD_HAT_BLUE),
    Rewards.item("Air talisman", 1, id.Obj.AIR_TALISMAN),
    Rewards.item("Mind rune", 70, id.Obj.MINDRUNE),
    Rewards.unlock("The Blue, the Green, the Grey or the Red title, from the rune guardian"),
  }
end

function RuneMysteries:getSections()
  return {
    Section:new("Getting started", { self.talkToAriane, self.lureTheVortex }),
    Section:new("The old tower", {
      self.talkToArianeOutside,
      self.ascendTheBeam,
      self.talkToTraiborn,
      self.talkToSedridor,
      self.talkToEllaron,
      self.descendTheBeam,
      self.talkToArianeAgain,
    }),
    Section:new(
      "The hidden key",
      { self.ascendToEllaron, self.askEllaronAboutTheRuins, self.searchTheBookcase, self.playTheOrgan, self.talkToArianeWithTheKey }
    ),
    Section:new("Descent", {
      self.enterTheSeashoreDoor,
      self.talkToArianeInTheShrine,
      self.talkToTheGuardian,
      self.enterTheGuardiansDoor,
      self.climbBehindTheStatue,
      self.crossAndClimbDown,
      self.talkToArianeBelow,
      self.lureAVortexIntoTheCircle,
      self.talkToArianeAfterTheVortex,
    }),
    Section:new("Finishing up", {
      self.leaveTheChamber,
      self.backThroughTheDoors,
      self.climbOutOfTheRuins,
      self.distractSedridor,
      self.talkToArianeToFinish,
      self.questComplete,
    }),
  }
end

return RuneMysteries
