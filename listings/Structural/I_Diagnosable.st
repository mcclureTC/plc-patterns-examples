(*
    ABOUT THIS INTERFACE
    From the page "Composite", section "Structured Text / 1. The component
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/composite/

    Role in the pattern: Component. What callers use, whether they hold one
    device or a whole machine.

    Nothing new. These are the Interface Segregation page's interfaces,
    unchanged:

    Used here by: AnalogInputChannel, DeviceStub, DiagnosableStub,
    EquipmentGroup, I_Actuator, I_FillValve, I_PositioningAxis,
    I_SlaveConfiguration and others.
*)
INTERFACE I_Diagnosable EXTENDS __SYSTEM.IQueryInterface

PROPERTY Name      : STRING   // GET

PROPERTY HasFault  : BOOL   // GET

PROPERTY FaultText : STRING   // GET
