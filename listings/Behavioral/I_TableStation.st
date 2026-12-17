(*
    ABOUT THIS INTERFACE
    From the page "Mediator", section "Structured Text / 1. The interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    Role in the pattern: Colleague. What the mediator may ask a colleague.

    Used here by: IndexCoordinator, PressStation, TableStationStub.
*)
INTERFACE I_TableStation EXTENDS I_Diagnosable

// The last cycle whose work this station has finished, with its tooling
// clear of the table. The table never turns before every station reports
// the current cycle here.
PROPERTY DoneCycle : UDINT   // GET
