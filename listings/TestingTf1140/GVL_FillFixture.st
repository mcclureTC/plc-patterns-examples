(*
    ABOUT THIS VARIABLE LIST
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

    Used here by: Prep_FillInProgress, Test_FillStopsAfterPreparation.
*)
{attribute 'qualified_only'}
VAR_GLOBAL
    FillFixture : FillSequence;     // shared by the preparation and the tests that use it
END_VAR
