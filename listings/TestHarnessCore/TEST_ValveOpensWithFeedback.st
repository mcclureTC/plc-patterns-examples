(*
    ABOUT THIS BLOCK
    From the page "TestHarnessCore, an add-on to TF1140", section "Comparing
    values".
    https://mccluretc.github.io/Testing/test-harness-core/

    TestValueCompare takes an expected and an actual value of any type and
    returns an ST_CompareResult. Its IsEqual and Diagnostic go straight into
    TF1140's Assert:

    Used here by: MAIN.
*)
{ attribute 'Name'     := 'A valve with feedback opens without a fault' }
{ attribute 'Category' := 'Filling station/Valves' }
{ attribute 'Timeout'  := 't#5s' }
FUNCTION_BLOCK TEST_ValveOpensWithFeedback EXTENDS FB_TestCaseBase
VAR
    _Coil       : BOOL;
    _Feedback   : BOOL;
    _Valve      : SolenoidValve(Output := _Coil, OpenFeedback := _Feedback, FaultDelay := T#2S);
    _Expected   : ST_ValveStatus;
    _Actual     : ST_ValveStatus;
    _Comparison : ST_CompareResult;
END_VAR
(*
    TEST_ValveOpensWithFeedback

    A valve whose feedback arrives reports open, and no fault.
*)

// Arrange: the switch answers at once
_Feedback := TRUE;

// Act
_Valve.Open();
_Valve.CyclicLogic();

// Assert: both facts in one comparison
_Expected.IsOpen := TRUE;
_Expected.HasFault := FALSE;
_Actual.IsOpen := _Valve.IsOpen;
_Actual.HasFault := _Valve.HasFault;

_Comparison := TestValueCompare(Expected := _Expected, Actual := _Actual);
Assert(bCondition := _Comparison.IsEqual, sMessage := _Comparison.Diagnostic);
Succeed();

METHOD PUBLIC CleanUp : BOOL
_Valve.Close();
_Valve.CyclicLogic();
_Feedback := FALSE;
CleanUp := TRUE;
