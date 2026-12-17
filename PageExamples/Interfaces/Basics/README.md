# Basics

The code from the page [Interfaces on a PLC](https://mccluretc.github.io/Interfaces/basics/), as one PLC project.

An interface is a promise without a body: a list of methods and properties that a function block agrees to provide. Code written against the interface works with every block that keeps the promise, including blocks that don't exist yet.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `I_PumpDrive`, `I_Diagnosable`, `I_FillValve`, `I_Resettable`

## Libraries

`Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `SolenoidValve`, `ValveWithPump`.
