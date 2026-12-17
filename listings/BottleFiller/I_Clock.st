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
