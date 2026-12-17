# Strategy

The code from the page [Strategy](https://mccluretc.github.io/DesignPatterns/patterns/strategy/), as one PLC project.

Put each way of doing a job in its own function block behind one interface, so the caller can choose which one to use, batch by batch, without the code that uses it changing.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `I_FillStrategy`, `I_WeightSensor`, `I_FlowMeter`, `FillByLevel`, `FillByWeight`, `FillByVolume`, `FillSequence`, `E_FillMethod`, `ST_FillRecipe`, `StrategyMain`, `FakeFillStrategy`, `FillSequenceStrategyTest`, `FillByWeightTest`

**Shared:** `I_LevelSensor`, `E_FillStep`, `I_FillValve`, `FieldbusLevelSensor`, `LoadCellScale`, `PulseFlowMeter`, `SolenoidValve`, `FakeValve`, `TestBase`, `SimulatedScale`, `I_Diagnosable`, `I_Cyclic`, `I_Resettable`

**Support:** `GVL_Io`

## Libraries

`Tc2_Standard`, `Tc3_Module`

## Notes

- This page has its own project because its listing differs from the version the other pages in its group use: `FillSequence` (used differently on ChainOfResponsibility).
