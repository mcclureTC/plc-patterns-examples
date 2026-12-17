(*
    E_LineState

    What the line is doing, as LineModule decides it: Stopped until Start,
    then Filling and Transferring in turn, one station at a time. Faulted
    while any station reports a fault; the line returns to Stopped when the
    fault is gone, and waits for Start.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_LineState :
(
    Stopped      := 0,
    Filling      := 10,
    Transferring := 20,
    Faulted      := 900
);
END_TYPE
