(*
    ABOUT THIS PROGRAM
    From the page "Contract tests", section "Running them against every
    valve".
    https://mccluretc.github.io/Testing/contract-tests/

    What this example shows: Write the tests once, against the interface, and
    run them against every function block that implements it. A block that
    fails them breaks code that relies on the interface, however well it works
    on its own.

    Each combination of contract test and valve is its own instance, with its
    own rig. Two tests sharing a rig would share a valve, and the second would
    start from wherever the first left it.
*)
PROGRAM ValveContractTests
VAR
    SolenoidRigA      : SolenoidValveRig;
    SolenoidRigB      : SolenoidValveRig;
    NoFeedbackRigA    : NoFeedbackValveRig;
    NoFeedbackRigB    : NoFeedbackValveRig;

    SolenoidEarly     : ValveDoesNotClaimOpenEarlyTest(Rig := SolenoidRigA);
    SolenoidClose     : ValveCloseIsHonoredTest(Rig := SolenoidRigB);
    NoFeedbackEarly   : ValveDoesNotClaimOpenEarlyTest(Rig := NoFeedbackRigA);
    NoFeedbackClose   : ValveCloseIsHonoredTest(Rig := NoFeedbackRigB);

    HasRun            : BOOL;
    AllPassed         : BOOL;
END_VAR

IF NOT HasRun THEN
    HasRun := TRUE;
    SolenoidEarly.Run();
    SolenoidClose.Run();
    NoFeedbackEarly.Run();
    NoFeedbackClose.Run();
    AllPassed := SolenoidEarly.HasPassed AND SolenoidClose.HasPassed
                 AND NoFeedbackEarly.HasPassed AND NoFeedbackClose.HasPassed;
END_IF
