INTERFACE I_FillValve EXTENDS I_Diagnosable
(*
    I_FillValve

    What a sequence needs from a valve: open it, close it, and read its
    confirmed position. IsOpen and IsClosed mean confirmed, not commanded, so
    both are FALSE while the valve moves. Close() must be honored in every
    state. Implemented by SolenoidValve (real), SimulatedValve, and
    FillValveRouter, which forwards to one of them.
*)

METHOD Open

METHOD Close

PROPERTY IsOpen : BOOL   // GET

PROPERTY IsClosed : BOOL   // GET
