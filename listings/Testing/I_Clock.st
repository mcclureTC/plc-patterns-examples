(*
    ABOUT THIS INTERFACE
    From the page "Testing time", section "3. Inject a clock".
    https://mccluretc.github.io/Testing/testing-time/

    When the exact duration matters, make the clock a dependency. Blocks that
    measure time ask an interface what time it is, instead of running their
    own TON:

    Used here by: Deadline, FakeClock, TaskClock.
*)
INTERFACE I_Clock EXTENDS __SYSTEM.IQueryInterface

PROPERTY Now : LTIME        // GET: time since an arbitrary start; only differences are meaningful   // GET
