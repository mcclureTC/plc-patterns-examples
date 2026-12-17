(*
    ABOUT THIS INTERFACE
    From the page "Interfaces, inheritance and composition", section "Using
    both: an abstract base behind an interface".
    https://mccluretc.github.io/Interfaces/vs-inheritance/

    The usual answer is not one or the other, but both, arranged so that
    callers see only the interface:

    Nothing else in this project uses it.
*)
INTERFACE I_Actuator EXTENDS I_Diagnosable
// what callers need: extend, retract, where it is
