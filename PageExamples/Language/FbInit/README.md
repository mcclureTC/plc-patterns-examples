# FbInit

The code from the page [FB_init in detail](https://mccluretc.github.io/GettingStarted/fb-init/), as one PLC project.

How FB_init works in IEC 61131-3 Structured Text: its parameters, when it runs, passing dependencies and I/O, how it behaves with inheritance, online changes, and the pitfalls.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `ST_ValveParameters`, `DeviceBase`, `Valve`

## Libraries

`Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `ActuatorBase`, `DrainValve`, `SingleSolenoidCylinder`.
