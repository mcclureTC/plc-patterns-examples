# InterfaceSegregation

The code from the page [I: Interface Segregation](https://mccluretc.github.io/SOLID/interface-segregation/), as one PLC project.

The Interface Segregation Principle for IEC 61131-3: small role interfaces for devices, HMI faceplates, alarms and maintenance.

Every object starts with a comment that says which page and section it comes from, what it is for, and what uses it. The project can be read without the site.

Generated from the pages' listings. See `PageExamples/REPORT.md` for what is still open.

## Where things are

- `POUs`, `Interfaces`, `Types` and `GVLs` hold the objects the page lists.
- `Shared` holds objects the page uses and another page lists.
- `Support` holds code written for this project that no page lists: I/O and HMI variable lists, and devices a program uses without declaring them.

## Objects

**From the page:** `I_Equipment`, `I_Diagnosable`, `I_Resettable`, `I_RunHoursCounter`, `I_Runnable`, `I_SpeedControlled`, `I_FillValve`, `AlarmSummary`, `I_Device`

## Libraries

`Tc3_Module`

## Notes

- Left out, because the page shows them as a sketch or in shortened form: `AnalogLevelSensor`, `FeedPump`, `SolenoidValve`.
