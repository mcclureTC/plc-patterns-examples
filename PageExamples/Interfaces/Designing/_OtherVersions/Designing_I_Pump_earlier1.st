(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of I_Pump, from the page "Designing and evolving
    interfaces", section "Splitting an interface without breaking anything".
    The project compiles a different version of the same name, and a PLC
    project can hold only one.

    Suppose a project has a header interface for its pumps, used everywhere:
*)

INTERFACE I_Pump EXTENDS __SYSTEM.IQueryInterface

METHOD Start

METHOD Stop

PROPERTY IsRunning : BOOL   // GET

METHOD SetSpeed
VAR_INPUT
    Speed : REAL;      // percent
END_VAR

PROPERTY ActualSpeed : REAL   // GET

PROPERTY Name : STRING   // GET

PROPERTY HasFault : BOOL   // GET

PROPERTY FaultText : STRING   // GET

METHOD Reset

PROPERTY OperatingHours : LREAL   // GET
