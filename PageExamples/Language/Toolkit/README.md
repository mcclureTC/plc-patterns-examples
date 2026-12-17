# Toolkit

The code from the page [OOP vocabulary](https://mccluretc.github.io/GettingStarted/toolkit/), as one PLC project.

The object-oriented vocabulary of IEC 61131-3 Structured Text: function blocks as classes, methods, properties, access specifiers, inheritance, ABSTRACT and FINAL, interfaces, references and pointers, with C# equivalents.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `I_Valve`, `MachineMain`

**Shared:** `BeltConveyor`, `FakeConveyor`, `I_Conveyor`

**Support:** `GVL_Io`

## Libraries

`Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `ActuatorBase`, `DoubleSolenoidCylinder`, `MotorizedValve`.
- Left out, because the listing doesn't have every member its interface declares: `SolenoidValve` (missing `Close`, `HasFault`, `IsOpen`, `Open`).
