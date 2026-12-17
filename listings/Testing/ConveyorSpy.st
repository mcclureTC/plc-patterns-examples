(*
    ABOUT THIS BLOCK
    From the page "Test doubles", section "Spy: it remembers what it was
    asked".
    https://mccluretc.github.io/Testing/test-doubles/

    A spy is how a test observes a method that returns nothing. Count the
    calls rather than setting a flag: a flag can't tell "called once" from
    "called on every scan", and calling a start command on every scan when it
    should be called once is one of the most common bugs in PLC sequences.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK ConveyorSpy IMPLEMENTS I_Conveyor
VAR
    _StartCalls : UDINT;
    _StopCalls  : UDINT;
    _IsRunning  : BOOL;
END_VAR
(*
    ConveyorSpy

    Counts Start() and Stop() calls. Reports running after Start() and
    stopped after Stop(), immediately.
*)

METHOD PUBLIC Start
_StartCalls := _StartCalls + 1;
_IsRunning := TRUE;

METHOD PUBLIC Stop
_StopCalls := _StopCalls + 1;
_IsRunning := FALSE;

PROPERTY PUBLIC IsRunning : BOOL
GET: IsRunning := _IsRunning;

PROPERTY PUBLIC IsStopped : BOOL
GET: IsStopped := NOT _IsRunning;

PROPERTY PUBLIC StartCalls : UDINT
GET: StartCalls := _StartCalls;

PROPERTY PUBLIC StopCalls : UDINT
GET: StopCalls := _StopCalls;
