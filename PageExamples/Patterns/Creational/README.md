# Creational

The code from these pages, as one PLC project:

- **[Singleton](https://mccluretc.github.io/DesignPatterns/patterns/singleton/)**: Some things exist exactly once on a machine: the MES connection, the active recipe. On a PLC, having only one is easy. The design question is how the rest of the program reaches it.
- **[Prototype](https://mccluretc.github.io/DesignPatterns/patterns/prototype/)**: Make new objects by copying an existing one, instead of building each from scratch.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- A folder per page holds the objects that page lists.
- `Shared` holds objects a page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**Singleton:** `GVL_Mes`, `GVL_Recipe`, `ST_FillRecipe`, `ST_FillResult`, `I_ProductionReporter`, `I_RecipeSource`, `I_RecipeControl`, `MesReporter`, `RecipeManager`, `FillStation`, `SingletonMain`, `FakeReporter`, `FillStationTest`

**Shared:** `E_FillMethod`, `RecipeScreen`, `TestBase`

**Support:** `GVL_Hmi`

## Libraries

`Tc2_Standard`, `Tc3_Module`
