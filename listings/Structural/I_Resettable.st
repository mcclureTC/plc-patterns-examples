(*
    ABOUT THIS INTERFACE
    From the page "Composite", section "Structured Text / 1. The component
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/composite/

    Role in the pattern: Component. What callers use, whether they hold one
    device or a whole machine.

    Nothing new. These are the Interface Segregation page's interfaces,
    unchanged:

    Used here by: DeviceStub, EquipmentGroup, I_Actuator, I_SpeedDrive,
    SolenoidValve.
*)
INTERFACE I_Resettable EXTENDS __SYSTEM.IQueryInterface

METHOD Reset
