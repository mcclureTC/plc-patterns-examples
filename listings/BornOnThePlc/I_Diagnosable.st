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

    Used here by: AlarmWatcher, AnalogInputChannel, EquipmentGroup,
    I_Actuator, I_EquipmentModule, I_FillValve, I_SlaveConfiguration,
    I_SlaveHealth and others.
*)
INTERFACE I_Diagnosable EXTENDS __SYSTEM.IQueryInterface
(*
    I_Diagnosable

    What an HMI faceplate or an alarm list needs from any device: its name,
    whether it has a fault, and the fault as text. Every device implements it,
    so one fault summary can treat all devices alike.
*)

PROPERTY Name      : STRING   // GET

PROPERTY HasFault  : BOOL   // GET

PROPERTY FaultText : STRING   // GET
