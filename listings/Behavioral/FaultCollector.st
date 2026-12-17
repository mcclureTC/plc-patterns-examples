(*
    ABOUT THIS BLOCK
    From the page "Visitor", section "Structured Text / 3. A visitor: every
    active fault".
    https://mccluretc.github.io/DesignPatterns/patterns/visitor/

    Role in the pattern: ConcreteVisitor. One operation over the whole
    structure, with its own results.

    This is the answer to the Composite page's "only the first fault" pitfall.
    The group still reports one summary fault for its lamp; the full list is a
    separate question, asked by a separate block.

    Used here by: FaultCollectorListsEveryFaultTest, VisitorMain.
*)
FUNCTION_BLOCK FaultCollector IMPLEMENTS I_EquipmentVisitor
VAR CONSTANT
    Capacity : DINT := 32;
END_VAR
VAR
    _Entries : ARRAY[0..Capacity - 1] OF ST_FaultEntry;
    _Count   : DINT;
    _Dropped : DINT;
END_VAR
(*
    FaultCollector

    Lists every device with an active fault, with the path to it, in tree
    order. Call Clear(), then the tree's Accept() with this collector.
    Faults beyond Capacity are counted in Dropped, not lost silently.
*)

METHOD PUBLIC Clear
_Count := 0;
_Dropped := 0;

METHOD PUBLIC Visit
VAR_INPUT
    Device : I_Diagnosable;
    Path   : STRING(255);
END_VAR
IF Device = 0 OR_ELSE NOT Device.HasFault THEN
    RETURN;
END_IF
IF _Count >= Capacity THEN
    _Dropped := _Dropped + 1;
    RETURN;
END_IF
_Entries[_Count].Path := Path;
_Entries[_Count].Name := Device.Name;
_Entries[_Count].Text := Device.FaultText;
_Count := _Count + 1;

METHOD PUBLIC Entry : ST_FaultEntry
VAR_INPUT
    Index : DINT;
END_VAR
IF Index >= 0 AND Index < _Count THEN
    Entry := _Entries[Index];
END_IF

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;

PROPERTY PUBLIC Dropped : DINT
GET: Dropped := _Dropped;
