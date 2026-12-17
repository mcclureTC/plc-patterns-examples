(*
    ABOUT THIS INTERFACE
    From the page "Combining interfaces", section "When two interfaces use the
    same name / Declare each member once".
    https://mccluretc.github.io/Interfaces/combining/

    The way to avoid all three cases is to give each promise one home. When
    two interfaces need the same member, it belongs in a third, smaller one,
    which both extend:

    Nothing else in this project uses it.
*)
INTERFACE I_FillValve EXTENDS I_Diagnosable

METHOD Open

METHOD Close

PROPERTY IsOpen : BOOL
// HasFault comes from I_Diagnosable; it isn't declared again here   // GET
