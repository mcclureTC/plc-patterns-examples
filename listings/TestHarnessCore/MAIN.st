(*
    ABOUT THIS PROGRAM
    From the page "TestHarnessCore, an add-on to TF1140", section "Registering
    the tests".
    https://mccluretc.github.io/Testing/test-harness-core/

    What this example shows: TF1140 runs the tests. TestHarnessCore is a small
    open-source library that adds what TF1140 leaves out: a comparison that
    says how two values differ, a wait counted in scans, and a way to say a
    test couldn't run.

    Nothing here is new. The tests are declared and run as on the TF1140 page:
*)
PROGRAM MAIN
VAR
    ValveOpens  : TEST_ValveOpensWithFeedback;
    ValveFaults : TEST_ValveFaultsWithoutFeedback;
END_VAR

Tc3_PlcTestFramework.F_CallTestController();
