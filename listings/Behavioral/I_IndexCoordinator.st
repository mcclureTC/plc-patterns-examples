(*
    ABOUT THIS INTERFACE
    From the page "Mediator", section "Structured Text / 1. The interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    Role in the pattern: Mediator. What a colleague may ask the mediator.

    Used here by: IndexCoordinator, PressStation.
*)
INTERFACE I_IndexCoordinator EXTENDS __SYSTEM.IQueryInterface

// The current table cycle. Increases by one each time the table stops in position.
PROPERTY Cycle : UDINT   // GET

// TRUE while the table is stopped in position and the stations may work.
PROPERTY MayWork : BOOL   // GET
