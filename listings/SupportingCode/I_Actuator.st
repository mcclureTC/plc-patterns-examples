(*
    ABOUT THIS INTERFACE
    From the page "Template Method", section "Structured Text / 1. The
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/template-method/
    This copy is the complete version, from the BottleFiller machine example.

    Code that uses an actuator depends on this, and on nothing else. It reuses
    I_Diagnosable and I_Resettable from the Interface Segregation page, so
    HasFault, FaultText, Name and Reset() are declared once.

    Used here by: ActuatorBase, ActuatorRouter, ClampedPickAndPlaceSequence,
    PickAndPlaceSequence.
*)
INTERFACE I_Actuator EXTENDS I_Diagnosable, I_Resettable
(*
    I_Actuator

    A two-position actuator: a cylinder, a gripper, a clamp. Extend() and
    Retract() request a move; IsExtended and IsRetracted report the confirmed
    position. A sequence is given I_Actuator and never knows which kind it
    moves. ActuatorBase holds what all kinds share.
*)

METHOD Extend

METHOD Retract

PROPERTY IsExtended : BOOL   // GET

PROPERTY IsRetracted : BOOL   // GET
