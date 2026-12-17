# SupportingCode

The code from the page [Supporting code](https://mccluretc.github.io/GettingStarted/supporting-code/), as one PLC project.

The test doubles, devices, commands and sequences the pattern pages use but don't show, so every example can be pasted into a project complete.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `DiagnosableStub`, `ConfigurationSpy`, `TableStationStub`, `IndexerFake`, `SimulatedAnalogInput`, `SimulatedScale`, `FakeEquipmentModule`, `LoadCellScale`, `PulseFlowMeter`, `ManualValvePanel`, `RecipeScreen`, `IndexTableDrive`, `LevelSensorRouter`, `ActuatorRouter`, `SimulatedActuator`, `SolenoidValve`, `NoFeedbackValve`, `FlushLineCommand`, `RefillCommand`, `E_PickStep`, `PickAndPlaceSequence`, `E_ClampedPickStep`, `ClampedPickAndPlaceSequence`, `ST_VDrvIo`

**Shared:** `I_Diagnosable`, `I_SlaveConfiguration`, `I_TableStation`, `I_Indexer`, `I_AnalogInput`, `I_WeightSensor`, `I_EquipmentModule`, `I_Resettable`, `I_FlowMeter`, `I_FillValve`, `I_RecipeControl`, `ST_FillRecipe`, `E_DeviceSource`, `I_Cyclic`, `I_LevelSensor`, `I_Actuator`, `ActuatorBase`, `E_ActuatorTarget`, `E_OperationState`, `I_Clock`, `I_Command`, `E_FillMethod`

## Libraries

`Tc2_Standard`, `Tc3_Module`
