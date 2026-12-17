# TestHarnessCore

The code from the page [TestHarnessCore, an add-on to TF1140](https://mccluretc.github.io/Testing/test-harness-core/), as one PLC project.

TF1140 runs the tests. TestHarnessCore is a small open-source library that adds what TF1140 leaves out: a comparison that says how two values differ, a wait counted in scans, and a way to say a test couldn't run.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `ST_ValveStatus`, `TEST_ValveOpensWithFeedback`, `TEST_ValveFaultsWithoutFeedback`, `MAIN`

**Shared:** `SolenoidValve`, `I_Cyclic`, `I_FillValve`, `I_Resettable`, `I_Diagnosable`

## Libraries

`Tc2_Standard`, `Tc2_System`, `Tc3_Module`, `Tc3_PlcTestFramework`, `TestHarnessCore`
