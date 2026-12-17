(*
    ABOUT THIS BLOCK
    From the page "Anatomy of a test", section "Arrange, act, assert".
    https://mccluretc.github.io/Testing/anatomy/

    Almost every test has the same three parts:

    1. Arrange: create the block and put it into the situation you want to
      test.
    2. Act: do the one thing the test is about.
    3. Assert: check that the block did what it should.

    Used here by: UnitTests.
*)
FUNCTION_BLOCK FillStopsAtTargetTest EXTENDS TestBase
VAR
    _Sequence : FillSequence;
END_VAR
(*
    FillStopsAtTargetTest

    The valve is released, and the fill reported complete, on the scan the
    level reaches the target.
*)

METHOD PUBLIC Run
// Arrange: a fill in progress
_Sequence.TargetLevel := 80.0;
_Sequence.Level := 10.0;
_Sequence.Start();
_Sequence.CyclicLogic();                       // scan 1: Idle -> Filling
Check(_Sequence.ShouldOpenValve, 'the valve is requested open while filling');

// Act: the tank reaches the target
_Sequence.Level := 80.0;
_Sequence.CyclicLogic();                       // scan 2: Filling -> Done

// Assert
Check(NOT _Sequence.ShouldOpenValve, 'the valve is released at the target level');
Check(_Sequence.IsFillCompleted, 'the fill is reported complete');
Check(_Sequence.CurrentStep = E_FillStep.Done, 'the sequence is in Done');
