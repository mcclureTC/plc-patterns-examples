# BestPractices

The code from the page [Best practices](https://mccluretc.github.io/GettingStarted/best-practices/), as one PLC project.

Structural guidelines for object-oriented IEC 61131-3 Structured Text: function block bodies, inputs and outputs, FB_init, interfaces, enums and more.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `ST_ParsedLevel`, `ParseLevel`, `I_FillValve`, `E_FillStep`

## Libraries

`Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `SolenoidValve`.
