# This Project is Under-Development by JosTheFarmer, ZoinkWiz, and Techpure.
## Goals of this project are to:
- Create a quest helper tool for the game for players that dynamically generates quest progress and objectives based on the player's actions and progress in the quest being able to track quest progress and objectives if the quest is not completed.

## TODO (From Jos)

**Engine**

- [ ] Implement substeps with requirements
- [ ] Increase amount of types of steps
- [ ] Review `Collector` as this has not been refactored yet
- [ ] Continous improvement on the quest spec
- [ ] Implement missing requirements (some are there but might not be fully functional - haven't tested yet)
- [x] Continue removing the `Class` function
- [ ] Implement more quests in the Class-based way to figure out what we still need
- [ ] Fix the bug that overlay stays after step is done

**Render**

- [ ] TBD

**UI**

- [x] General refactor to make it easier to work with
    - We can use `utils.CalcTextWidth`
    - Should quest list and quest overview screen be separated? 3 screens seems like a lot
- [x] Allow the 'meta section' to be collapsed
- [x] Allow clicking on prereq quests to go to them (done apart for the dragconfig bug)
- [ ] Limit quest length in header or scale to fit
- [ ] Write sprites in rewards (e.g. XP)
- [ ] Improve performance of Overview UI (perhaps tracking IDs and only updating when necessary)
- [ ] Scroll upon step completion
- [ ] (Re-)implement resizing or reuse the old one on the new UI
