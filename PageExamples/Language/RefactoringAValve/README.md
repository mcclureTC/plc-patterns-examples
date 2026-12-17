# RefactoringAValve

The code from the page [Refactoring: one valve, three kinds](https://mccluretc.github.io/GettingStarted/refactoring-a-valve/), as one PLC project.

A block does its job well. Then a slightly different version is needed, and then another. Most code goes one of two ways from there: the original block grows a flag for every variant until it does everything, or it gets copied, and each copy gets its own changes. This page follows one valve down both roads, and then refactors it, one safe step at a time, into code that takes the next variant without touching the ones that work.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `SolenoidValveNoSwitch`, `I_Valve`, `I_ValvePosition`, `OpenSwitchPosition`, `NoSwitchPosition`, `TwoSwitchPosition`, `SolenoidValve`, `MAIN`

**Shared:** `I_Clock`, `I_Cyclic`, `TaskClock`

**Support:** `GVL_Io`

## Libraries

`Tc3_Module`

## Notes

- Kept as text in `_OtherVersions`, because they use an earlier version of a block that the page later replaces: `Test_SwitchValveFaultsWithoutFeedback` (uses the earlier `SolenoidValve`), `Test_NoSwitchValveOpensAfterTravelTime` (uses the earlier `SolenoidValve`).
