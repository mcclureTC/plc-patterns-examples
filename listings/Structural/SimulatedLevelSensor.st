(*
    ABOUT THIS BLOCK
    From the page "O: Open/Closed", section "Applying it".
    https://mccluretc.github.io/SOLID/open-closed/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Describe what the rest of the program needs from a level sensor, as an
    interface:

    Used here by: DropoutHoldRidesThroughShortDropoutsTest,
    FilteredLevelSeedsAfterDropoutTest.
*)
FUNCTION_BLOCK SimulatedLevelSensor IMPLEMENTS I_LevelSensor
VAR
    _Level   : REAL;
    _IsValid : BOOL := TRUE;
END_VAR
(* SimulatedLevelSensor: stands in for a real sensor during commissioning and tests. *)

METHOD PUBLIC SetLevel
VAR_INPUT
    Value : REAL;
END_VAR
_Level := LIMIT(0.0, Value, 100.0);

METHOD PUBLIC SetValid
VAR_INPUT
    Value : BOOL;
END_VAR
_IsValid := Value;

PROPERTY PUBLIC Level : REAL
GET: Level := _Level;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsValid;
