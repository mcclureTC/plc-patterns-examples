# NamingConventions

The code from the page [Naming conventions](https://mccluretc.github.io/GettingStarted/naming-conventions/), as one PLC project.

Traditional (Hungarian) and modern naming conventions for IEC 61131-3 Structured Text, and the convention used on this site.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `FB_FillSequence`, `FillSequence`

**Shared:** `E_FillStep`, `I_FillValve`, `I_Diagnosable`

## Libraries

`Tc2_Standard`, `Tc3_Module`
