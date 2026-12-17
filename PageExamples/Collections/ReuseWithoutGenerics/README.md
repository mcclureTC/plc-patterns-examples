# ReuseWithoutGenerics

The code from the page [Reuse without generics](https://mccluretc.github.io/Collections/reuse-without-generics/), as one PLC project.

Writing a collection once for many uses in IEC 61131-3 Structured Text, without generics: one small typed block per use, VAR_GENERIC CONSTANT for the capacity, arrays of any length for algorithms, interfaces as the element type, and pointers with sizes. What each costs in type safety and effort.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `IndexOfDint`

## Libraries

`Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `PartQueue`.
