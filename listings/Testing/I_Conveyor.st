(*
    ABOUT THIS INTERFACE
    From the page "State", section "Structured Text / 1. The equipment
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/state/
    This project's pages use it without listing it, so it is copied here from
    that page.

    States control the conveyor through an interface, not through I/O
    variables. This is what lets you test the mode logic without hardware
    later on.

    Used here by: BeltConveyor, ConveyorDouble, ConveyorSpy, ConveyorStub,
    SimulatedConveyor.
*)
INTERFACE I_Conveyor EXTENDS __SYSTEM.IQueryInterface

METHOD Start

METHOD Stop

PROPERTY IsRunning : BOOL   // GET only   // GET

PROPERTY IsStopped : BOOL   // GET only   // GET
