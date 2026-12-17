# TestingTf1140

The code from these pages, as one PLC project:

- **[Your first tests, part by part](https://mccluretc.github.io/Testing/first-tests/)**: Before the patterns and the larger examples, three small tests, with every part of them shown and explained: one for a function, one for a classic function block with inputs and outputs, and one for the same block written the way this site writes code.
- **[Intro to unit testing](https://mccluretc.github.io/Testing/intro-unit-testing/)**: A unit test is a small program that puts one function block into a situation you choose, and checks that it did what it should. This page covers the basics: the shape every test has, and the assertions that do the checking, each with an example.
- **[Running tests with TF1140](https://mccluretc.github.io/Testing/tf1140/)**: TF1140 is Beckhoff's test framework for TwinCAT 3. Test cases are function blocks in a PLC project; the TcTestClient runs them on a target and reports the results, on your desk or on a build server. This page covers setting up, running, and the features beyond a single test. Writing test cases, and the assertions, are on Intro to unit testing.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- A folder per page holds the objects that page lists.
- `Shared` holds objects a page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**FirstTests:** `ScaleToPercent`, `Test_ScaleHalfScale`, `ClassicPartCounter`, `Test_ClassicCounterCountsParts`, `PartCounter`, `Test_CounterCountsParts`

**Tf1140:** `MAIN`, `Test_ValveFaultsWithoutFeedback`, `GVL_FillFixture`, `Prep_FillInProgress`, `Test_FillStopsAfterPreparation`

**IntroUnitTesting:** `FieldbusLevelSensor`, `Test_LevelIsPercentOfTankHeight`, `Test_FillStopsAtTarget`

**Shared:** `I_LevelSensor`, `E_FillStep`, `FillSequence`, `SolenoidValve`, `I_Cyclic`, `I_FillValve`, `I_Resettable`, `I_Diagnosable`

## Libraries

`Tc2_Standard`, `Tc3_Module`, `Tc3_PlcTestFramework`

## Notes

- Another version of the same name is in `_OtherVersions`, as text: `MAIN` from FirstTests.
