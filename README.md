# RS3 Quest Helper

[![status-badge](https://ci.codeberg.org/api/badges/18067/status.svg?events=release%2Ctag)](https://ci.codeberg.org/repos/18067)

This plugin is instended to assist in completing quests and more.

The plugin is still in active development by Zoinkwiz, Techpure and JosTheFarmer. Not all quests have been implemented yet; to see an overview of the quest implementation status, see [this project](https://codeberg.org/QuestHelper/QuestHelper/projects/63380).

## Help and Discussion
If you've experienced an issue with the Quest Helper, or you have a recommendation how to improve it:
1. Check if the issue is already reported. If it is already known, please add any information to that issue instead of creating a duplicate.
2. If not existent, [create an issue](https://codeberg.org/QuestHelper/QuestHelper/issues/new/choose).

For other discussions, we also have a [Discord server](https://discord.gg/ug9WUs45br).

## Common issues

- **Toggleable settings are not persisted:** fixed in the next version
- **Resizable windows:** this is already possible by grabbing the **edge** (not the corner). There is no visual feedback on your cursor yet that tells you you're currently 'grabbing' the edge.
    - See: https://github.com/PrettyRS/prettyui/issues/15
- **Minimap arrow is yellow:** see https://codeberg.org/QuestHelper/QuestHelper/issues/484
- **Scroll position is not remembered:** see https://codeberg.org/QuestHelper/QuestHelper/issues/445


## Using the Quest Helper

1. Install the Quest Helper (QH), it uses `prettyui` as a dependency
2. Enable the QH
3. On first use, choose Full, Medium or Minimum assistance (or keep your current settings). You can change this later under **Settings > Assistance level**, and fine-tune the individual options from there.
4. Go to your Quests tab, you'll find that the quests supported by the QH have an asterisk next to their name; you can also filter out any quest that are not yet implemented.
5. Right click on a quest and start the helper
6. By default, two extra windows are shown. You can customize their behaviour in the settings:
    1. The overview of all the steps, requirements, rewards and more
    2. Details for the current step
7. Steps should automatically advance whenever you complete a step.
8. Enjoy!
9. If anything is missing, has wrong guidance or doesn't work, it is likely a bug and we'd appreciate it if you report it here.
