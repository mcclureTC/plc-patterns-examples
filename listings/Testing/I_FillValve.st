(*
    ABOUT THIS INTERFACE
    From the page "Proxy", section "Structured Text / 1. The subject
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/
    This copy is the complete version, from the BottleFiller machine example.

    Role in the pattern: Subject. What the Client uses, real or not.

    I_FillValve as it stands after the Interface Segregation page, unchanged.
    Its contract, from the Liskov page, matters here: Open() may take many
    cycles and has no effect while the valve is faulted, and Close() must
    always be honored.

    Used here by: I_ValveRig, NoFeedbackValve, NoFeedbackValveRig,
    SolenoidValve, SolenoidValveRig, ValveCloseIsHonoredTest,
    ValveDoesNotClaimOpenEarlyTest.
*)
INTERFACE I_FillValve EXTENDS I_Diagnosable
(*
    I_FillValve

    What a sequence needs from a valve: open it, close it, and read its
    confirmed position. IsOpen and IsClosed mean confirmed, not commanded, so
    both are FALSE while the valve moves. Close() must be honored in every
    state. Implemented by SolenoidValve (real), SimulatedValve, and
    FillValveRouter, which forwards to one of them.
*)

METHOD Open

METHOD Close

PROPERTY IsOpen : BOOL   // GET

PROPERTY IsClosed : BOOL   // GET
