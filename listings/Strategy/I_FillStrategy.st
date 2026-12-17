(*
    ABOUT THIS INTERFACE
    From the page "Strategy", section "Structured Text / 1. The strategy
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    Role in the pattern: Strategy. The interface every way of doing the job
    implements. It's all the Context knows.

    The contract is written where the next programmer will look for it.

    Used here by: FakeFillStrategy, FillByLevel, FillByVolume, FillByWeight,
    FillSequence, StrategyMain.
*)
INTERFACE I_FillStrategy EXTENDS __SYSTEM.IQueryInterface

// Prepare a new fill: take the starting measurement (tare, totalizer).
// Target is in this strategy's own unit; see Unit.
METHOD Start
VAR_INPUT
    Target : REAL;
END_VAR

// TRUE once the target is reached, until the next Start.
PROPERTY IsComplete : BOOL   // GET

// FALSE when the measurement can't be trusted (sensor fault, comms loss).
PROPERTY IsMeasurementValid : BOOL   // GET

// 0..100 % of the target, for the HMI.
PROPERTY Progress : REAL   // GET

// Unit of Target, for the HMI: '%', 'kg', 'L'.
PROPERTY Unit : STRING(8)   // GET

PROPERTY Name : STRING(32)   // GET
