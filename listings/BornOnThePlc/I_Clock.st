(*
    ABOUT THIS INTERFACE
    From the page "Testing time", section "3. Inject a clock".
    https://mccluretc.github.io/Testing/testing-time/
    This copy is the complete version, from the BottleFiller machine example.

    When the exact duration matters, make the clock a dependency. Blocks that
    measure time ask an interface what time it is, instead of running their
    own TON:

    Used here by: AlarmWatcher, DrainTankCommand, DropoutHold, FakeClock,
    FlushLineCommand, SimulatedValve, TankModel, TaskClock.
*)
INTERFACE I_Clock EXTENDS __SYSTEM.IQueryInterface
(*
    I_Clock

    The time a block works with. A block that measures time is given an
    I_Clock through FB_init instead of reading the system time. The machine
    passes TaskClock, which advances once per scan; a test passes FakeClock,
    which it sets itself, so a two-second timeout is tested without waiting
    two seconds. A block compares two readings of Now to measure a duration.
*)

PROPERTY Now : LTIME   // GET
