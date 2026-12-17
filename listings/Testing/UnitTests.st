(*
    ABOUT THIS PROGRAM
    From the page "Anatomy of a test", section "Check(): the smallest possible
    framework".
    https://mccluretc.github.io/Testing/anatomy/

    What this example shows: A test sets up a situation, runs the block
    through it, and checks what came out. On a PLC, "runs it" means calling
    CyclicLogic() once for every scan you want to simulate.

    Two details are worth copying into whatever you use:

    - HasPassed needs at least one check. A test that checked nothing hasn't
      passed; usually it means a branch never ran. Real frameworks treat that
      as an error for the same reason.
    - The message states the expectation. When it appears in a failure report,
      'the valve is released at the target level' tells the reader what's
      wrong without opening the test.

    Every test on the framework-neutral pages of this section, and in the
    pattern pages' Testing it sections, inherits Check() from TestBase. The
    TF1140 pages use TF1140's assertions instead.

    A program runs the tests and collects the result:
*)
PROGRAM UnitTests
VAR
    FillStops      : FillStopsAtTargetTest;
    CompletedPulse : FillCompletedPulsesOnceTest;
    HasRun         : BOOL;
    AllPassed      : BOOL;
END_VAR

IF NOT HasRun THEN
    HasRun := TRUE;
    FillStops.Run();
    CompletedPulse.Run();
    AllPassed := FillStops.HasPassed AND CompletedPulse.HasPassed;
END_IF
