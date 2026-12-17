# Behavioral

The code from these pages, as one PLC project:

- **[State](https://mccluretc.github.io/DesignPatterns/patterns/state/)**: Give each machine state its own function block, so that what a state does and when it leaves are kept together in one place.
- **[Template Method](https://mccluretc.github.io/DesignPatterns/patterns/template-method/)**: Write the steps every variant shares once, in a base function block, and leave named gaps for the steps that differ. Each variant fills in the gaps; none of them can change the order.
- **[Null Object](https://mccluretc.github.io/DesignPatterns/patterns/null-object/)**: When a piece of equipment isn't fitted, give the code that uses it a stand-in that does nothing, safely, instead of asking "is it there?" everywhere it's used.
- **[Command](https://mccluretc.github.io/DesignPatterns/patterns/command/)**: Turn a request into an object. Once a request is an object, it can be queued, run later, refused, aborted, logged and tested, by code that doesn't know what the request does.
- **[Observer](https://mccluretc.github.io/DesignPatterns/patterns/observer/)**: Let one block announce that something happened, and let any number of other blocks react, without the announcer knowing who they are. Listeners subscribe; the subject tells every subscriber, the moment it happens.
- **[Chain of Responsibility](https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/)**: Pass a question along a line of blocks, each of which either answers it or hands it to the next. The caller asks the first one, and doesn't know how many there are or which one will answer.
- **[Mediator](https://mccluretc.github.io/DesignPatterns/patterns/mediator/)**: Let a group of blocks cooperate without knowing about each other. Each one talks only to a mediator, and the mediator holds the rules for how they work together.
- **[Visitor](https://mccluretc.github.io/DesignPatterns/patterns/visitor/)**: Add a new operation to every block in a structure without changing the blocks. The structure walks itself once, handing each block to a visitor; each new operation is a new visitor.
- **[Memento](https://mccluretc.github.io/DesignPatterns/patterns/memento/)**: Capture a block's state as a value, so it can be put back later, without anyone else needing to know what's inside. The block makes the snapshot and restores from it; whoever keeps the snapshots only stores them.
- **[Interpreter](https://mccluretc.github.io/DesignPatterns/patterns/interpreter/)**: Define a small language, and evaluate sentences in it by building an object for each part of the sentence.
- **[Iterator](https://mccluretc.github.io/DesignPatterns/patterns/iterator/)**: Walk through the elements of a collection without knowing how the collection stores them.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- A folder per page holds the objects that page lists.
- `Shared` holds objects a page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**State:** `I_Conveyor`, `I_MachineState`, `I_MachineContext`, `StateBase`, `StateStopped`, `StateStarting`, `StateRunning`, `StateStopping`, `StateFaulted`, `MachineMode`, `BeltConveyor`, `GVL_Io`, `StateMain`, `FakeConveyor`, `MachineModeTest`

**TemplateMethod:** `DoubleCylinder`, `I_Actuator`, `E_ActuatorTarget`, `ActuatorBase`, `SingleSolenoidCylinder`, `DoubleSolenoidCylinder`, `Gripper`, `PickAndPlaceMain`, `SpyActuator`, `ActuatorBaseTest`

**NullObject:** `NullActuator`, `NullObjectMain`, `GVL_Site`, `ActuatorSelector`, `NullActuatorTest`

**Command:** `I_Command`, `DrainTankCommand`, `CommandRunner`, `CommandMain`, `CommandSpy`, `CommandRunnerRunsInOrderTest`

**Observer:** `E_Severity`, `E_AlarmChange`, `ST_AlarmEvent`, `I_AlarmListener`, `AlarmWatcher`, `StackLight`, `AlarmHistory`, `ObserverMain`, `AlarmListenerSpy`, `AlarmWatcherReportsChangesOnlyTest`

**ChainOfResponsibility:** `ST_Permission`, `I_Permissive`, `PermissiveLink`, `SignalPermissive`, `ValveClosedPermissive`, `LevelBelowPermissive`, `NoFaultPermissive`, `PermissiveChainMain`, `PermissiveList`, `PermissiveSpy`, `FirstRefusalAnswersForTheChainTest`

**Mediator:** `I_IndexCoordinator`, `I_TableStation`, `I_Indexer`, `E_IndexPhase`, `IndexCoordinator`, `E_PressStep`, `PressStation`, `IndexTableMain`, `IndexCoordinatorWaitsForEveryStationTest`

**Visitor:** `I_EquipmentVisitor`, `I_Visitable`, `ST_FaultEntry`, `FaultCollector`, `MaintenanceDue`, `VisitorMain`, `FaultCollectorListsEveryFaultTest`

**Memento:** `ST_FillSettings`, `FillSettings`, `SettingsHistory`, `FirstDifference`, `MementoMain`, `UndoGoesBackOneEditAtATimeTest`

**Interpreter:** `E_StepOperation`, `ST_RecipeStep`

**Shared:** `EquipmentGroup`, `SlaveStatus`, `TestBase`, `I_Diagnosable`, `I_Resettable`, `PickAndPlaceSequence`, `ClampedPickAndPlaceSequence`, `E_OperationState`, `I_Clock`, `I_FillValve`, `I_LevelSensor`, `FlushLineCommand`, `RefillCommand`, `TaskClock`, `SolenoidValve`, `DiagnosableStub`, `FakeClock`, `FieldbusLevelSensor`, `FillSequence`, `I_Cyclic`, `IndexTableDrive`, `IndexerFake`, `TableStationStub`, `I_RunHoursCounter`, `DeviceStub`, `E_FillStep`, `E_SlaveCondition`, `I_SlaveConfiguration`, `I_SlaveHealth`, `I_SlaveStatus`, `E_PickStep`, `E_ClampedPickStep`

**Support:** `GVL_Devices`, `GVL_Hmi`, `GVL_Machine`, `GVL_Persistent`

## Libraries

`Tc2_Standard`, `Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `I_ClassicVisitor`.
- `EquipmentGroup`: the page adds members to a block listed on another page; the project holds the whole block.
- `SlaveStatus`: the page adds members to a block listed on another page; the project holds the whole block.
- `GVL_Io`: 27 variables added to the page's list, marked in the file.
