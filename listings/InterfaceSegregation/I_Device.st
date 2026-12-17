(*
    ABOUT THIS INTERFACE
    From the page "I: Interface Segregation", section "Combining small
    interfaces".
    https://mccluretc.github.io/SOLID/interface-segregation/

    When the same set of interfaces always travels together, an interface can
    extend several others:

    Nothing else in this project uses it.
*)
INTERFACE I_Device EXTENDS I_Diagnosable, I_Resettable
