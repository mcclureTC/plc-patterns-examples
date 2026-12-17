(*
    ABOUT THIS INTERFACE
    From the page "Visitor", section "Structured Text / 1. The two
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/visitor/

    Role in the pattern: Element. Declares Accept(), which takes a visitor.

    Visit() receives an I_Diagnosable, because every device in the tree is
    one. A visitor that needs more asks the device for it, as MaintenanceDue
    does below.

    Used here by: EquipmentGroup, SlaveStatus.
*)
INTERFACE I_Visitable EXTENDS __SYSTEM.IQueryInterface

// Hand every device below this point to the visitor, once each.
METHOD Accept
VAR_INPUT
    Visitor : I_EquipmentVisitor;
    Path    : STRING(255);     // the path above this point; '' at the top
END_VAR
