# Designing

The code from the page [Designing and evolving interfaces](https://mccluretc.github.io/Interfaces/designing/), as one PLC project.

An interface is the hardest code in a project to change, because every block that implements it and every caller that uses it depends on it. So it's worth designing from the side that matters, the caller, and worth knowing how to change one in small steps that never leave the project broken.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `I_FillStrategy`, `I_OperationCounter`, `I_Pump`

**Shared:** `I_Diagnosable`, `I_Resettable`, `I_RunHoursCounter`, `I_Runnable`, `I_SpeedControlled`

## Libraries

`Tc3_Module`
