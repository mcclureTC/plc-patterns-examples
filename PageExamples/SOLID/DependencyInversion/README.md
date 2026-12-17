# DependencyInversion

The code from the page [D: Dependency Inversion](https://mccluretc.github.io/SOLID/dependency-inversion/), as one PLC project.

The Dependency Inversion Principle for IEC 61131-3: sequences that depend on interfaces, injection with FB_init, and a composition root.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `E_FillStep`, `FillSequence`, `FillStationMain`, `FakeValve`, `FillSequenceTest`

**Shared:** `I_FillValve`, `I_LevelSensor`, `FieldbusLevelSensor`, `SolenoidValve`, `SimulatedLevelSensor`, `TestBase`, `I_Diagnosable`, `I_Cyclic`, `I_Resettable`

**Support:** `GVL_Io`

## Libraries

`Tc2_Standard`, `Tc3_Module`
