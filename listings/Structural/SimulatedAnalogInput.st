(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Test doubles /
    SimulatedAnalogInput".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    A signal set by a test or a simulation, for the Bridge page's devices.

    Used here by: TankLevelSensorScalesItsSignalTest.
*)
FUNCTION_BLOCK SimulatedAnalogInput IMPLEMENTS I_AnalogInput
VAR
    _Fraction : REAL;
    _IsValid  : BOOL := TRUE;
END_VAR
(*
    SimulatedAnalogInput

    A signal set by a test or a simulation. The fraction isn't limited to
    0.0..1.0, so a test can also try a signal that's out of range.
*)

METHOD PUBLIC SetFraction
VAR_INPUT
    Fraction : REAL;
END_VAR
_Fraction := Fraction;

METHOD PUBLIC SetValid
VAR_INPUT
    IsValid : BOOL;
END_VAR
_IsValid := IsValid;

PROPERTY PUBLIC Fraction : REAL
GET: Fraction := _Fraction;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsValid;
