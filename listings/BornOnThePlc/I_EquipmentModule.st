(*
    ABOUT THIS INTERFACE
    From the page "Equipment modules", section "Structured Text / 1. The
    equipment module interface".
    https://mccluretc.github.io/DesignPatterns/patterns/equipment-modules/

    IsCycleDone is not "the sequence is in its Done step". A sequence that
    finished the last bottle is still at Done when the machine asks for the
    next one, so a machine that waited for Done would see it at once and move
    on. The module answers FALSE from the moment a cycle is requested until
    that cycle has finished.

    Used here by: FakeEquipmentModule, FillingModule, LineModule,
    PickAndPlaceModule.
*)
INTERFACE I_EquipmentModule EXTENDS I_Diagnosable

METHOD StartCycle                   // one cycle; taken up as soon as the module is ready

PROPERTY IsCycleDone : BOOL   // GET
