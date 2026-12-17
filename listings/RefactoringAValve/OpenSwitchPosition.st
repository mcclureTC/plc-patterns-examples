(*
    ABOUT THIS BLOCK
    From the page "Refactoring: one valve, three kinds", section "Step 3: Give
    what differs a block of its own".
    https://mccluretc.github.io/GettingStarted/refactoring-a-valve/

    Each branch of the old IF chain moves, unchanged, into a block that
    implements it. The tank valve's branch, one switch:

    Used here by: MAIN.
*)
FUNCTION_BLOCK OpenSwitchPosition IMPLEMENTS I_ValvePosition
VAR
    _OpenSwitch   : REFERENCE TO BOOL;
    _IsConfigured : BOOL;
END_VAR
(*
    OpenSwitchPosition

    One switch that closes when the valve is open.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    OpenSwitch   : REFERENCE TO BOOL;
END_VAR
_OpenSwitch REF= OpenSwitch;
_IsConfigured := __ISVALIDREF(OpenSwitch);

METHOD PUBLIC IsReached : BOOL
VAR_INPUT
    CommandedOpen : BOOL;
    CommandedFor  : LTIME;
END_VAR
IsReached := _IsConfigured AND_THEN (_OpenSwitch = CommandedOpen);
