(*
    ABOUT THIS INTERFACE
    From the page "Designing and evolving interfaces", section "Start from the
    caller / Write the contract down".
    https://mccluretc.github.io/Interfaces/designing/

    The compiler checks names and types. Everything else a caller relies on
    has to be written in the interface's comments, or it isn't part of the
    contract:

    Nothing else in this project uses it.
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
