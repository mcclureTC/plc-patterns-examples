(*
    ABOUT THIS INTERFACE
    From the page "Execute / Busy / Done / Error", section "The machine
    problem".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The Facade page put a SlaveStatus block in front of each EtherCAT
    terminal. One of its parts verifies the terminal's CoE parameters: it
    reads each one back from the terminal and compares it with what this
    machine needs. The facade only knew it through an interface:

    Used here by: ConfigurationSpy.
*)
INTERFACE I_SlaveConfiguration EXTENDS I_Diagnosable

METHOD StartVerification            // read the CoE parameters back and compare; takes many cycles

PROPERTY IsBusy : BOOL              // GET: a verification is running   // GET

PROPERTY IsVerified : BOOL          // GET: the last verification found every parameter as expected   // GET
