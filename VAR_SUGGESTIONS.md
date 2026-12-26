# Suggestions
This file contains suggestions to enhance the QH, usually due to missing (client-available) Vars used in quests. 

When certain vars are absent, we have to resort to more instable ways of checking current state, such as reading the chat (but not everyone has the chat visible).

## List

| Quest name | Section | Notes |
| --- | --- | --- |
| Ernest the chicken| Putting poisoned fish food in the fountain | There's no var that shows the person did this. The only sign is a chat message (that according to my research also didn't trigger the API ChatMessage event) |
| Mournings End Part 2 | Death Altar Task List only reveals 21 of 50 items needed to the client | Would be nice if we could get all 50 so they can be tracked |
| One Piercing Note | Investigating the death of Anna only reveals chat messages | If a player logs out and back in we cannot tell where they been. |
| Once Upon a Time in Gielinor | Fix Memories | See if there are server side vars that can be exposed for easier access to reset states for memories we only get chat cues from closure |
| Shilo Village | Talking/Using Items with Trufitus | During the quest, there are several items you need to use on Trufitus and exhaust multiple dialog options. There are currently no vars associated with using these items on him or going through some dialog options.
| Recipe for Disaster: Freeing King Awowogei | Getting the ninja, gorilla and zombie greegrees | MM_GREEGREES doesn't seem to reach the client. I can get it and set it, but can't access it from code, so I have to do a silly workaround to detect which greegrees the player has. |
| Eye of Het I | Stabilise the rifts | There is no var to properly indicate that the 'stablise the rifts' minigame is currently running, so the recovery step is a bit awkward |
| Legends' Quest | Kharazi Jungle Mapping | There are no vars that track that the player mapped each area of the jungle (west, middle, east). If a player logs out and back in, we cannot tell if they have mapped a specific area. |
| Legends' Quest | Viyeldi Caves - Investigating the Firewall | There is no var that indicates that the player has investigate the firewall and completed the dialog with Ungadulu. Same as above, we have to rely on chat messages and saving state, where if a player logs out and back in we cannot tell if they've done this step to completion. |
| Legends' Quest | Viyeldi Caves - Rune Puzzle | There are no vars that track the progress of the rune wall puzzle, nor indicating that it is completed. We have to track based dialog, similar to Jungle Mapping. Same issues with the player logging out and back in. It would be nice to have a var that increments as the player progresses e.g. 1 -> 5, where 5 would indicate both the 5th rune added and that the puzzle is completed. |
| Legends' Quest | Viyeldi Caves - Gem Puzzle | There are no vars that track the progress of the gem rock puzzle, whether a gem is placed, distinction between any of the rocks themselves, nor indicating that it is completed. Same issues with the player logging out and back in. It would be nice to have vars that indicate if the gem is placed so the helper can progress without needing to read object locations on ground. |
| Legends' Quest | Challenge Caves - Heart Fragments | There is no var that tracks the progress of how many heart fragments have been placed in the furnace. Same issues with the player logging out and back in. |
| Legends' Quest | Challenge Caves - Spring Water Under Boulder | There is no var that tracks the progress of a player having already saved the source. Not really an issue in the main game, but prevents dev world resets without resetting your entire character. || Desperate Measures | Dinosaur invasion | There's no good way to tell what the allies targeting settings are besides scanning the screen for sprites, which is not very efficient. I'm assuming there are server-side vars for this. || Desperate Measures | Dinosaur invasion | There's no good way to tell what the allies targeting settings are besides scanning the screen for sprites, which is not very efficient. I'm assuming there are server-side vars for this. |