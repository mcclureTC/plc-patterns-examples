(*
    ABOUT THIS INTERFACE
    From the page "Proxy", section "Structured Text / 1. The subject
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/

    Role in the pattern: Subject. What the Client uses, real or not.

    I_FillValve as it stands after the Interface Segregation page, unchanged.
    Its contract, from the Liskov page, matters here: Open() may take many
    cycles and has no effect while the valve is faulted, and Close() must
    always be honored.

    Used here by: FakeValve, FillSequence, GuardedValve, ManualValvePanel,
    SolenoidValve.
*)
INTERFACE I_FillValve EXTENDS I_Diagnosable

METHOD Open

METHOD Close

PROPERTY IsOpen : BOOL   // GET

PROPERTY IsClosed : BOOL
// HasFault, Name and FaultText come from I_Diagnosable   // GET
