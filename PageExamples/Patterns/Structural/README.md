# Structural

The code from these pages, as one PLC project:

- **[Adapter](https://mccluretc.github.io/DesignPatterns/patterns/adapter/)**: Wrap a device or library that doesn't fit your interface in a small function block that does, so the rest of the program speaks one language and only the wrapper speaks the vendor's.
- **[Bridge](https://mccluretc.github.io/DesignPatterns/patterns/bridge/)**: Split a block that varies in two directions into two families, and join them with one small interface. Each family then grows on its own: a new device doesn't need a new signal source, and a new signal source doesn't need a new device.
- **[Decorator](https://mccluretc.github.io/DesignPatterns/patterns/decorator/)**: Add behavior to a device by wrapping it in a block that implements the same interface. Each wrapper adds one thing, wrappers stack, and the code that uses the device can't tell how many there are.
- **[Composite](https://mccluretc.github.io/DesignPatterns/patterns/composite/)**: Treat a group of blocks the same way as a single block. The group implements the same interface as its members, and answers by asking them, so a group can hold devices, other groups, or both.
- **[Proxy](https://mccluretc.github.io/DesignPatterns/patterns/proxy/)**: Put a block with the same interface in front of a device, and let it decide whether, when, or to which device each call goes. The caller can't tell it isn't talking to the device itself.
- **[Facade](https://mccluretc.github.io/DesignPatterns/patterns/facade/)**: Put one simple interface in front of a group of blocks that are usually used together. Callers get the common cases in one place; the blocks behind it stay unchanged and can still be used directly.
- **[Flyweight](https://mccluretc.github.io/DesignPatterns/patterns/flyweight/)**: Share the parts many objects have in common, instead of storing a copy in each one.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- A folder per page holds the objects that page lists.
- `Shared` holds objects a page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**Adapter:** `I_SpeedDrive`, `FeedPumpControl`, `Cia402DriveAdapter`, `FB_VDrvSpeed`, `LegacyDriveAdapter`, `AdapterMain`, `Cia402DriveAdapterTest`

**Bridge:** `I_AnalogInput`, `I_PressureSensor`, `TankLevelSensor`, `LinePressureSensor`, `AnalogInputChannel`, `IoLinkAnalogInput`, `BridgeMain`, `TankLevelSensorScalesItsSignalTest`

**Decorator:** `I_LevelSensor`, `FilteredLevel`, `DropoutHold`, `DecoratorMain`, `OffsetLevel`, `DropoutHoldRidesThroughShortDropoutsTest`, `FilteredLevelSeedsAfterDropoutTest`

**Composite:** `I_Diagnosable`, `I_Resettable`, `EquipmentGroup`, `CompositeMain`, `I_Cyclic`, `ModuleGroup`, `MAIN`, `DeviceStub`, `GroupRollsUpAndResetsDownTest`

**Proxy:** `I_FillValve`, `E_CommandSource`, `I_CommandAuthority`, `ModeAuthority`, `GuardedValve`, `ProxyMain`, `AuthorityStub`, `GuardedValveRefusesOpenButNeverCloseTest`

**Facade:** `I_SlaveHealth`, `I_SlaveConfiguration`, `EtherCatSlaveHealth`, `E_SlaveCondition`, `I_SlaveStatus`, `SlaveStatus`, `FacadeMain`, `I_PositioningAxis`, `SlaveHealthStub`, `SlaveStatusReportsTheCauseTest`

**Flyweight:** `ST_ValveModel`, `GVL_Models`

**Shared:** `I_Runnable`, `I_SpeedControlled`, `ST_VDrvIo`, `TestBase`, `FillSequence`, `SimulatedAnalogInput`, `I_Clock`, `FieldbusLevelSensor`, `SolenoidValve`, `TaskClock`, `FakeClock`, `SimulatedLevelSensor`, `Gripper`, `SingleSolenoidCylinder`, `ManualValvePanel`, `FakeValve`, `CoeVerification`, `EcCoeSdoAccess`, `ConfigurationSpy`, `DiagnosableStub`, `E_FillStep`, `ActuatorBase`, `E_ActuatorTarget`, `E_OperationState`, `I_SdoAccess`, `ST_CoeParameter`, `I_Actuator`

**Support:** `GVL_Devices`, `GVL_Coe`, `GVL_Hmi`, `ST_IoPressureSensor`, `ST_IoSlave14`, `GVL_Io`, `GVL_Process`, `GVL_Site`

## Libraries

`Tc2_EtherCAT`, `Tc2_Standard`, `Tc2_System`, `Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `PressureFromIoLink`, `PressureFromTerminal`, `TankLevelFromIoLink`, `TankLevelFromTerminal`, `TankLevelSimulated`.
