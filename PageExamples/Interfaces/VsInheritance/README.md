# VsInheritance

The code from the page [Interfaces, inheritance and composition](https://mccluretc.github.io/Interfaces/vs-inheritance/), as one PLC project.

"Prefer composition over inheritance" is one of the most repeated pieces of design advice, and on a PLC it's usually right. But it isn't always, and the cases where inheritance is the better tool are worth knowing exactly. This page sets the three tools side by side: what each one gives a block, what each one costs, and when an interface can't do the job.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `FillSequence`, `I_Actuator`

**Shared:** `I_FillValve`, `I_Diagnosable`

## Libraries

`Tc2_Standard`, `Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `ActuatorBase`, `DoubleSolenoidCylinder`, `NullActuator`, `SingleSolenoidCylinder`.
