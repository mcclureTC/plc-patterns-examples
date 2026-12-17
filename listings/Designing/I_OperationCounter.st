(*
    ABOUT THIS INTERFACE
    From the page "Designing and evolving interfaces", section "Adding a
    member".
    https://mccluretc.github.io/Interfaces/designing/

    Every block that implements an interface must implement every member, and
    a TwinCAT interface can't provide a default. So adding a member to an
    interface is a breaking change for every block that implements it.

    - Inside one project, that's often fine. The compiler lists every block
      that's now missing the member, and Implement interfaces adds it to each
      one. Fill them in, and test.
    - In a library that other projects use, it isn't fine. Every project that
      implements the interface stops compiling when it updates the library.
      Add a new interface for the new ability instead, and leave the old one
      alone:

    Nothing else in this project uses it.
*)
INTERFACE I_OperationCounter EXTENDS __SYSTEM.IQueryInterface

PROPERTY OpenCount : UDINT      // GET: how many times the valve has been commanded open   // GET
