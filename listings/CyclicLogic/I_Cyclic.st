(*
    ABOUT THIS INTERFACE
    From the page "CyclicLogic", section "Why a method, and why this name".
    https://mccluretc.github.io/GettingStarted/cyclic-logic/

    Best practices, rule 1 gives the other reasons: a body can't be documented
    in a library, can only be overridden all or nothing, and has no name to
    search for.

    The name is fixed for the same reason a body's name is: so that nobody has
    to look it up. Rule 3 asks for CyclicLogic on every block, not Run,
    Update, Execute, Poll or Cyclic. One name also makes one interface
    possible. Composite declares it:

    Nothing else in this project uses it.
*)
INTERFACE I_Cyclic EXTENDS __SYSTEM.IQueryInterface

// Called once per scan, by whoever owns this block's place in the call order.
METHOD CyclicLogic
