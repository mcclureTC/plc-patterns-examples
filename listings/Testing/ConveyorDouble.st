(*
    ABOUT THIS BLOCK
    From the page "Test doubles", section "A double that can refuse".
    https://mccluretc.github.io/Testing/test-doubles/

    A double that always does what it's told only ever tests the happy path.
    The interesting tests are the ones where the conveyor doesn't start: the
    motor protection has tripped, the contactor is welded, the feedback wire
    is broken. So the double you actually keep should be able to refuse, and
    to fail later:

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK ConveyorDouble IMPLEMENTS I_Conveyor
VAR
    _StartCalls      : UDINT;
    _StopCalls       : UDINT;
    _IsRunning       : BOOL;
    _IsRefusingStart : BOOL;
END_VAR
(*
    ConveyorDouble

    The shared test double for I_Conveyor. Counts calls, follows Start()
    and Stop() immediately, and can be told to ignore Start() or to trip
    while running. Stop() is always honored.
*)

METHOD PUBLIC Start
_StartCalls := _StartCalls + 1;
IF NOT _IsRefusingStart THEN
    _IsRunning := TRUE;
END_IF

METHOD PUBLIC Stop
_StopCalls := _StopCalls + 1;
_IsRunning := FALSE;

METHOD PUBLIC RefuseStart                // from now on, Start() has no effect
_IsRefusingStart := TRUE;

METHOD PUBLIC Trip                       // a running conveyor stops on its own
_IsRunning := FALSE;

PROPERTY PUBLIC IsRunning : BOOL
GET: IsRunning := _IsRunning;

PROPERTY PUBLIC IsStopped : BOOL
GET: IsStopped := NOT _IsRunning;

PROPERTY PUBLIC StartCalls : UDINT
GET: StartCalls := _StartCalls;

PROPERTY PUBLIC StopCalls : UDINT
GET: StopCalls := _StopCalls;
