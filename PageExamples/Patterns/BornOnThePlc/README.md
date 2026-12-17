# BornOnThePlc

The code from these pages, as one PLC project:

- **[Execute / Busy / Done / Error](https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/)**: An operation that takes many scans needs a contract: how it starts, how callers know it's still running, and how it ends. Exactly one way to start, one state while running, and exactly one of two endings, held until the next start.
- **[Composition root](https://mccluretc.github.io/DesignPatterns/patterns/composition-root/)**: Declare every instance in one place, at the top of the program, and hand each block what it needs from there. Everything below that place knows only interfaces. Only the root knows which concrete blocks, and which I/O, the machine really has.
- **[Simulation by interface swap](https://mccluretc.github.io/DesignPatterns/patterns/simulation-by-interface-swap/)**: Run the real machine program with some or all of its devices replaced: by a simulation on a desk, by a similar device on a bench, or by a scripted double in a test. Every device sits behind an interface, and a per-device site setting decides which implementation answers.
- **[Command / status handshake](https://mccluretc.github.io/DesignPatterns/patterns/command-status-handshake/)**: Let another system ask the PLC to do something, and know for certain that the request was seen, accepted or refused, and how it ended. The requester numbers each request; the PLC answers with the number it's answering, and a state.
- **[Equipment modules](https://mccluretc.github.io/DesignPatterns/patterns/equipment-modules/)**: Give each station a block that runs its own sequence and then its devices, and put one machine module above the stations that decides which of them works now. The machine module only ever asks a station to do one cycle, and whether that cycle is done.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- A folder per page holds the objects that page lists.
- `Shared` holds objects a page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**ExecuteBusyDoneError:** `I_SlaveConfiguration`, `E_OperationState`, `I_SdoAccess`, `EcCoeSdoAccess`, `ST_CoeParameter`, `CoeVerification`, `GVL_Coe`, `TerminalReadMain`, `AxisMove`, `SdoAccessFake`, `CoeVerificationReportsMismatchTest`

**CompositionRoot:** `CompositionRootMain`

**SimulationByInterfaceSwap:** `E_DeviceSource`, `GVL_Site`, `SimulatedValve`, `TankModel`, `FillValveRouter`, `SimulationMain`, `SimulationCheck`, `SimulatedValveTakesItsTravelTimeTest`, `SimulationCheckTest`

**CommandStatusHandshake:** `E_ServiceRequest`, `E_RequestState`, `ST_Request`, `ST_Response`, `RequestPort`, `HandshakeMain`, `RequestPortAnswersEachRequestOnceTest`

**EquipmentModules:** `I_EquipmentModule`, `FillingModule`, `PickAndPlaceModule`, `E_LineState`, `LineModule`, `LineMain`, `LineRunsStopsAndFaultsTest`

**Shared:** `I_Diagnosable`, `TestBase`, `AlarmHistory`, `AlarmWatcher`, `DropoutHold`, `E_Severity`, `FieldbusLevelSensor`, `FillSequence`, `FilteredLevel`, `LevelBelowPermissive`, `NoFaultPermissive`, `ST_Permission`, `SignalPermissive`, `SolenoidValve`, `StackLight`, `TaskClock`, `ValveClosedPermissive`, `I_Clock`, `I_Cyclic`, `I_FillValve`, `I_LevelSensor`, `LevelSensorRouter`, `FakeClock`, `I_Command`, `CommandRunner`, `DrainTankCommand`, `FlushLineCommand`, `CommandSpy`, `E_FillStep`, `ModuleGroup`, `E_PickStep`, `PickAndPlaceSequence`, `FakeEquipmentModule`, `I_AlarmListener`, `ST_AlarmEvent`, `E_AlarmChange`, `I_Permissive`, `PermissiveLink`, `I_Resettable`, `EquipmentGroup`, `I_Actuator`, `AnalogInputChannel`, `DoubleSolenoidCylinder`, `EtherCatSlaveHealth`, `Gripper`, `SingleSolenoidCylinder`, `SlaveStatus`, `I_AnalogInput`, `I_SlaveHealth`, `ActuatorBase`, `E_ActuatorTarget`, `E_SlaveCondition`, `I_SlaveStatus`

**Support:** `GVL_Devices`, `GVL_Hmi`, `ST_IoSlave14`, `GVL_Io`

## Libraries

`Tc2_EtherCAT`, `Tc2_MC2`, `Tc2_Standard`, `Tc2_System`, `Tc3_Module`

## Notes

- `GVL_Site`: 1 variables added to the page's list, marked in the file.
