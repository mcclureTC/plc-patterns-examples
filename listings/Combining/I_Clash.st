(*
    ABOUT THIS INTERFACE
    From the page "Combining interfaces", section "When two interfaces use the
    same name / When an interface extends two that conflict".
    https://mccluretc.github.io/Interfaces/combining/

    An interface can extend two interfaces that declare the same member, and
    the result depends on the signatures:

    - Same signature: no problem. The combined interface has one Reset(), and
      a block implements it once.
    - Different signatures: the combined interface still compiles, and that's
      the trap.

    Nothing else in this project uses it.
*)
INTERFACE I_Clash EXTENDS I_ResetA, I_ResetC      // compiles without a warning
