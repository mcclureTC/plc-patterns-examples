(*
    ABOUT THIS BLOCK
    From the page "Refactoring: one valve, three kinds", section "Step 3: Give
    what differs a block of its own".
    https://mccluretc.github.io/GettingStarted/refactoring-a-valve/

    The drain valve's branch, no switch. It needs no wiring at all:

    Used here by: MAIN.
*)
FUNCTION_BLOCK NoSwitchPosition IMPLEMENTS I_ValvePosition
VAR
    _TravelTime : LTIME := LTIME#1S;
END_VAR
(*
    NoSwitchPosition

    No switch: the valve is assumed to have got there once the travel time
    has passed.
*)

METHOD PUBLIC IsReached : BOOL
VAR_INPUT
    CommandedOpen : BOOL;
    CommandedFor  : LTIME;
END_VAR
IsReached := CommandedFor >= _TravelTime;
