(*
    ABOUT THIS PROGRAM
    From the page "Running tests with TF1140", section "Registering and
    running the tests".
    https://mccluretc.github.io/Testing/tf1140/

    What this example shows: TF1140 is Beckhoff's test framework for TwinCAT
    3. Test cases are function blocks in a PLC project; the TcTestClient runs
    them on a target and reports the results, on your desk or on a build
    server. The example covers setting up, running, and the features beyond a
    single test. Writing test cases, and the assertions, are on Intro to unit
    testing.

    These are the test cases of this example, and Test_FillStopsAtTarget from
    Intro to unit testing.

    Declaring an instance is what registers a test case: FB_TestCaseBase adds
    every instance to the test controller. The bodies are not called from the
    program; the controller calls them, one test at a time, when the
    TcTestClient asks.
*)
PROGRAM MAIN
VAR
    // Filling station
    FillStops      : Test_FillStopsAtTarget;
    ValveFaults    : Test_ValveFaultsWithoutFeedback;
    FillInProgress : Prep_FillInProgress;
    FillStopsAfter : Test_FillStopsAfterPreparation(FillInProgress);
END_VAR

Tc3_PlcTestFramework.F_CallTestController();
