(*
    ABOUT THIS INTERFACE
    From the page "L: Liskov Substitution", section "The contract".
    https://mccluretc.github.io/SOLID/liskov-substitution/

    The Open/Closed page let the sequence swap level sensors. Now do the same
    for the fill valve. Start by writing the contract down, in the interface
    itself, because that's where the next programmer will look:

    Used here by: NoFeedbackValve.
*)
INTERFACE I_FillValve EXTENDS __SYSTEM.IQueryInterface

// Request the valve to open. May take many cycles.
// Has no effect while HasFault is TRUE.
METHOD Open

// Request the valve to close. Must ALWAYS be honored,
// in every mode, fault or not.
METHOD Close

// TRUE only when the valve is confirmed fully open.
PROPERTY IsOpen : BOOL   // GET

// TRUE only when the valve is confirmed fully closed.
PROPERTY IsClosed : BOOL   // GET

// TRUE when the valve did not reach the requested position in time.
PROPERTY HasFault : BOOL   // GET
