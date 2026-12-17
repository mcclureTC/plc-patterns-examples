(*
    ABOUT THIS BLOCK
    From the page "Intro to unit testing", section "Arrange, act, assert /
    Act: do one thing".
    https://mccluretc.github.io/Testing/intro-unit-testing/

    - One action per test. If a test acts, asserts, then acts again and
      asserts again, it's two tests. Split it, and each failure tells you
      which behavior broke.
    - On a PLC, one call to CyclicLogic() is one scan. A block that works
      across scans is tested by calling CyclicLogic() once for every scan you
      want, changing its inputs in between, exactly as the task and the I/O
      update would. A whole sequence runs this way in one PLC cycle. Several
      scans can still be one action, as long as together they're the one
      behavior being tested.

    This test runs FillSequence, from the Single Responsibility page, through
    two scans, and confirms its starting point at the end of arrange:

    Used here by: MAIN.
*)
{ attribute 'Name'     := 'The valve is released at the target level' }
{ attribute 'Category' := 'Filling station/Fill sequence' }
{ attribute 'Timeout'  := 't#5s' }
FUNCTION_BLOCK Test_FillStopsAtTarget EXTENDS FB_TestCaseBase
VAR
    _Sequence     : FillSequence;
    _ActualStep   : E_FillStep;
    _ExpectedStep : E_FillStep;
END_VAR
(*
    Test_FillStopsAtTarget

    The valve is released, and the fill reported complete, on the scan the
    level reaches the target.
*)

// Arrange: a fill in progress
_Sequence.TargetLevel := 80.0;
_Sequence.Level := 10.0;
_Sequence.Start();
_Sequence.CyclicLogic();                       // scan 1: Idle -> Filling
AssertTrue(bCondition := _Sequence.ShouldOpenValve, sMessage := 'the valve is requested open while filling');

// Act: the tank reaches the target
_Sequence.Level := 80.0;
_Sequence.CyclicLogic();                       // scan 2: Filling -> Done

// Assert
AssertFalse(bCondition := _Sequence.ShouldOpenValve, sMessage := 'the valve is released at the target level');
AssertTrue(bCondition := _Sequence.IsFillCompleted, sMessage := 'the fill is reported complete');

_ActualStep := _Sequence.CurrentStep;
_ExpectedStep := E_FillStep.Done;
AssertEqual(anyActual := _ActualStep, anyExpected := _ExpectedStep, sMessage := 'the sequence is in Done');

Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;                    // nothing to release; required for Fast Mode
