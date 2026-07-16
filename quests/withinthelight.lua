return {
  id = "withinthelight",
  title = "Within the Light",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 69, text = "69 Agility" },
      { skill = "Fletching", level = 70, text = "70 Fletching" },
      { skill = "Ranged", level = 75, text = "75 Ranged" },
      { skill = "Woodcutting", level = 75, text = "75 Woodcutting" },
    },
    quests = {
      { title = "Mourning's End Part II" },
      { title = "Mourning's End Part I" },
      { title = "Roving Elves" },
      { title = "Regicide" },
      { title = "Underground Pass" },
      { title = "Waterfall Quest" },
      { title = "Sheep Herder" },
      { title = "Big Chompy Bird Hunting" },
    },
  },
  itemsRequired = {
    {
      name = "Two sets of mourner gear - you will lose one set during the quest, but the gear is easier to obtain once the quest has been started.",
    },
    { id = 6104, name = "New key (may be stored on a steel key ring)" },
    { id = 6083, name = "Tarnished key" },
    { name = "Access to Death altar (talisman, tiara, wicked hood)" },
    { id = 6638, name = "Colour wheel" },
    { id = 15343, name = "Notes" },
    { id = 6653, name = "Crystal trinket" },
  },
  recommended = {
    items = {
      { name = "Food and prayer potions" },
      { id = 6103, name = "Crystal teleport seed or Tirannwn quiver 1 to teleport to Lletya" },
      { name = "Dave's spellbook to quickly teleport to West Ardougne" },
      { name = "Weapon to defend against level 95 Shadows (100 life points)" },
      { name = "Some toad crunchies for the gnome" },
    },
  },
  enemies = {
    { name = "None, but beware of dangerous Shadows" },
  },
  rewards = {
    other = {
      "35,000 Agility XP",
      "20,000 Fletching XP",
      "20,000 Ranged XP",
      "20,000 Woodcutting XP",
      "Ability to choose a destination for crystal teleport seeds",
    },
  },
  steps = {
    {
      id = "s10904",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 23894, coords = { 2351, 3172, 0 }, kind = "npc", name = "Arianwyn" },
      },
      info = {
        "Use a crystal teleport seed",
        "Use a Tirannwn quiver 1",
        "Pass through the forest from Tirannwn lodestone (lodestone: Tirannwn)",
      },
      text = "Talk to Arianwyn in Lletya in the large building to the east. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s10905",
      highlights = {
        { coords = { 2541, 3327, 0 }, kind = "tile" },
      },
      text = "With your mourner gear equipped, enter the Mourner HQ in the north-east of West Ardougne (lodestone: Ardougne) and climb down the trapdoor.",
      trackerValue = 1,
    },
    {
      id = "s10906",
      highlights = {
        { coords = { 2042, 4630, 0 }, kind = "tile" },
        { coords = { 2042, 4629, 0 }, kind = "tile" },
      },
      text = "If you need the keys, search the Head Mourner's desk in the basement's south-east room for the tarnished and new key.",
      trackerValue = 2,
    },
    {
      id = "s10907",
      highlights = {
        { coords = { 2032, 4636, 0 }, kind = "tile" },
      },
      text = "Enter the door to the west with the new key and run to the west to approach the Temple of Light.",
      trackerValue = 3,
    },
    {
      id = "s10908",
      highlights = {
        { coords = { 1934, 4640, 0 }, kind = "tile" },
      },
      info = { "Check attached image for reference" },
      text = "Unequip your gas mask and chant-to the blank teleport crystal in your backpack, whilst standing east of the first slave on the square directly between the north and south crates.",
      trackerValue = 4,
    },
    {
      id = "s10909",
      dialog = { "Talk about Within the Light.", "Stay undercover." },
      highlights = {
        { id = 23949, coords = { 2036, 4631, 0 }, kind = "npc", name = "Gnome" },
      },
      info = {
        "Optionally for the second set of mourner outfit, you can kill a mourner nearby.",
        "Talk to Head Mourner if you want to honour your deal.",
      },
      text = "After the cutscene, return to the room next to the Head Mourner's office and talk to the gnome. (Chat 1-2)",
      trackerValue = 5,
    },
    {
      id = "s10910",
      dialog = { "Sure, take it now." },
      highlights = {
        { id = 23894, coords = { 2351, 3172, 0 }, kind = "npc", name = "Arianwyn" },
      },
      info = { "Bank for food to fend against shadows." },
      text = "Use a piece of mourner's outfit on Arianwyn. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s10911",
      highlights = {
        { id = 23894, coords = { 2351, 3172, 0 }, kind = "npc", name = "Arianwyn" },
      },
      text = "Use the enchanted teleport crystal on Arianwyn.",
      trackerValue = 7,
    },
    {
      id = "s10912",
      dialog = { "About those tasks I need to do...", "I'm ready, let's go." },
      highlights = {
        { id = 23894, coords = { 2351, 3172, 0 }, kind = "npc", name = "Arianwyn" },
      },
      info = { "Dismiss your pet or familiar if you have any." },
      text = "Talk to Arianwyn and accept the teleport. (Chat 1-1)",
      trackerValue = 8,
    },
    {
      id = "s10913",
      highlights = {
        { id = 2789, coords = { 1859, 4641, 0 }, kind = "npc", name = "Thorgel" },
      },
      info = {
        "Go up the stairs to the west, up the ladder to the south, down the stairs in the centre, down again, and through the light door. Rotate the red beam west and go through another light door.",
        "Do not use death altar teleport with wicked hood at this point unless you are absolutely certain the light beam is situated to let you out of the altar room.",
      },
      text = "Proceed to Thorgel by the Death Altar in the Temple of Light. Do not teleport out of the room to the death altar until rotating the red beam back the way it started, or else the light door will be locked on return.",
      trackerValue = 9,
    },
    {
      id = "s10914",
      dialog = { "Within the Light." },
      highlights = {
        { id = 2789, coords = { 1859, 4641, 0 }, kind = "npc", name = "Thorgel" },
      },
      text = "Talk to Thorgel near the Death Altar. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s10915",
      highlights = {
        { id = 23894, coords = { 1860, 4641, 0 }, kind = "npc", name = "Arianwyn" },
      },
      text = "Talk to Arianwyn.",
      trackerValue = 11,
    },
    {
      id = "s10916",
      highlights = {
        { coords = { 1868, 4639, 0 }, kind = "tile" },
      },
      info = { "It's the moving multi-coloured 4-beam pillar to the east" },
      text = "Investigate the energised pillar.",
      trackerValue = 12,
    },
    {
      id = "s10917",
      highlights = {
        { id = 23894, coords = { 1860, 4641, 0 }, kind = "npc", name = "Arianwyn" },
      },
      text = "Talk to Arianwyn.",
      trackerValue = 13,
    },
    {
      id = "s10918",
      highlights = {
        { coords = { 1868, 4639, 0 }, kind = "tile" },
      },
      text = "(Epilepsy warning about 2s duration) Use the crystal trinket on the energised pillar.",
      trackerValue = 14,
    },
    {
      id = "s10919",
      dialog = { "I'm not even going to argue." },
      highlights = {
        { id = 23894, coords = { 1860, 4641, 0 }, kind = "npc", name = "Arianwyn" },
      },
      info = { "Speak to Arianwyn again if you need a death talisman." },
      text = "Talk to Arianwyn. (Chat 3)",
      trackerValue = 15,
    },
    {
      id = "s10920",
      highlights = {
        { coords = { 1859, 4640, 0 }, kind = "tile" },
        { coords = { 1859, 4639, 0 }, kind = "tile" },
        { coords = { 1859, 4638, 0 }, kind = "tile" },
        { coords = { 1860, 4638, 0 }, kind = "tile" },
        { coords = { 1860, 4639, 0 }, kind = "tile" },
        { coords = { 1860, 4640, 0 }, kind = "tile" },
        { coords = { 1861, 4640, 0 }, kind = "tile" },
        { coords = { 1861, 4639, 0 }, kind = "tile" },
        { coords = { 1861, 4638, 0 }, kind = "tile" },
      },
      info = { "Steps 18-24 have to be done relatively quickly or you'll have to retry" },
      text = "Enter the death ruins.",
      trackerValue = 16,
    },
    {
      id = "s10921",
      dialog = { "Within the Light.", "Okay, let's do this." },
      highlights = {
        { coords = { 2204, 4834, 0 }, kind = "tile" },
      },
      info = { "He is south of the altar, and does not appear as a yellow dot on the minimap." },
      text = "Talk to Thorgel to become energised. (Chat 1-2)",
      trackerValue = 17,
    },
    {
      id = "s10922",
      highlights = {
        { coords = { 2207, 4829, 0 }, kind = "tile" },
      },
      text = "Exit the altar via the portal south.",
      trackerValue = 18,
    },
    {
      id = "s10923",
      highlights = {
        { coords = { 1864, 4639, 0 }, kind = "tile" },
      },
      text = "Pass the door of light.",
      trackerValue = 19,
    },
    {
      id = "s10924",
      highlights = {
        { coords = { 1880, 4639, 0 }, kind = "tile" },
      },
      text = "Rotate the first pillar of light mirror by the stairs.",
      trackerValue = 20,
    },
    {
      id = "s10925",
      highlights = {
        { coords = { 1884, 4639, 0 }, kind = "tile" },
        { coords = { 1886, 4639, 0 }, kind = "tile" },
        { coords = { 1890, 4641, 1 }, kind = "tile" },
      },
      text = "Go up the first stairs and immediately take the stairs to your left (north).",
      trackerValue = 21,
    },
    {
      id = "s10926",
      highlights = {
        { coords = { 1908, 4639, 2 }, kind = "tile" },
        { coords = { 1908, 4640, 2 }, kind = "tile" },
        { coords = { 1907, 4640, 2 }, kind = "tile" },
        { coords = { 1907, 4639, 2 }, kind = "tile" },
        { coords = { 1907, 4638, 2 }, kind = "tile" },
        { coords = { 1908, 4638, 2 }, kind = "tile" },
        { coords = { 1909, 4638, 2 }, kind = "tile" },
        { coords = { 1909, 4640, 2 }, kind = "tile" },
        { coords = { 1909, 4639, 2 }, kind = "tile" },
      },
      info = { "If it speaks, you were not fast enough and have to go back to Thorgel in step(18){step 18}." },
      text = "Run all the way east then south to the large crystal and investigate it.",
      trackerValue = 22,
    },
    {
      id = "s10927",
      highlights = {
        { coords = { 1868, 4639, 0 }, kind = "tile" },
      },
      info = { "If you don't get transported, you were not fast enough, so repeat from step(18){step 18}." },
      text = "Run back down the stairs and touch the energised pillar.",
      trackerValue = 23,
    },
    {
      id = "s10928",
      highlights = {
        { coords = { 1951, 4581, 0 }, kind = "tile" },
        { coords = { 1951, 4582, 0 }, kind = "tile" },
      },
      info = {
        "For this puzzle the position of the receivers differ from player to player. Make sure you have time available to complete the following portion of the quest, as it is instanced; i.e. if you log out, return to lobby, or die, you'll appear back at the death altar room.",
      },
      text = "Once inside, search the dead slave on the ground.",
      trackerValue = 24,
    },
    {
      id = "s10929",
      highlights = {
        { coords = { 1962, 4576, 0 }, kind = "tile" },
      },
      text = "Chop, then fix the eastern crystal tree with the blue beam.",
      trackerValue = 25,
    },
    {
      id = "s10930",
      info = { "Refer to the full wiki guide if you're having trouble." },
      text = "Solve the puzzles by reflecting the beams to the opposite coloured receivers. You only have one receiver available at a time. For example: if the receiver in the end is yellow and since the opposite of yellow is blue (refer to the colour wheel), you need to direct the blue light beam to the yellow receiver. Due to how mirrors reflect, you often have to reroute, just keep trying different paths for the quickest solution.",
      trackerValue = 26,
    },
    {
      id = "s10931",
      text = "Redirect the blue light to the yellow receiver. (This enables the red light.)",
      trackerValue = 27,
    },
    {
      id = "s10932",
      text = "Redirect a combination of red and blue light to the green receiver. (This enables the green light.)",
      trackerValue = 28,
    },
    {
      id = "s10933",
      text = "Redirect a combination of blue and green light to the red receiver.",
      trackerValue = 29,
    },
    {
      id = "s10934",
      text = "Redirect all three colours to the black receiver. (When done all receivers on the western wall will be white.)",
      trackerValue = 30,
    },
    {
      id = "s10935",
      highlights = {
        { coords = { 1961, 4569, 0 }, kind = "tile" },
      },
      text = "Exit using the ladder in the south-east (not the portal).",
      trackerValue = 31,
    },
    {
      id = "s10936",
      highlights = {
        { coords = { 2013, 4580, 0 }, kind = "tile" },
      },
      info = {
        "If you die, your grave will appear behind the energised pillar. To get there, teleport to the Death Altar through the Abyss or the wicked hood if the door to the altar is unlocked. You will have to repeat the energisation process again to re-enter the platform puzzle area. Progress of the light puzzle will also be saved.",
      },
      text = "Reach the platform with the ballista by jumping between the platform and trying to avoid the spikes in the floor.",
      trackerValue = 32,
    },
    {
      id = "s10937",
      highlights = {
        { coords = { 2013, 4580, 0 }, kind = "tile" },
      },
      text = "Shoot it at the right time to hit the target.",
      trackerValue = 33,
    },
    {
      id = "s10938",
      highlights = {
        { coords = { 2025, 4569, 0 }, kind = "tile" },
      },
      text = "Go back the way you came and jump to the ladder.",
      trackerValue = 34,
    },
    {
      id = "s10939",
      highlights = {
        { coords = { 1942, 4581, 0 }, kind = "tile" },
        { coords = { 1942, 4580, 0 }, kind = "tile" },
        { coords = { 1942, 4579, 0 }, kind = "tile" },
      },
      text = "Go-through the large stone door on the west wall.",
      trackerValue = 35,
    },
    {
      id = "s10940",
      highlights = {
        { coords = { 1948, 4550, 0 }, kind = "tile" },
        { coords = { 1948, 4551, 0 }, kind = "tile" },
      },
      text = "Search the elf messenger.",
      trackerValue = 36,
    },
    { id = "s10941", text = "Read the report.", trackerValue = 37 },
    {
      id = "s10942",
      highlights = {
        { id = 23894, coords = { 2351, 3172, 0 }, kind = "npc", name = "Arianwyn" },
      },
      text = "Return to Arianwyn in Lletya and give him the report.",
      trackerValue = 38,
    },
    { id = "s10943", text = "Quest complete!", trackerValue = 39 },
  },
  spec = "1.0",
}
