return {
  id = "thelosttoysminiquest",
  title = "The Lost Toys (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "The Branches of Darkmeyer" },
      { title = "Legacy of Seergaze" },
      { title = "The Darkness of Hallowvale" },
      { title = "In Aid of the Myreque" },
      { title = "Legends' Quest" },
      { title = "Heroes' Quest" },
      { title = "Shield of Arrav" },
      { title = "Dragon Slayer" },
      { title = "Druidic Ritual" },
      { title = "Lost City" },
      { title = "Merlin's Crystal" },
      { title = "Family Crest" },
      { title = "Underground Pass" },
      { title = "Biohazard" },
      { title = "Waterfall Quest" },
      { title = "Shilo Village" },
      { title = "Jungle Potion" }
    },
    other = {
      { text = "56 quest points" },
      { text = "107 quest points" }
    }
  },
  recommended = {
    items = {
      { oneOf = { { id = 41076, name = "Portable fairy ring" }, { id = 44548, name = "grace of the elves" } }, name = "Portable fairy ring or grace of the elves" },
      { name = "Ring of slaying" },
      { id = 3867, name = "Games necklace" },
      { id = 4251, name = "Ectophial" },
      { id = 21576, name = "Drakan's medallion" },
      "masterArchaeologyOutfit",
      { name = "Boss portal set to Araxxi/Araxxor" },
      { oneOf = { { id = 22332, name = "Wicked hood" }, { id = 13610, name = "blood altar teleport" } }, name = "Wicked hood or blood altar teleport" },
      { id = 29742, name = "Invitation box" },
      { name = "Tokkul-Zo" },
      { name = "Dual wielded melee weapons with the Bladed Dive ability" },
      { name = "A piece of augmented armour with the Mobile perk" },
      { name = "Unlocking the ability to surge twice by reading a Double Surge codex" }
    }
  },
  rewards = { other = { "13x Shiny columbarium key", "Draccles plushie and override." } },
  steps = {
    {
      id = "s11189",
      text = "Talk to Lex on the west side of the Hair of the Dog tavern, south of the Canifis lodestone. (Chat OK)",
      trackerValue = 0
    },
    {
      id = "s11190",
      text = "PLUSHIE: Vlad the Embracer HINT: Umm, there was a carpeted cave I remember - I might have lost one there.",
      trackerValue = 1
    },
    {
      id = "s11191",
      text = "LOCATION: Sitting on the edge of the blood pool in Drakan's tomb under Burgh de Rott. Partial completion of The Branches of Darkmeyer required. Teleport to Burgh de Rott using Drakan's medallion.",
      trackerValue = 2
    },
    {
      id = "s11192",
      text = "PLUSHIE:Booboo HINT: Umm, I lost one in a graveyard, I think.",
      trackerValue = 3
    },
    {
      id = "s11193",
      text = "LOCATION: In a swamp tree just west of the mausoleum in the Icyene graveyard. The Lord of Vampyrium quest must only be started to get to the graveyard. Teleport to Burgh de Rott using Drakan's medallion and board the boat on the south shore.",
      trackerValue = 4
    },
    {
      id = "s11194",
      text = "PLUSHIE: Scare Bear HINT: Umm, I lost one in a graveyard, I think.",
      trackerValue = 5
    },
    {
      id = "s11195",
      text = "LOCATION: In a swamp tree just west of the mausoleum in the Icyene graveyard. The Lord of Vampyrium quest must only be started to get to the graveyard. Teleport to Burgh de Rott using Drakan's medallion and board the boat on the south shore.",
      trackerValue = 6
    },
    {
      id = "s11196",
      text = "PLUSHIE: Mr Bitey HINT: Ummm, I think I might have lost a plushie in a prison cell.",
      trackerValue = 7
    },
    {
      id = "s11197",
      text = "LOCATION: On the 3rd floor^([US]) of Paterdomus, in a bed behind the bars.",
      trackerValue = 8
    },
    {
      id = "s11198",
      text = "PLUSHIE: Count Snugula HINT: Umm, I might have dropped one in a hidden library somewhere.",
      trackerValue = 9
    },
    {
      id = "s11199",
      text = "LOCATION: Under the Paterdomus, climb down the trapdoor near Drezel or Ivan Strom. The plushie is on the top shelf of a book shelf.",
      trackerValue = 10
    },
    {
      id = "s11200",
      text = "PLUSHIE: Fangs HINT: Umm, I'm sure I lost one deep in the Haunted Woods.",
      trackerValue = 11
    },
    {
      id = "s11201",
      text = "LOCATION: South-west of the fairy ring (code ALQ) in the Haunted Woods, being held by a skeleton.",
      trackerValue = 12
    },
    {
      id = "s11202",
      text = "PLUSHIE: Draccles HINT: Umm, there was a tomb nearby when I lost the next one.",
      trackerValue = 13
    },
    {
      id = "s11203",
      text = "LOCATION: On a rock near Ivandis Seergaze's tomb in the Meiyerditch Laboratories. Fairy ring (code DLS), then through three cave entrances: south, north, then north-east. Furthest cave entrance north, just south of searchable wall.",
      trackerValue = 14
    },
    {
      id = "s11204",
      text = "PLUSHIE: Mr Puddles HINT: Ooh yuck - that place with the spiders. I ran away fast!",
      trackerValue = 15
    },
    {
      id = "s11205",
      text = "LOCATION: Inside the Araxyte Hive, near the entrance to the fight with Araxxor.",
      trackerValue = 16
    },
    {
      id = "s11206",
      text = "PLUSHIE: Drakemon HINT: Umm, the next one I lost was near a tree with a big hole in it.",
      trackerValue = 17
    },
    {
      id = "s11207",
      text = "LOCATION: In The Hollows, in a group of mushrooms just south of the entrance to the caves, east of the large tree near Curpile Fyod. Nearest teleport is Canifis lodestone.",
      trackerValue = 18
    },
    {
      id = "s11208",
      text = "PLUSHIE: Blushie HINT: Umm, I think I lost one in a secret hideout.",
      trackerValue = 19
    },
    {
      id = "s11209",
      text = "LOCATION: On a chair in the Myreque Hideout in Burgh de Rott. Climb down the trapdoor at the The Dilapidated pub. Teleport to Burgh de Rott using Drakan's medallion.",
      trackerValue = 20
    },
    {
      id = "s11210",
      text = "PLUSHIE: Vamplushie HINT: Umm, I remember being in a mine one time.",
      trackerValue = 21
    },
    {
      id = "s11211",
      text = "LOCATION: In a broken minecart in the south-west corner of the Meiyerditch mine. Teleport to Darkmeyer using Drakan's Medallion then enter Castle Drakan's basement and push the minecart to travel to the mine.",
      trackerValue = 22
    },
    {
      id = "s11212",
      text = "PLUSHIE: Heartless HINT: Umm, I lost one in an underground laboratory somewhere.",
      trackerValue = 23
    },
    {
      id = "s11213",
      text = "LOCATION: In a broken range in the normal bloodveld chamber in the Meiyerditch Laboratories. Teleport to Meiyerditch Laboratories using Drakan's Medallion or Wicked hood Blood Altar teleport.",
      trackerValue = 24
    },
    {
      id = "s11214",
      text = "PLUSHIE: My Little Vanstrom HINT: Umm, there was loads of blood near where I lost the last one!",
      trackerValue = 25
    },
    {
      id = "s11215",
      text = "LOCATION: In a coffin, just west of the Blood Altar. Nearest teleport is the Wicked hood Blood Altar teleport.",
      trackerValue = 26
    },
    { id = "s11216", text = "Squeeze all 13 plushies.", trackerValue = 27 },
    {
      id = "s11217",
      text = "Teleport back to Canifis and talk to Lex. (Chat 1)",
      trackerValue = 28
    },
    { id = "s11218", text = "Miniquest Complete!", trackerValue = 29 }
  },
  spec = "1.0"
}
