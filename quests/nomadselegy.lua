return {
  id = "nomadselegy",
  title = "Nomad's Elegy",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 75, text = "75 Construction" },
      { skill = "Mining", level = 75, text = "75 Mining" },
      { skill = "Woodcutting", level = 75, text = "75 Woodcutting" }
    },
    quests = {
      { title = "Dishonour among Thieves" },
      { title = "Nomad's Requiem" },
      { title = "Heart of Stone" },
      { title = "The Mighty Fall" },
      { title = "Throne of Miscellania" },
      { title = "The Void Stares Back" }
    }
  },
  itemsRequired = {
    { name = "2 Free Inventory Spaces" }
  },
  recommended = {
    items = {
      { name = "105 Combat or more is strongly recommended" },
      { id = 22370, name = "Dreadnips" },
      { name = "Any shield (to use Resonance) for Nomad's charged blast in second phase" },
      { name = "High-healing food and combat equipment" },
      {
        name = "Magic style is preferred for the use of Guthix staff's affinity debuff when fighting Nomad"
      },
      { name = "Debuff spells are helpful as well" },
      { name = "Stat-boosting combat potions (such as overloads)" },
      { name = "The Dominion marker does not work in the fight against Nomad" },
      { name = "A beast of burden for the fight against Nomad" },
      { name = "Aggression potions for the Bandosian afterlife and protecting the battering ram" }
    }
  },
  enemies = {
    { name = "Nomad (level 799)" },
    { name = "Bandosians" },
    { name = "Order of Ascension members" },
    { name = "Shame" },
    { name = "Guilt" }
  },
  rewards = {
    other = { "50,000 Construction XP lamp", "50,000 Mining XP lamp", "50,000 Woodcutting XP lamp", "50,000 combat XP lamp", "Soul-in-a-box blueprint", "Urn enhancer blueprint" }
  },
  steps = {
    {
      id = "s5570",
      info = { "If you die, you will be returned to Death's office and will have to leave and re-enter via Death's Hourglass (i.e. not War's Retreat) to resume progress with the quest." },
      text = "Make sure you have combat equipment but not your familiar from this point.",
      trackerValue = 0
    },
    {
      id = "s5571",
      text = "Speak to Zimberfizz in the Soul Wars area. (Chat 2-OK)",
      trackerValue = 1
    },
    {
      id = "s5572",
      info = { "Investigate Nomad's tent to the east.", "Investigate the throne, some crystals to the west, and sticky goo south of that.", "Investigate the strange emissions to the southwest. You will be sent to Death's Realm." },
      text = "Investigate these Locations in Additional Information.",
      trackerValue = 2
    },
    {
      id = "s5573",
      text = "Go through the dialogue and travel through Death's door to the north.",
      trackerValue = 3
    },
    { id = "s5574", text = "Speak to Death again. (Chat 1-5)", trackerValue = 4 },
    {
      id = "s5575",
      info = { "You cannot bring your familiar here." },
      text = "Embark on the Bloodstained Jetty to the north-east. (Chat 1)",
      trackerValue = 5
    },
    {
      id = "s5576",
      info = { "If you leave the Underworld, you can return by entering Death's Office from Draynor. Do not enter from War's Retreat." },
      text = "Defeat oncoming waves of Bandosians to protect the cave goblins. There are three waves, and progress is saved after each wave. Aggression potions can help, though some of the Bandosians can slip past.",
      trackerValue = 6
    },
    {
      id = "s5577",
      text = "Embark on the Dusty Jetty to the north-west. (Chat 1)",
      trackerValue = 7
    },
    { id = "s5578", text = "Speak to Astrid/Brand.", trackerValue = 8 },
    {
      id = "s5579",
      text = "Speak to Korasi/Jessika in the house north of Bob's Brilliant Axes.",
      trackerValue = 9
    },
    {
      id = "s5580",
      text = "Travel to the south-west of Lumbridge Castle grounds. Speak to Wizard Grayzag for half of Korasi's/Jessika's memories. (Chat 1-3-2-2-4-1)",
      trackerValue = 10
    },
    {
      id = "s5581",
      text = "Travel to the 2nd floor^([US]) of the Lumbridge Castle wall using the southern gate ladder (not within the main castle keep), and speak to the person you saved in The Void Stares Back to recover the other half of Korasi's/Jessika's memory.",
      trackerValue = 11
    },
    {
      id = "s5582",
      text = "Combine the memory halves, and return Korasi's/Jessika's completed memory to her north of Bob's Axes.",
      trackerValue = 12
    },
    {
      id = "s5583",
      text = "Talk to Hazelmere on the 2nd floor^([US]) of Lumbridge castle.",
      trackerValue = 13
    },
    {
      id = "s5584",
      info = { "Above where the bank normally is by using the ladder on the north side of the building." },
      text = "Find and talk to him again on the 2nd floor^([US]) and above on the 4th floor^([US]).",
      trackerValue = 14
    },
    {
      id = "s5585",
      info = { "Not within the main castle keep." },
      text = "Climb either of the two tower ladders of the castle gate; he will be on the 3rd floor^([US]).",
      trackerValue = 15
    },
    {
      id = "s5586",
      text = "Speak to Hazelmere in what would normally be Bob's Axes.",
      trackerValue = 16
    },
    { id = "s5587", text = "Speak to Hazelmere west of Lumbridge Castle.", trackerValue = 17 },
    { id = "s5588", text = "Speak to Hazelmere next to Astrid/Brand. (Chat 1)", trackerValue = 18 },
    {
      id = "s5589",
      text = "Speak to Xenia in the Lumbridge Castle 1st floor^([US]). (Chat ~)",
      trackerValue = 19
    },
    {
      id = "s5590",
      info = { "Kill Guilt, pick up the guilt ridden key, then open and search the chest for a Xenia memory half. The key will not drop if you are in a group." },
      text = "Attempt to open the chest in the northern room on the 2nd floor^([US]).",
      trackerValue = 20
    },
    {
      id = "s5591",
      info = { "Kill Shame, pick up the shame filled key, then open and search the chest for a other Xenia memory half." },
      text = "Climb to the 3rd floor^([US]) and attempt to open the chest in the room.",
      trackerValue = 21
    },
    {
      id = "s5592",
      text = "Combine the memory halves and return the completed memory to Xenia.",
      trackerValue = 22
    },
    { id = "s5593", text = "Talk to Astrid/Brand. (Chat ~)", trackerValue = 23 },
    { id = "s5594", text = "Enter the portal to leave.(Chat 1)", trackerValue = 24 },
    { id = "s5595", text = "Plan the war table in the centre area.", trackerValue = 25 },
    {
      id = "s5596",
      info = { "The player must go through dialogue asking him all the questions.", "To fully interrogate him instead, threaten him until it is no longer effective.", "Then use Zanik's Good Cop option and Xenia's Bad Cop option until his sanity is about 50%.", "Then use Charm to lower his willpower to about 50% as well. Finally raise his sanity back up to about 80% using Zanik's Bad Cop option and Xenia's Good Cop Option.", "Ask the questions, and his answers should be sane and cooperative.", "Once answered, choose whether to kill or release him (choice currently has no effect on future events)" },
      text = "Begin torturing Legio Septimus. Select Threaten him, then 'remove' crystals until Legio dies. (Chat 1-1-1-2-3-4-5-2-1-2-3-4-2-2-2-2-2-3-3-3-3-3-3-3-3-3-3)",
      trackerValue = 26
    },
    {
      id = "s5597",
      info = { "If you fail at any point, just go back in and click on the War Table" },
      text = "Click the war table and select any two companions.",
      trackerValue = 27
    },
    {
      id = "s5598",
      info = { "You can put both companions on the same material; by time you complete the other, they will be finished." },
      text = "Collect 25 wood and 25 metal.",
      trackerValue = 28
    },
    { id = "s5599", text = "Leave through the exit once complete.", trackerValue = 29 },
    { id = "s5600", text = "Build the battering ram to the north.", trackerValue = 30 },
    { id = "s5601", text = "Return to the war table.", trackerValue = 31 },
    {
      id = "s5602",
      text = "Slowly walk the battering ram across the bridge and through the doors.",
      trackerValue = 32
    },
    {
      id = "s5603",
      info = { "It is recommended to use an Aggression potion for this next part, to keep the focus of the enemies on you rather than the battering ram.", "Suggestion 1: Put Zanik north-west by battering ram, Death north-east and the remaining four block off the start of the bridge while fighting.", "Suggestion 2: Place your companions three on each side of the ram, and stand on the bridge's edge blocking off all the monsters while using an aggression potion which requires level 82 Herblore. Fight or withstand the attacks until the ram is done." },
      text = "Choose to either head north and assault the fortress head-on, or if you unlocked the information in the earlier interrogation, detour through the east door and enter the secret passage in the north wall of the cave, which will bypass the second half of the assault. Read Additional Information for some Suggestions and Recommendations.",
      trackerValue = 33
    },
    {
      id = "s5604",
      text = "Once inside, you'll have to fight Nomad it is recommended to read ahead particularly in the Additional Information for Xenia.",
      trackerValue = 34
    },
    {
      id = "s5605",
      info = { "If at any point you wish to leave, go back to the entrance and select \"quick leave\".", "When you return, you will resume the fight at the beginning of that phase.", "If you die, your gravestone spawns outside Death's Hourglass." },
      text = "Dwindle away Nomad's health, and move away from the centre of the bridge to avoid Gielinor's hand. Also move away from shadows that appear on the ground to avoid rapid powerful magic attacks. Use Surge if you can.",
      trackerValue = 35
    },
    {
      id = "s5606",
      info = { "Use Fire Blast when Rorarii are present.", "Use Shield Dome when Gladii are present.", "Use Shadow Stalk when Scutarii are present.", "Every time you attack a Capsarii, it will heal Xenia for a small amount." },
      text = "Stand in the middle of each of the three sections in the area and constantly use the 3 abilities made available. Move to the next one when one side is finished.",
      trackerValue = 36
    },
    {
      id = "s5607",
      text = "In addition to the previous phase's attacks, when Nomad teleports you near him and orders you to 'face his wrath', switch to your shield to use Resonance to negate any and all damage from the attack.",
      trackerValue = 37
    },
    {
      id = "s5608",
      text = "Go directly north, south, east and west of Gielinor. Each time provoking him and quickly getting out of the way, to then use Scythe on the hand, and finally claim the released spirit.",
      trackerValue = 38
    },
    {
      id = "s5609",
      text = "In addition to the previous phases' attacks, Nomad will create a clone of himself when he reaches half health. Kill them both (you might kill Nomad first, in which case you will move on).",
      trackerValue = 39
    },
    {
      id = "s5610",
      info = { "The more souls you release, the more powerful the attack reflected onto Gielinor will be.", "Once all souls have been released, continue circling until Gielinor stops firing the beam, then shield yourself from Gielinor's attack with the ability, in order to reflect the damage onto Gielinor.", "You will have to repeat this process a few times." },
      text = "Quickly and without stopping, run around the area anti-clockwise, releasing the souls as you get in the middle of a group of them. Make sure to get over half of the initial total number of spirits.",
      trackerValue = 40
    },
    {
      id = "s5611",
      info = { "Protect from Melee or Deflect Melee, especially combined with Devotion, can reduce or negate much of Nomad's damage in this phase, though the speed of his attacks can still be problematic." },
      text = "In this phase, Nomad will only be using rapid melee attacks. Kill him by any means, if using Ranged or Magic, then you can run around the room to avoid damage from Nomad, using Surge to gain distance. Watch out for Gielinor's attacks.",
      trackerValue = 41
    },
    { id = "s5612", text = "Choose who ends Gielinor. (Chat ~)", trackerValue = 42 },
    { id = "s5613", text = "Decide Nomad's fate. (Chat ~-~-~)", trackerValue = 43 },
    { id = "s5614", text = "After the cutscene, speak with Death. (Chat ~)", trackerValue = 44 },
    { id = "s5615", text = "Choose Zanik's fate. (Chat ~-~-~)", trackerValue = 45 },
    { id = "s5616", text = "Quest complete!", trackerValue = 46 }
  },
  spec = "1.0"
}
