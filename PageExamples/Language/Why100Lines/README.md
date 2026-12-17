# Why100Lines

The code from the page [Why 100 lines to turn on a light?](https://mccluretc.github.io/GettingStarted/why-100-lines/), as one PLC project.

It's the first objection to object-oriented PLC code, and it's a fair one: a light needs one line. The object version isn't 100 lines for turning on a light. It's the price of everything that happens to that light over the life of a machine, paid once, instead of on every machine.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `E_LampPattern`, `I_Lamp`, `DigitalLamp`, `NoLamp`, `Test_LampBlinks`, `MAIN`

**Shared:** `I_Cyclic`, `I_Clock`, `FakeClock`, `TaskClock`

**Support:** `Machine`, `GVL_Hmi`, `GVL_Io`

## Libraries

`Tc3_Module`, `Tc3_PlcTestFramework`
