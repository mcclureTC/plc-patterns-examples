(*
    ABOUT THIS INTERFACE
    From the page "Composite", section "Structured Text / 1. The component
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/composite/
    This copy is the complete version, from the BottleFiller machine example.

    Role in the pattern: Component. What callers use, whether they hold one
    device or a whole machine.

    Nothing new. These are the Interface Segregation page's interfaces,
    unchanged:

    Used here by: EquipmentGroup, FakeEquipmentModule, I_Actuator,
    SolenoidValve.
*)
INTERFACE I_Resettable EXTENDS __SYSTEM.IQueryInterface
(*
    I_Resettable

    Implemented by devices whose faults can be reset. It is separate from
    I_Diagnosable so that a device with nothing to reset doesn't need an empty
    Reset().
*)

METHOD Reset
