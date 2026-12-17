(*
    ABOUT THIS BLOCK
    From the page "Anatomy of a test", section "What makes a good test / One
    behavior per test".
    https://mccluretc.github.io/Testing/anatomy/

    FillStopsAtTargetTest checks what happens at the target level. Whether
    IsFillCompleted stays TRUE afterwards is a different behavior, so it gets
    its own test:

    Used here by: UnitTests.
*)
FUNCTION_BLOCK FillCompletedPulsesOnceTest EXTENDS TestBase
VAR
    _Sequence : FillSequence;
END_VAR
(*
    FillCompletedPulsesOnceTest

    IsFillCompleted is TRUE on the scan the fill completes, and only that
    scan.
*)

METHOD PUBLIC Run
// Arrange: a fill that has just completed
_Sequence.TargetLevel := 80.0;
_Sequence.Level := 10.0;
_Sequence.Start();
_Sequence.CyclicLogic();
_Sequence.Level := 80.0;
_Sequence.CyclicLogic();
Check(_Sequence.IsFillCompleted, 'the fill completes');

// Act: one more scan
_Sequence.CyclicLogic();

// Assert
Check(NOT _Sequence.IsFillCompleted, 'IsFillCompleted is TRUE for one scan only');
