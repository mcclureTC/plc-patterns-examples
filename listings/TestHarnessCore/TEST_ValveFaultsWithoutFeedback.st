(*
    ABOUT THIS BLOCK
    From the page "TestHarnessCore, an add-on to TF1140", section "Waiting in
    scans".
    https://mccluretc.github.io/Testing/test-harness-core/

    TF1140's Timeout attribute is in real time, and when it fires the result
    doesn't say what the test was waiting for. TestWait counts scans, and
    carries the name of the step:

    - Poll(Condition, Cycles, StepLabel): TRUE once Condition holds. Each call
      with Condition FALSE counts one scan
    - HasExpired: TRUE after Cycles scans without the condition, until Reset()
    - Message: The step's label and the count, such as Waiting for the fault:
      timed out after 300 cycles
    - Reset(): Starts the wait again

    Here is the valve test from the TF1140 page, with its wait bounded in
    scans:

    Used here by: MAIN.
*)
{ attribute 'Name'     := 'A valve without feedback faults after its delay (scan-bounded)' }
{ attribute 'Category' := 'Filling station/Valves' }
{ attribute 'Timeout'  := 't#10s' }
FUNCTION_BLOCK TEST_ValveFaultsWithoutFeedback EXTENDS FB_TestCaseBase
VAR CONSTANT
    PhaseOpen    : UDINT := 0;
    PhaseWait    : UDINT := 1;
    PhaseRelease : UDINT := 2;
    PhaseJudge   : UDINT := 3;
END_VAR
VAR
    _Coil           : BOOL;
    _Feedback       : BOOL;             // never set: the switch is broken
    _Valve          : SolenoidValve(Output := _Coil, OpenFeedback := _Feedback, FaultDelay := T#2S);
    _FaultWait      : TestWait;
    _WasOpen        : BOOL;             // what the valve reported while it was held
    _FailureMessage : T_MaxString;      // kept until the valve is released
END_VAR
(*
    TEST_ValveFaultsWithoutFeedback

    A valve commanded open whose feedback never arrives reports a fault
    after its fault delay. The wait is bounded in scans.
*)

CASE GetCurrentStep() OF
    PhaseOpen:
        _FailureMessage := '';
        _FaultWait.Reset();
        _Valve.Open();
        _Valve.CyclicLogic();
        IncStep();

    PhaseWait:
        _Valve.CyclicLogic();
        IF _FaultWait.Poll(Condition := _Valve.HasFault, Cycles := 300, StepLabel := 'Waiting for the fault') THEN
            _WasOpen := _Valve.IsOpen;                  // observe while the valve is held
            IncStep();
        ELSIF _FaultWait.HasExpired THEN
            _FailureMessage := _FaultWait.Message;      // report it after the release
            IncStep();
        END_IF

    PhaseRelease:
        _Valve.Close();
        _Valve.CyclicLogic();
        IncStep();

    PhaseJudge:
        IF _FailureMessage <> '' THEN
            Assert(bCondition := FALSE, sMessage := _FailureMessage);
        ELSE
            AssertFalse(bCondition := _WasOpen, sMessage := 'a valve without feedback never reports open');
            Succeed();
        END_IF
END_CASE

METHOD PUBLIC CleanUp : BOOL
_Valve.Close();
_Valve.CyclicLogic();               // for the case where TF1140's own timeout fires first
GoToStep(nStep := PhaseOpen);       // a re-run starts from the beginning
CleanUp := TRUE;
