(*
    ABOUT THIS BLOCK
    From the page "Refactoring: one valve, three kinds", section "Step 3: Give
    what differs a block of its own".
    https://mccluretc.github.io/GettingStarted/refactoring-a-valve/

    The rinse valve's branch, two switches:

    Used here by: MAIN.
*)
FUNCTION_BLOCK TwoSwitchPosition IMPLEMENTS I_ValvePosition
VAR
    _OpenSwitch   : REFERENCE TO BOOL;
    _ClosedSwitch : REFERENCE TO BOOL;
    _IsConfigured : BOOL;
END_VAR
(*
    TwoSwitchPosition

    An open switch and a closed switch. Reached only when both agree with the
    command; both on at once never counts as reached.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    OpenSwitch   : REFERENCE TO BOOL;
    ClosedSwitch : REFERENCE TO BOOL;
END_VAR
_OpenSwitch REF= OpenSwitch;
_ClosedSwitch REF= ClosedSwitch;
_IsConfigured := __ISVALIDREF(OpenSwitch) AND __ISVALIDREF(ClosedSwitch);

METHOD PUBLIC IsReached : BOOL
VAR_INPUT
    CommandedOpen : BOOL;
    CommandedFor  : LTIME;
END_VAR
IsReached := _IsConfigured AND_THEN ((_OpenSwitch = CommandedOpen) AND (_ClosedSwitch = NOT CommandedOpen));
