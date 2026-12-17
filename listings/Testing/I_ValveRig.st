(*
    ABOUT THIS INTERFACE
    From the page "Contract tests", section "Giving the test a valve, and its
    world".
    https://mccluretc.github.io/Testing/contract-tests/

    A contract test can't declare the valve it tests; that's the whole point.
    It's given one. But a valve alone isn't enough: something has to play the
    hardware, moving the feedback switch when the coil is energized, and
    that's different for every kind of valve.

    So each valve gets a small rig: a block that owns one valve and simulates
    the world around it. Every rig implements the same interface:

    Used here by: NoFeedbackValveRig, SolenoidValveRig,
    ValveCloseIsHonoredTest, ValveDoesNotClaimOpenEarlyTest.
*)
INTERFACE I_ValveRig EXTENDS __SYSTEM.IQueryInterface

METHOD CyclicLogic                 // one scan: the valve runs, then the simulated hardware responds

PROPERTY Valve : I_FillValve       // GET: the valve under test   // GET
