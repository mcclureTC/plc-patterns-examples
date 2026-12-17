(*
    ABOUT THIS INTERFACE
    From the page "Interfaces on a PLC", section "Upcasting, downcasting and
    cross-casting".
    https://mccluretc.github.io/Interfaces/basics/

    Role in the pattern: Upcast. Plain assignment | By the compiler | No

    The examples in this section use three interfaces and one block:

    Used here by: I_FillValve.
*)
INTERFACE I_Diagnosable EXTENDS __SYSTEM.IQueryInterface   // Name, HasFault, FaultText
