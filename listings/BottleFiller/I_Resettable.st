INTERFACE I_Resettable EXTENDS __SYSTEM.IQueryInterface
(*
    I_Resettable

    Implemented by devices whose faults can be reset. It is separate from
    I_Diagnosable so that a device with nothing to reset doesn't need an empty
    Reset().
*)

METHOD Reset
