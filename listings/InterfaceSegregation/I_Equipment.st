(*
    ABOUT THIS INTERFACE
    From the page "I: Interface Segregation", section "The usual version".
    https://mccluretc.github.io/SOLID/interface-segregation/

    The filling station now has a valve, a pump and a level sensor, and
    someone decides every device should share one interface so they can all be
    handled the same way:

    The pump can do most of this. The valve can't:

    Nothing else in this project uses it: it is the version the page starts
    from, kept so it can be compared with what replaces it.
*)
INTERFACE I_Equipment EXTENDS __SYSTEM.IQueryInterface

METHOD Start

METHOD Stop

METHOD Reset

METHOD SetSpeed : BOOL
VAR_INPUT
    Speed : REAL;
END_VAR

METHOD Home : BOOL

PROPERTY IsRunning      : BOOL   // GET

PROPERTY HasFault       : BOOL   // GET

PROPERTY FaultText      : STRING   // GET

PROPERTY OperatingHours : LREAL   // GET

PROPERTY Temperature    : REAL   // GET
