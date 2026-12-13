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
