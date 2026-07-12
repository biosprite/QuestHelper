return {
  id = "kindredspirits",
  title = "Kindred Spirits",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Agility", level = 60, text = "60 Agility" },
      { skill = "Crafting", level = 60, text = "60 Crafting" },
      { skill = "Herblore", level = 60, text = "60 Herblore" },
      { skill = "Smithing", level = 60, text = "60 Smithing" }
    },
    quests = {
      { title = "Missing, Presumed Death" }
    }
  },
  recommended = {
    items = {
      { name = "Food" },
      { id = 15707, name = "Ring of kinship" },
      { name = "Activated Burthorpe and Draynor lodestone" }
    }
  },
  rewards = {
    other = { "25,000 Agility XP lamp", "25,000 Crafting XP lamp", "25,000 Herblore XP lamp", "25,000 Smithing XP lamp", "Access to a new Barrows encounter, giving you a chance to acquire a new tier 80 augmentable barrows armour and weapon set" }
  },
  steps = {
    {
      id = "s4258",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 22762, coords = { 2883, 3503, 0 }, kind = "npc", name = "Linza" }
      },
      text = "Talk to Linza in Burthorpe, near the furnaces south of the Burthorpe lodestone (lodestone: Burthorpe). (Chat OK)",
      trackerValue = 0
    },
    {
      id = "s4259",
      dialog = { "Kindred Spirits", "Any option", "Any option" },
      highlights = {
        { id = 23808, coords = { 3092, 3263, 0 }, kind = "npc", name = "Relomia, Emissary of Sliske" }
      },
      text = "Talk to Relomia in the middle of Draynor Village (lodestone: Draynor). (Chat 1-~-~)",
      trackerValue = 1
    },
    {
      id = "s4260",
      highlights = {
        { id = 22762, coords = { 3474, 3680, 0 }, kind = "npc", name = "Linza" }
      },
      info = { "Dismiss any followers." },
      text = "Talk to Linza in south-eastern Daemonheim.",
      trackerValue = 2
    },
    {
      id = "s4261",
      dialog = { "Yes, I'm ready." },
      highlights = {
        { coords = { 3475, 3677, 0 }, kind = "tile" }
      },
      info = { "You need at least 6 free inventory spaces", "Do not skip the cutscene" },
      text = "Open the trapdoor (Chat 1)",
      trackerValue = 3
    },
    { id = "s4262", text = "Interact with the dragonkin guard.", trackerValue = 4 },
    { id = "s4263", text = "Talk to Sliske.", trackerValue = 5 },
    {
      id = "s4264",
      dialog = { "You're a better actor." },
      text = "Talk to Sliske again. (Chat 1)",
      trackerValue = 6
    },
    {
      id = "s4265",
      text = "Interact with the dragonkin guard for some dragonkin food.",
      trackerValue = 7
    },
    { id = "s4266", text = "Use the dragonkin food on the latrine.", trackerValue = 8 },
    {
      id = "s4267",
      text = "Use the plate on the loose brick, east of the latrine.",
      trackerValue = 9
    },
    { id = "s4268", text = "Use the plate half on the brick to make a blade.", trackerValue = 10 },
    {
      id = "s4269",
      text = "Use the blade on the barracks bed for a cloth strip.",
      trackerValue = 11
    },
    {
      id = "s4270",
      text = "Use the brick on the cloth strip to create a ludicrous flail.",
      trackerValue = 12
    },
    {
      id = "s4271",
      text = "Talk to Sliske to give him the ludicrous flail, which he will use to distract the guard.",
      trackerValue = 13
    },
    {
      id = "s4272",
      text = "Interact with the dragonkin guard to steal the bag of crystals.",
      trackerValue = 14
    },
    { id = "s4273", text = "Talk to Sliske to get back a cloth strip.", trackerValue = 15 },
    {
      id = "s4274",
      text = "Use the bag of crystals on the latrine to get an empty bottle.",
      trackerValue = 16
    },
    {
      id = "s4275",
      text = "Use the cloth strip on the empty bottle to create a bottle on a string.",
      trackerValue = 17
    },
    {
      id = "s4276",
      text = "Use the bottle on a string on the latrine to get a bottle of acid.",
      trackerValue = 18
    },
    { id = "s4277", text = "Talk to Sliske.", trackerValue = 19 },
    { id = "s4278", text = "Use the bottle of acid on your cell door.", trackerValue = 20 },
    { id = "s4279", text = "Talk to Sliske.", trackerValue = 21 },
    { id = "s4280", text = "Exit through either door.", trackerValue = 22 },
    {
      id = "s4281",
      dialog = { "All right Sliske, I'll do it." },
      info = { "Do not skip the cutscene" },
      text = "Watch the cutscene. (Chat 1)",
      trackerValue = 23
    },
    { id = "s4282", text = "Enter the fighting pit (stairs) directly south.", trackerValue = 24 },
    {
      id = "s4283",
      dialog = { "We need to solve this.", "Why not let them kill you?", "You are already dead." },
      text = "Talk to Dharok. (Chat 2-2-2)",
      trackerValue = 25
    },
    { id = "s4284", text = "After Dharok dies, talk to him again.", trackerValue = 26 },
    {
      id = "s4285",
      text = "Go north, navigate to the centre of the maze. Use the map here as reference.",
      trackerValue = 27
    },
    {
      id = "s4286",
      dialog = { "I think Ahrim should go left.", "You'd let someone else be hurt?", "That's no reason to hurt someone else." },
      text = "First choice. (Chat 3-1-2)",
      trackerValue = 28
    },
    {
      id = "s4287",
      dialog = { "I think Ahrim should be hurt.", "Then suffer now so it won't be as bad later.", "Think about the innocents Ahrim." },
      text = "Second choice. (Chat 3-1-3)",
      trackerValue = 29
    },
    {
      id = "s4288",
      dialog = { "I think Ahrim should be hurt.", "It's more practical to hurt you.", "Sliske won't kill you, he wants you at the end." },
      text = "Third choice. (Chat 3-2-3)",
      trackerValue = 30
    },
    {
      id = "s4289",
      dialog = { "I think Ahrim should be hurt.", "Going west gets it over with faster.", "It's the hesitation that makes it worse.", "So make there be only one choice - you." },
      text = "Fourth choice. (Chat 3-3-2-1)",
      trackerValue = 31
    },
    {
      id = "s4290",
      dialog = { "I think Ahrim should be hurt.", "Don't be weak Ahrim.", "Then fight, Ahrim!", "You'll remember it as a moment of weakness.", "You're Saradomin's holy warrior." },
      text = "Fifth choice. (Chat 3-2-3-1-2)",
      trackerValue = 32
    },
    {
      id = "s4291",
      dialog = { "I think Ahrim should be hurt.", "You're pathetic Ahrim.", "A disappointment.", "...knows he's strong enough to continue.", "...Saradomin's greatest soldier." },
      text = "Sixth choice. (Chat 3-1-3-3-2)",
      trackerValue = 33
    },
    {
      id = "s4292",
      dialog = { "Any option" },
      info = { "Do not skip the cutscene" },
      text = "Watch the cutscene. (Chat ~)",
      trackerValue = 34
    },
    { id = "s4293", text = "Enter the impressive doorway.", trackerValue = 35 },
    {
      id = "s4294",
      dialog = { "I need the Saradomin key.", "Make the cut", "Reach inside", "Go deeper", "Pull harder" },
      text = "Talk to Verac. (Chat 3-1-1-1-1)",
      trackerValue = 36
    },
    { id = "s4295", text = "Unlock the Saradomin statue.", trackerValue = 37 },
    { id = "s4296", text = "Talk to Verac.", trackerValue = 38 },
    {
      id = "s4297",
      info = { "Do not use area loot to pick up the books", "They show up as items on the minimap" },
      text = "Pick up the 4 books in the next rooms.",
      trackerValue = 39
    },
    {
      id = "s4298",
      dialog = { "Yes" },
      text = "Investigate the orrery in the larger room against the western wall. (Chat 1)",
      trackerValue = 40
    },
    {
      id = "s4299",
      info = { "If no cutscene occurs, lobby and pick up the books again, without area loot.", "Do not skip the cutscene" },
      text = "Investigate the shadow focus in the centre.",
      trackerValue = 41
    },
    {
      id = "s4300",
      dialog = { "Investigate the lever.", "Heroically" },
      text = "Investigate the lever. (Chat 3-1)",
      trackerValue = 42
    },
    {
      id = "s4301",
      text = "You can't skip the first cutscene, but you can skip the second. The third one can't be skipped again.",
      trackerValue = 43
    },
    {
      id = "s4302",
      info = { "Run to the illuminated areas and try to climb the ropes.", "*Right-click* Check on the ropes first to check if they're climbable. *Using the wrong rope will result in you taking damage and getting stunned*.", "Use Freedom and Anticipation where possible. Surge won't work.", "The falling rocks can kill you (which will be an unsafe death), but running out of time will only result in the escape sequence being reset. If either happens, the minimap will be usable in the next escape attempt." },
      text = "Escape in 120 seconds.",
      trackerValue = 44
    },
    {
      id = "s4303",
      highlights = {
        { id = 22738, coords = { 3565, 3279, 0 }, kind = "npc", name = "Dharok" }
      },
      text = "Talk to Dharok.",
      trackerValue = 45
    },
    { id = "s4304", text = "Quest complete!", trackerValue = 46 }
  },
  spec = "1.0"
}
