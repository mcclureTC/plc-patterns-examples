(*
    ABOUT THIS INTERFACE
    From the page "Interfaces on a PLC", section "Upcasting, downcasting and
    cross-casting".
    https://mccluretc.github.io/Interfaces/basics/

    Role in the pattern: Cross-cast. __QUERYINTERFACE | On the machine | Yes

    The examples in this section use three interfaces and one block:

    Nothing else in this project uses it.
*)
INTERFACE I_Resettable EXTENDS __SYSTEM.IQueryInterface    // Reset; unrelated to the other two
