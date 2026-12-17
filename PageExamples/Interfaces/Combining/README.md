# Combining

The code from the page [Combining interfaces](https://mccluretc.github.io/Interfaces/combining/), as one PLC project.

A block that can do several things can say so in two ways: implement several small interfaces, or implement one interface that extends them all. The block's code is the same either way. What changes is what callers can ask for, what every future implementation must provide, and which blocks qualify.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `I_StationDevice`, `I_ResetA`, `I_ResetC`, `I_Clash`, `I_FillValve`

**Shared:** `I_Cyclic`, `I_Diagnosable`, `I_Resettable`

## Libraries

`Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `ProximitySensor`, `SolenoidValve`.
