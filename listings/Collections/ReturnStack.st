(*
    ABOUT THIS BLOCK
    From the page "Stacks", section "Structured Text".
    https://mccluretc.github.io/Collections/stacks/

    The return-step stack holds the steps of one sequence's enumeration:

    Used here by: ReturnStackReturnsInReverseOrderTest.
*)
FUNCTION_BLOCK ReturnStack
VAR CONSTANT
    Depth : DINT := 4;
END_VAR
VAR
    _Steps : ARRAY[0..Depth - 1] OF E_CleanStep;
    _Count : DINT;
END_VAR
(*
    ReturnStack

    The steps to return to, newest on top. Push() refuses when full:
    calling a sub-sequence deeper than Depth is a design error, and the
    sequence must fault rather than forget where to return.
*)

METHOD PUBLIC Push : BOOL
VAR_INPUT
    ReturnTo : E_CleanStep;
END_VAR
IF _Count >= Depth THEN
    Push := FALSE;
    RETURN;
END_IF
_Steps[_Count] := ReturnTo;
_Count := _Count + 1;
Push := TRUE;

METHOD PUBLIC Pop : E_CleanStep
IF _Count = 0 THEN
    Pop := E_CleanStep.Undefined;             // nothing to return to: the sequence faults on Undefined
    RETURN;
END_IF
_Count := _Count - 1;
Pop := _Steps[_Count];

METHOD PUBLIC Clear
_Count := 0;

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;
