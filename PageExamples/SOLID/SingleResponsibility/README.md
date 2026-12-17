# SingleResponsibility

The code from the page [S: Single Responsibility](https://mccluretc.github.io/SOLID/single-responsibility/), as one PLC project.

The Single Responsibility Principle for IEC 61131-3 function blocks, with a filling-station example in Structured Text.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `FillStation`, `AnalogLevelSensor`, `SolenoidValve`, `E_FillStep`, `FillSequence`, `FillLogger`, `FillStationMain`

**Support:** `GVL_Io`

## Libraries

`Tc2_Standard`, `Tc3_Module`
