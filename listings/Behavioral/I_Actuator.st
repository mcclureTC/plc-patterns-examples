(*
    ABOUT THIS INTERFACE
    From the page "Template Method", section "Structured Text / 1. The
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/template-method/

    Code that uses an actuator depends on this, and on nothing else. It reuses
    I_Diagnosable and I_Resettable from the Interface Segregation page, so
    HasFault, FaultText, Name and Reset() are declared once.

    Used here by: ActuatorBase, ActuatorSelector, ClampedPickAndPlaceSequence,
    NullActuator, PickAndPlaceSequence, PressStation.
*)
INTERFACE I_Actuator EXTENDS I_Diagnosable, I_Resettable

METHOD Extend

METHOD Retract

PROPERTY IsExtended : BOOL     // GET: at the extended end, confirmed and settled   // GET

PROPERTY IsRetracted : BOOL    // GET: at the retracted end, confirmed and settled   // GET
