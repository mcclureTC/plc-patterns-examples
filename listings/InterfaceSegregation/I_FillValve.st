(*
    ABOUT THIS INTERFACE
    From the page "I: Interface Segregation", section "Applying it".
    https://mccluretc.github.io/SOLID/interface-segregation/

    One thing to watch: I_FillValve from the Liskov page already declares
    HasFault, and so does I_Diagnosable. A valve implementing both would have
    one property satisfying two contracts, with nothing saying which. Declare
    each member once. Here, I_FillValve extends I_Diagnosable and drops its
    own HasFault:

    Nothing else in this project uses it.
*)
INTERFACE I_FillValve EXTENDS I_Diagnosable

METHOD Open

METHOD Close

PROPERTY IsOpen : BOOL   // GET

PROPERTY IsClosed : BOOL
// HasFault, Name and FaultText now come from I_Diagnosable   // GET
