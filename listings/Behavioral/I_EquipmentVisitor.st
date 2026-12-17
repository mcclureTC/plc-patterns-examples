(*
    ABOUT THIS INTERFACE
    From the page "Visitor", section "Structured Text / 1. The two
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/visitor/

    Role in the pattern: Visitor. Declares Visit(), called once for each
    element.

    Used here by: EquipmentGroup, FaultCollector, I_Visitable, MaintenanceDue,
    SlaveStatus.
*)
INTERFACE I_EquipmentVisitor EXTENDS __SYSTEM.IQueryInterface

// Called once for every device in the tree, during one Accept() call.
// Path names the groups above the device, such as 'Line 1 / Filling'.
// Must only read: no commands, and no changes to the tree.
METHOD Visit
VAR_INPUT
    Device : I_Diagnosable;
    Path   : STRING(255);
END_VAR
