# CyclicLogic

The code from the page [CyclicLogic](https://mccluretc.github.io/GettingStarted/cyclic-logic/), as one PLC project.

Almost every function block on this site has a method called CyclicLogic, and almost every program calls it. It's the block's work for one scan: checking feedback, running timers, stepping a sequence, driving outputs. This page explains the convention itself: why it's a method, who calls it, in what order, and what does and doesn't belong in it.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `I_Cyclic`

## Libraries

`Tc3_Module`
