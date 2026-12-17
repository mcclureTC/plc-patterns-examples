# Testing

The code from these pages, as one PLC project:

- **[Testing PLC code](https://mccluretc.github.io/Testing/index/)**: Unit testing IEC 61131-3 Structured Text: why PLC code is worth testing, what a unit is, and how the structure used on this site makes function blocks testable without hardware.
- **[Anatomy of a test](https://mccluretc.github.io/Testing/anatomy/)**: A test sets up a situation, runs the block through it, and checks what came out. On a PLC, "runs it" means calling CyclicLogic() once for every scan you want to simulate.
- **[Test doubles](https://mccluretc.github.io/Testing/test-doubles/)**: A test double stands in for something the block under test depends on. It implements the same interface as the real thing, and the test decides how it behaves.
- **[Testing time](https://mccluretc.github.io/Testing/testing-time/)**: A TON measures real time, so a test of a five-second timeout takes five seconds, or never fires at all. Make time something the test controls.
- **[Contract tests](https://mccluretc.github.io/Testing/contract-tests/)**: Write the tests once, against the interface, and run them against every function block that implements it. A block that fails them breaks code that relies on the interface, however well it works on its own.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- A folder per page holds the objects that page lists.
- `Shared` holds objects a page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**Anatomy:** `FillStopsAtTargetTest`, `TestBase`, `UnitTests`, `FillCompletedPulsesOnceTest`

**TestDoubles:** `ConveyorStub`, `ConveyorSpy`, `ConveyorDouble`, `SimulatedConveyor`, `BeltConveyorStartTest`

**TestingTime:** `I_Clock`, `Deadline`, `TaskClock`, `FakeClock`, `DeadlineExpiresOnTimeTest`

**ContractTests:** `I_ValveRig`, `SolenoidValveRig`, `NoFeedbackValveRig`, `ValveDoesNotClaimOpenEarlyTest`, `ValveCloseIsHonoredTest`, `ValveContractTests`

**Shared:** `E_FillStep`, `FillSequence`, `I_Conveyor`, `BeltConveyor`, `I_FillValve`, `SolenoidValve`, `Valve`, `NoFeedbackValve`, `I_Diagnosable`, `I_Cyclic`, `I_Resettable`, `DeviceBase`

## Libraries

`Tc2_Standard`, `Tc3_Module`
