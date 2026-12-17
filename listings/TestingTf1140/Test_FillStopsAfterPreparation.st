(*
    ABOUT THIS BLOCK
    From the page "Running tests with TF1140", section "Preparations".
    https://mccluretc.github.io/Testing/tf1140/

    When several tests start from the same situation, the arranging can move
    into a preparation: a function block that extends FB_TestPrepBase, brings
    the code under test into a known state, and calls SucceedPreparation(). A
    test case that extends FB_TestCaseBasePrep is given the preparation when
    it's declared, and its body only runs once the preparation has succeeded.

    The check at the end of arrange in Test_FillStopsAtTarget, on Intro to
    unit testing ("the valve is requested open while filling"), is exactly
    what a preparation is for. Here it is, moved out. The preparation and the
    test both need the same FillSequence, so it lives in a global list in the
    test project:

    Used here by: MAIN.
*)
{ attribute 'Name'     := 'The valve is released at the target level (prepared)' }
{ attribute 'Category' := 'Filling station/Fill sequence' }
{ attribute 'Timeout'  := 't#5s' }
FUNCTION_BLOCK Test_FillStopsAfterPreparation EXTENDS FB_TestCaseBasePrep
(*
    Test_FillStopsAfterPreparation

    Prep_FillInProgress has already started the fill. This test only holds
    what it's about: the level reaches the target.
*)

GVL_FillFixture.FillFixture.Level := 80.0;
GVL_FillFixture.FillFixture.CyclicLogic();

AssertFalse(bCondition := GVL_FillFixture.FillFixture.ShouldOpenValve,
            sMessage := 'the valve is released at the target level');
AssertTrue(bCondition := GVL_FillFixture.FillFixture.IsFillCompleted,
           sMessage := 'the fill is reported complete');
Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;                    // nothing to release; required for Fast Mode
