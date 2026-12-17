(*
    ABOUT THIS INTERFACE
    From the page "Mediator", section "Structured Text / 1. The interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    A station reports the cycle number it has finished, not a Done flag. A
    flag left over from the last cycle looks exactly like one set in this
    cycle; a number can't be mistaken. The mediator compares it with its own
    Cycle.

    Used here by: IndexCoordinator, IndexTableDrive, IndexerFake.
*)
INTERFACE I_Indexer EXTENDS I_Diagnosable

// Request one index step. The table leaves position, turns, and stops in
// the next position.
METHOD Index

PROPERTY IsInPosition : BOOL   // GET: stopped in a position, not moving   // GET
