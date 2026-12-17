(*
    ABOUT THIS BLOCK
    From the page "Test doubles", section "Stub: the test sets the answers".
    https://mccluretc.github.io/Testing/test-doubles/

    Empty methods are fine in a double; they mean "this test doesn't care".
    They're a smell in production code, not here.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK ConveyorStub IMPLEMENTS I_Conveyor
VAR
    _IsRunning : BOOL;
END_VAR
(*
    ConveyorStub

    Reports whatever the test last set. Ignores Start() and Stop().
*)

METHOD PUBLIC Start

METHOD PUBLIC Stop

METHOD PUBLIC SetRunning
VAR_INPUT
    IsRunning : BOOL;
END_VAR
_IsRunning := IsRunning;

PROPERTY PUBLIC IsRunning : BOOL
GET: IsRunning := _IsRunning;

PROPERTY PUBLIC IsStopped : BOOL
GET: IsStopped := NOT _IsRunning;
