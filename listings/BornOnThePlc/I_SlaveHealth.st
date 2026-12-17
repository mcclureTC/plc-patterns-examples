(*
    ABOUT THIS INTERFACE
    From the page "Facade", section "Structured Text / 1. The subsystem
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Subsystem classes. Do the real work. They don't know
    the Facade exists.

    Each part already implements I_Diagnosable from the Interface Segregation
    page (Name, HasFault, FaultText). The health and configuration blocks each
    add what's specific to them:

    Used here by: AnalogInputChannel, EtherCatSlaveHealth, SlaveStatus.
*)
INTERFACE I_SlaveHealth EXTENDS I_Diagnosable

PROPERTY IsCommunicating : BOOL     // GET: valid process data from this slave in the last cycle   // GET
