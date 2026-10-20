<!--
Thanks for contributing! Please fill this out fully.
PRs with an unfilled or mostly-unchecked template may be closed without review.
Delete any section that doesn't apply (e.g. "New quest" for a bug fix).
-->

## Summary

<!-- What does this PR do and why? Write this yourself, in your own words. 2-5 sentences is fine. -->

## Type of change

- [ ] New quest
- [ ] Fix to an existing quest
- [ ] Feature / core change
- [ ] Docs / chore / other

Related issue(s): <!-- e.g. Closes #123, or "none" -->

## Disclosure

<!-- In order to save the reviewers from reviewing PRs that are not in a proper state yet, please complete the following-->

By submitting, I confirm that:

- [ ] I have read every line of this diff and can explain what each part does
- [ ] Any AI-generated code was reviewed, tested in-game, and corrected by me
- [ ] This PR description was written by me and is accurate (not generated filler)

## General checklist (all PRs)

- [ ] `stylua` has been run on all changed files
- [ ] `lua-lsp` shows **no new** warnings or errors compared to the base branch

## New quest checklist

*Only for PRs that add a new quest. Every box must be checked.*

- [ ] **Fresh-state reset:** I reset **all** related variables (if applicable), not just the master quest var. This ensures you tested just as a fresh account would.
- [ ] **Full run-through:** I ran the **entire** quest from start to finish to ensure no obvious issues are present.
- [ ] Quest requirements / prerequisites are correct and verified

**Vars I used to reset state:**

<!-- e.g. which saved variables / config entries / flags you wiped -->

## Other

<!-- Fill in any other info you would like to share -->
