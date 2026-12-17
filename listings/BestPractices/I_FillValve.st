(*
    ABOUT THIS INTERFACE
    From the page "Best practices", section "Interfaces / 10. Every interface
    extends __SYSTEM.IQueryInterface".
    https://mccluretc.github.io/GettingStarted/best-practices/

    It costs nothing, and it's what makes __QUERYINTERFACE work later, when
    code holding one interface needs to ask whether the block behind it also
    supports another. Adding it afterwards means touching every interface.

    Nothing else in this project uses it.
*)
INTERFACE I_FillValve EXTENDS __SYSTEM.IQueryInterface
