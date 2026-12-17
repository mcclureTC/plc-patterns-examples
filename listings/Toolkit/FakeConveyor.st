(*
    ABOUT THIS BLOCK
    From the page "State", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/state/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Because the context only knows I_Conveyor, a fake conveyor lets you test
    every transition without a machine, and without waiting for real cycles.
    One CyclicLogic() call is one cycle, so a test can run a whole sequence at
    once.

    Used here by: MachineMain.
*)
FUNCTION_BLOCK FakeConveyor IMPLEMENTS I_Conveyor
VAR
    _WasStartCalled : BOOL;
    _WasStopCalled  : BOOL;
    _IsRunning      : BOOL;
END_VAR
(*
    FakeConveyor

    Test double for I_Conveyor. Records which methods were called; the test
    decides when the conveyor is running.
*)

METHOD PUBLIC Start
_WasStartCalled := TRUE;

METHOD PUBLIC Stop
_WasStopCalled := TRUE;

METHOD PUBLIC SimulateRunning
VAR_INPUT
    Value : BOOL;
END_VAR
_IsRunning := Value;

PROPERTY PUBLIC IsRunning : BOOL
GET: IsRunning := _IsRunning;

PROPERTY PUBLIC IsStopped : BOOL
GET: IsStopped := NOT _IsRunning;

PROPERTY PUBLIC WasStartCalled : BOOL
GET: WasStartCalled := _WasStartCalled;

PROPERTY PUBLIC WasStopCalled : BOOL
GET: WasStopCalled := _WasStopCalled;
