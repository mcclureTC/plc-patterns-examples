(*
    ABOUT THIS BLOCK
    From the page "State", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Because the context only knows I_Conveyor, a fake conveyor lets you test
    every transition without a machine, and without waiting for real cycles.
    One CyclicLogic() call is one cycle, so a test can run a whole sequence at
    once.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK MachineModeTest EXTENDS TestBase
VAR
    _Conveyor    : FakeConveyor;
    _Mode        : MachineMode(Conveyor := _Conveyor);
END_VAR
(*
    MachineModeTest

    Drives MachineMode through start, run, fault and reset, one cycle per
    CyclicLogic() call. Call Run() once, then read FailedCount.
*)

METHOD PUBLIC Run
// Cycle 1: power-up lands in Stopped
_Mode.CyclicLogic();
Check(_Mode.StateName = 'Stopped', 'power-up state');

// Cycle 2: Start enters Starting and starts the conveyor
_Mode.Start();
_Mode.CyclicLogic();
Check(_Mode.StateName = 'Starting', 'start request');
Check(_Conveyor.WasStartCalled, 'conveyor started on entry');

// Cycle 3: conveyor confirms running
_Conveyor.SimulateRunning(Value := TRUE);
_Mode.CyclicLogic();
Check(_Mode.StateName = 'Running', 'running feedback');

// Cycle 4: a fault overrides everything
_Mode.SetFaultActive(IsActive := TRUE);
_Mode.CyclicLogic();
Check(_Mode.StateName = 'Faulted', 'fault from Running');
Check(_Conveyor.WasStopCalled, 'conveyor stopped on fault');

// Cycle 5: Reset is ignored while the fault is active
_Mode.Reset();
_Mode.CyclicLogic();
Check(_Mode.StateName = 'Faulted', 'reset blocked by active fault');

// Cycle 6: fault cleared, Reset returns to Stopped
_Mode.SetFaultActive(IsActive := FALSE);
_Mode.Reset();
_Mode.CyclicLogic();
Check(_Mode.StateName = 'Stopped', 'reset after fault cleared');
