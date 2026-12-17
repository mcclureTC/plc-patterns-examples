(*
    ABOUT THIS TYPE
    From the page "FB_init in detail", section "FB_init, call_after_init and
    Initialize / Dependencies in FB_init, parameters in Initialize".
    https://mccluretc.github.io/GettingStarted/fb-init/

    The timing makes the split practical as well as tidy:

    - FB_init can't wait. It runs before the tasks start, so it can't read a
      file or wait for anything else to be ready.
    - Persistent values aren't there yet. TwinCAT restores retained and
      persistent values after FB_init, just before the first scan. Initialize
      runs in a task cycle, when they have been.
    - Initialize can be called again. New parameters can be loaded without a
      download, and an online change keeps them, because the copy carries the
      instance's data across.
    - Tests get both. A test injects its fakes once, through FB_init, then
      calls Initialize with whichever parameters each case needs.

    The valve from The signature takes its I/O in FB_init, and its fault delay
    in Initialize:

    Nothing else in this project uses it.
*)
TYPE ST_ValveParameters :
STRUCT
    FaultDelay : TIME;    // how long to wait for the feedback switch before faulting
END_STRUCT
END_TYPE
