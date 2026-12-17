(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Test doubles / SimulatedScale".
    https://mccluretc.github.io/GettingStarted/supporting-code/

    A weight set by a test, for the Strategy page's FillByWeightTest.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK SimulatedScale IMPLEMENTS I_WeightSensor
VAR
    _Weight  : REAL;
    _IsValid : BOOL := TRUE;
END_VAR
(*
    SimulatedScale

    A weight set by a test or a simulation, like SimulatedLevelSensor on
    the Open/Closed page.
*)

METHOD PUBLIC SetWeight
VAR_INPUT
    Value : REAL;                    // kg
END_VAR
_Weight := Value;

METHOD PUBLIC SetValid
VAR_INPUT
    Value : BOOL;
END_VAR
_IsValid := Value;

PROPERTY PUBLIC Weight : REAL
GET: Weight := _Weight;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsValid;
