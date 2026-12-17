(*
    ABOUT THIS INTERFACE
    From the page "Refactoring: one valve, three kinds", section "Step 3: Give
    what differs a block of its own".
    https://mccluretc.github.io/GettingStarted/refactoring-a-valve/

    What differs between the three kinds is the answer to one question: has
    the valve reached the position it was commanded to? That question becomes
    an interface of its own:

    Used here by: NoSwitchPosition, OpenSwitchPosition, SolenoidValve,
    TwoSwitchPosition.
*)
INTERFACE I_ValvePosition EXTENDS __SYSTEM.IQueryInterface

// Has the valve reached the position it was commanded to?
METHOD IsReached : BOOL
VAR_INPUT
    CommandedOpen : BOOL;     // the command
    CommandedFor  : LTIME;    // how long ago it was given
END_VAR
