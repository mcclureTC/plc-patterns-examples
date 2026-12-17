# OpenClosed

The code from the page [O: Open/Closed](https://mccluretc.github.io/SOLID/open-closed/), as one PLC project.

The Open/Closed Principle for IEC 61131-3 PLC code: adding new sensor types without editing released function blocks.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `E_LevelSensorType`, `LevelSensor`, `I_LevelSensor`, `AnalogLevelSensor`, `FieldbusLevelSensor`, `SimulatedLevelSensor`

## Libraries

`Tc3_Module`
