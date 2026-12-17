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
