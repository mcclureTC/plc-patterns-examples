(*
    ABOUT THIS BLOCK
    From the page "Your first tests, part by part", section "Test 2: a classic
    function block".
    https://mccluretc.github.io/Testing/first-tests/

    A function block remembers. Its variables keep their values from one call
    to the next, which is what lets it count, time and follow sequences. On
    the machine, the task calls it once per cycle; each call is one scan. A
    test calls it the same way, once for every scan it wants to simulate.

    This counter counts parts passing a sensor: one count for each rising edge
    of the signal, however long the sensor stays on. It's written in the
    classic style, with inputs and outputs:

    Used here by: Test_ClassicCounterCountsParts.
*)
FUNCTION_BLOCK ClassicPartCounter
VAR_INPUT
    PartSensor : BOOL;
    Reset      : BOOL;
END_VAR
VAR_OUTPUT
    Count : DINT;
END_VAR
VAR
    _Edge : R_TRIG;
END_VAR
(*
    ClassicPartCounter

    Counts rising edges of PartSensor. Reset sets the count to zero.
*)

_Edge(CLK := PartSensor);
IF Reset THEN
    Count := 0;
ELSIF _Edge.Q THEN
    Count := Count + 1;
END_IF
