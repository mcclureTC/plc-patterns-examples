(*
    ABOUT THIS INTERFACE
    From the page "Facade", section "Structured Text / 1. The subsystem
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/

    Role in the pattern: Subsystem classes. Do the real work. They don't know
    the Facade exists.

    Each part already implements I_Diagnosable from the Interface Segregation
    page (Name, HasFault, FaultText). The health and configuration blocks each
    add what's specific to them:

    Used here by: CoeVerification, ConfigurationSpy, SlaveStatus.
*)
INTERFACE I_SlaveConfiguration EXTENDS I_Diagnosable

METHOD StartVerification            // read the CoE parameters back and compare; takes many cycles

PROPERTY IsBusy : BOOL              // GET: a verification is running   // GET

PROPERTY IsVerified : BOOL          // GET: the last verification found every parameter as expected   // GET
