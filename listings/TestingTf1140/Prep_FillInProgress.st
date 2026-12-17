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
FUNCTION_BLOCK Prep_FillInProgress EXTENDS FB_TestPrepBase
(*
    Prep_FillInProgress

    Brings GVL_FillFixture.FillFixture to Filling, with the valve requested open.
*)

GVL_FillFixture.FillFixture.TargetLevel := 80.0;
GVL_FillFixture.FillFixture.Level := 10.0;
GVL_FillFixture.FillFixture.Start();
GVL_FillFixture.FillFixture.CyclicLogic();
AssertTrue(bCondition := GVL_FillFixture.FillFixture.ShouldOpenValve,
           sMessage := 'the preparation could not start a fill');
SucceedPreparation();
