# Contributing

Thanks for trying to help improve the Quest Helper. Below you can find guidance on how to start your QH development journey, as well as some rules contributions must adhere to.

## Requirements

- [stylua](https://github.com/JohnnyMorganz/StyLua): run this tool before making a PR to ensure our code is formatted properly.
- [lua-language-server](https://luals.github.io/): enhances your IDE by showing warnings, errors and more. Can be used with any IDE supporting LSP, and is available as a VS Code addon
- [lua5.4](https://www.lua.org/download.html): to run the tests
- A Codeberg account to Fork and PR into QuestHelper
- (Optional) [go](https://go.dev/dl): to bootstrap a new quest


## Guidelines
The following elements are checked by the CI and your PR will be ignored until all checks pass.

- Run: `stylua .` 
- All tests pass: `lua tests/run.lua`
- No new warnings or errors are introduced in your changes (based on `lua-language-server` results)
  - You can check all warnings/errors using `lua-language-server . --check . --checklevel=Error --configpath=.luarc.json`. However, this will include existing ones. It might be easier to use your IDE and open the files which you changed to ensure no warnings/errors are present.
- AI is allowed to be used, but all code **must** be understood and manually tested by you. Reviewing PRs takes a lot of time: the code must be reviewed, and the quests must be ran through (multiple) times by our contributors. Please ensure you are confident of your changes before publishing a PR (not applicable to a PR marked as `WIP`).

## Quickstart

1. [Fork](https://codeberg.org/QuestHelper/QuestHelper/fork) the repository
2. Make your changes
    - In case you're implementing a new quest which doesn't have a file yet, run (go required):
    ```sh
    cd scripts && go run . -name "My Quest Name" -wiki
    ```
    This will make the directory and file in `quests/`. Then add it in [questroster.lua](./src/data/questroster.lua)
    - Ensure all tests pass:
        - If you made a quest change, run `lua tests/quests.lua`
        - If you made an engine change, run `lua tests/engine.lua`
3. Commit your changes. Prefer to use [conventional commits](https://www.conventionalcommits.org/en/v1.0.0/); you can refer to the previous commit messages to see hot it's used. If your PR has many commits or they don't follow conventional commits, we will squash merge with a message to our chosing.
4. Push your changes to your forked repository
5. The next steps cover opening a PR. Do this when:
    - You think your changes are ready to be reviewed and implemented, or
    - You want to show your work in progress and/or get feedback
6. Go to the [main repository](https://codeberg.org/QuestHelper/QuestHelper) and click the 'New Pull Request' button
7. In case the code is not ready yet, prefix the PR title with `WIP:`
8. Fill in the PR template
9. Create PR. One of the contributors will review it when they find the time, no need to ping anyone.
10. If no changes are required, the PR will be merged. If changes are required, perform the changes on your machine, make a new commit and push it to your (forked) repository. The PR will auto-update.

## Keeping it fast
The steps and requirements in `src/` are made to be cheap, so using them is enough. `lua tests/run.lua` runs every step and fails one that is too slow, with the line to look at. If you write your own:

- To find what is around the player, use [Nearby](./src/game/nearby.lua) instead of `LocList`, `NPCList` or `ObjStackList`. It shares one search between everyone who asks.
- Answer a requirement in `_check`, not `check`. The engine then asks once a frame.

## Detailed information
This section covers explanation of the most common steps and requirements in order to improve your quest implmenetations.

TBC...
