(*
    ABOUT THIS INTERFACE
    From the page "Interfaces on a PLC", section "Upcasting, downcasting and
    cross-casting".
    https://mccluretc.github.io/Interfaces/basics/

    Role in the pattern: Upcast. Plain assignment | By the compiler | No

    The examples in this section use three interfaces and one block:

    Nothing else in this project uses it.
*)
INTERFACE I_FillValve EXTENDS I_Diagnosable                // adds Open, Close, IsOpen
