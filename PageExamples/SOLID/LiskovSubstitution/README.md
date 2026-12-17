# LiskovSubstitution

The code from the page [L: Liskov Substitution](https://mccluretc.github.io/SOLID/liskov-substitution/), as one PLC project.

The Liskov Substitution Principle for IEC 61131-3: interface contracts, timing and safe substitution of valves and devices.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `I_FillValve`, `NoFeedbackValve`

## Libraries

`Tc2_Standard`, `Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `FastValve`, `SolenoidValveWithManual`.
