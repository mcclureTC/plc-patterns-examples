(*
    ABOUT THIS BLOCK
    From the page "Running tests with TF1140", section "A test that spans
    cycles".
    https://mccluretc.github.io/Testing/tf1140/

    Some tests have to wait for real time or real hardware. A test case does
    that by not calling Succeed() yet: the framework calls the body again next
    cycle. FB_TestCaseBase also keeps a step counter for this, so a multi-
    cycle test is a small state machine.

    This one tests the SolenoidValve from the Single Responsibility page,
    which drives a coil, watches a feedback switch, and faults if the two
    disagree for longer than its fault delay. A valve whose feedback never
    arrives must fault after its delay, on the real clock:

    Used here by: MAIN.
*)
{ attribute 'Name'     := 'A valve without feedback faults after its delay' }
{ attribute 'Category' := 'Filling station/Valves' }
{ attribute 'Timeout'  := 't#10s' }
FUNCTION_BLOCK Test_ValveFaultsWithoutFeedback EXTENDS FB_TestCaseBase
VAR CONSTANT
    StepOpen         : UDINT := 0;
    StepWaitForFault : UDINT := 1;
END_VAR
VAR
    _Coil     : BOOL;
    _Feedback : BOOL;               // never set: the switch is broken
    _Valve    : SolenoidValve(Output := _Coil, OpenFeedback := _Feedback, FaultDelay := T#2S);
END_VAR
(*
    Test_ValveFaultsWithoutFeedback

    A valve commanded open whose feedback never arrives reports a fault
    after its fault delay. Runs across real cycles.
*)

CASE GetCurrentStep() OF
    StepOpen:
        _Valve.Open();
        _Valve.CyclicLogic();
        AssertTrue(bCondition := _Coil, sMessage := 'the coil is energized while the valve waits for feedback');
        IncStep();

    StepWaitForFault:
        _Valve.CyclicLogic();
        IF _Valve.HasFault THEN
            AssertFalse(bCondition := _Valve.IsOpen, sMessage := 'a valve without feedback never reports open');
            Succeed();
        END_IF
END_CASE

METHOD PUBLIC CleanUp : BOOL
_Valve.Close();
_Valve.CyclicLogic();               // the coil drops, and the fault clears
GoToStep(nStep := StepOpen);        // a re-run starts from the beginning
CleanUp := TRUE;
