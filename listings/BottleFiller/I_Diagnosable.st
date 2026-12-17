INTERFACE I_Diagnosable EXTENDS __SYSTEM.IQueryInterface
(*
    I_Diagnosable

    What an HMI faceplate or an alarm list needs from any device: its name,
    whether it has a fault, and the fault as text. Every device implements it,
    so one fault summary can treat all devices alike.
*)

PROPERTY Name      : STRING   // GET

PROPERTY HasFault  : BOOL   // GET

PROPERTY FaultText : STRING   // GET
