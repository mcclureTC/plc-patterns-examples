(*
    ABOUT THIS PROGRAM
    From the page "Visitor", section "Structured Text / 5. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/visitor/

    What this example shows: Add a new operation to every block in a structure
    without changing the blocks. The structure walks itself once, handing each
    block to a visitor; each new operation is a new visitor.

    Role in the pattern: Client. Chooses a visitor, and sends it through the
    structure.

    Each visitor is cleared and run as one call, so its results are a snapshot
    of one scan. Neither runs unless someone is looking: a walk of the whole
    tree is cheap, but not free.

    To see the walk in the code, step through one refresh of the fault list,
    the way you would with breakpoints in TwinCAT. The editor shows the method
    that's running, with the current line marked; the call stack shows how it
    got there, and the watch list shows the values that matter at that line.
    Next steps in when a line calls another method, and back out when the
    method returns.
*)
PROGRAM VisitorMain
VAR
    // ... the devices, as on the Composite page ...
    Filling      : EquipmentGroup(Name := 'Filling');
    PickAndPlace : EquipmentGroup(Name := 'Pick and place');
    Machine      : EquipmentGroup(Name := 'Line 1');

    FaultList    : FaultCollector;
    Maintenance  : MaintenanceDue(LimitHours := 2000.0);
    RefreshEdge  : R_TRIG;
    Wired        : BOOL;
    WiredOk      : BOOL;
END_VAR

IF NOT Wired THEN
    Wired := TRUE;
    // ... each device added to its station, as on the Composite page ...
    WiredOk := Machine.AddChild(Child := Filling);
    WiredOk := Machine.AddChild(Child := PickAndPlace) AND WiredOk;
END_IF

// The fault list: while its screen is open
IF GVL_Hmi.FaultListOpen THEN
    FaultList.Clear();
    Machine.Accept(Visitor := FaultList, Path := '');
END_IF

// The maintenance list: when asked
RefreshEdge(CLK := GVL_Hmi.RefreshMaintenance);
IF RefreshEdge.Q THEN
    Maintenance.Clear();
    Machine.Accept(Visitor := Maintenance, Path := '');
END_IF
