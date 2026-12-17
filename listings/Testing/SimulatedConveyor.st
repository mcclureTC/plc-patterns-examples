(*
    ABOUT THIS BLOCK
    From the page "Test doubles", section "Fake: behavior over time".
    https://mccluretc.github.io/Testing/test-doubles/

    A spy answers instantly. A real conveyor takes a few hundred milliseconds
    to confirm running, and a sequence that's only been tested against an
    instant answer has never waited for anything. A fake adds that behavior:

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK SimulatedConveyor IMPLEMENTS I_Conveyor
VAR
    _IsCommanded  : BOOL;
    _ScansToStart : UINT;
    _ScanCount    : UINT;
END_VAR
(*
    SimulatedConveyor

    Confirms running a fixed number of scans after Start(), and stops at
    once on Stop(). Call CyclicLogic() once per scan.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    ScansToStart : UINT;
END_VAR
_ScansToStart := ScansToStart;

METHOD PUBLIC Start
_IsCommanded := TRUE;

METHOD PUBLIC Stop
_IsCommanded := FALSE;
_ScanCount := 0;

METHOD PUBLIC CyclicLogic
IF _IsCommanded AND _ScanCount < _ScansToStart THEN
    _ScanCount := _ScanCount + 1;
END_IF

PROPERTY PUBLIC IsRunning : BOOL
GET: IsRunning := _IsCommanded AND _ScanCount >= _ScansToStart;

PROPERTY PUBLIC IsStopped : BOOL
GET: IsStopped := NOT _IsCommanded;
