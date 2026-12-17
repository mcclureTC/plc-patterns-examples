# Page examples: what is still open

Generated on 2026-12-16 from the site's pages: 27 projects, 577 objects, of which 25 were written for the projects and are in `Support` folders.

All 27 projects compile on TwinCAT 3.1 build 4026 with 0 errors and 0 warnings (`tools/build_page_examples.ps1`, 2026-12-16). Compiling covers what is in the projects. It does not cover the blocks listed below as left out, the text files in `_OtherVersions` folders, or whether the tests pass: no test has been run.

## Rules the generator follows

- A block the page shows as a first line only, or with a comment in place of code, is a sketch and is left out. If another page lists the whole block and something needs it, that copy is used.
- When a page adds members to a block listed elsewhere, the project holds the whole block with the additions.
- When a name has several versions, a borrowed copy is the one whose members match what the code calls.
- A program keeps its listing as the page shows it. Devices it uses without declaring are declared in `Support/GVL_Devices`, copied from the page that declares them.
- Global variables the code uses and no page lists are in `Support`, with types taken from the first build's messages or from how the variable is used. A type the generator could not work out is `BOOL`, with the comment `type assumed`.

## Left out as sketches or shortened listings

| Project | Objects |
|---|---|
| Toolkit | `ActuatorBase`, `DoubleSolenoidCylinder`, `MotorizedValve` |
| FbInit | `ActuatorBase`, `DrainValve`, `SingleSolenoidCylinder` |
| Basics | `SolenoidValve`, `ValveWithPump` |
| Combining | `ProximitySensor`, `SolenoidValve` |
| VsInheritance | `ActuatorBase`, `DoubleSolenoidCylinder`, `NullActuator`, `SingleSolenoidCylinder` |
| LiskovSubstitution | `FastValve`, `SolenoidValveWithManual` |
| InterfaceSegregation | `AnalogLevelSensor`, `FeedPump`, `SolenoidValve` |
| Behavioral | `I_ClassicVisitor` |
| Structural | `PressureFromIoLink`, `PressureFromTerminal`, `TankLevelFromIoLink`, `TankLevelFromTerminal`, `TankLevelSimulated` |
| ReuseWithoutGenerics | `PartQueue` |
| BestPractices | `SolenoidValve` |

Code that uses one of these will not compile until the page lists the block in full.

## Listings that don't implement their interface

| Project | Block | Missing |
|---|---|---|
| Toolkit | `SolenoidValve` | `Close`, `HasFault`, `IsOpen`, `Open` |

## Pages split out of their group

| Project | Block | Used differently on |
|---|---|---|
| Strategy | `FillSequence` | ChainOfResponsibility |

## Used by a program, declared nowhere

| Project | What |
|---|---|
| | none |

## Names with more than one version in a group

The project uses the longest; the other is in `_OtherVersions` as text.

| Project | Object | From page |
|---|---|---|
| TestingTf1140 | `MAIN` | FirstTests |

## Written for the projects

| Project | Devices in `GVL_Devices` | Variable lists (variables) |
|---|---|---|
| Why100Lines | 0 | `GVL_Hmi` (2), `GVL_Io` (2) |
| RefactoringAValve | 0 | `GVL_Io` (6) |
| Toolkit | 0 | `GVL_Io` (2) |
| SingleResponsibility | 0 | `GVL_Io` (4) |
| DependencyInversion | 0 | `GVL_Io` (6) |
| Behavioral | 4 | `GVL_Hmi` (16), `GVL_Io` (27), `GVL_Machine` (1), `GVL_Persistent` (1) |
| Strategy | 0 | `GVL_Io` (8) |
| Structural | 1 | `GVL_Coe` (1), `GVL_Hmi` (10), `GVL_Io` (18), `GVL_Process` (1), `GVL_Site` (1) |
| Creational | 0 | `GVL_Hmi` (2) |
| BornOnThePlc | 17 | `GVL_Hmi` (6), `GVL_Io` (20), `GVL_Site` (1) |

## Bottle filler

- `DrainTankCommand` and `SimulatedValve` have the parentheses around the time subtraction that the pages show. The bottle filler built without errors with them on 2026-12-16.
- `ActuatorBase` in the bottle filler implements `I_Cyclic` and has `CyclicLogic`; the Template Method page lists it without `I_Cyclic` in its first line.
