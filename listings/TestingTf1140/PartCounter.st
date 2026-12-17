(*
    ABOUT THIS BLOCK
    From the page "Your first tests, part by part", section "Test 3: the same
    counter, written as an object".
    https://mccluretc.github.io/Testing/first-tests/

    The rest of this site writes function blocks as objects: no inputs or
    outputs, the code in methods, dependencies such as the sensor given once
    in FB_init, and results read through properties. The best practices
    explain why. Here is the same counter written that way:

    Used here by: Test_CounterCountsParts.
*)
FUNCTION_BLOCK PartCounter
VAR
    _PartSensor   : REFERENCE TO BOOL;
    _Edge         : R_TRIG;
    _Count        : DINT;
    _IsConfigured : BOOL;
END_VAR
(*
    PartCounter

    Counts rising edges of the part sensor it is given. Reset() sets the
    count to zero.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    PartSensor   : REFERENCE TO BOOL;
END_VAR
_PartSensor REF= PartSensor;
_IsConfigured := __ISVALIDREF(PartSensor);

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
_Edge(CLK := _PartSensor);
IF _Edge.Q THEN
    _Count := _Count + 1;
END_IF

METHOD PUBLIC Reset
_Count := 0;

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;
