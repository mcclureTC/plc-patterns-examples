(*
    ABOUT THIS INTERFACE
    From the page "OOP vocabulary", section "Interfaces / INTERFACE and
    IMPLEMENTS".
    https://mccluretc.github.io/GettingStarted/toolkit/

    An interface is a contract: a list of methods and properties with no
    implementation and no data. A block that implements the interface promises
    to provide all of them.

    Nothing else in this project uses it.
*)
INTERFACE I_Valve EXTENDS __SYSTEM.IQueryInterface

METHOD Open

METHOD Close

PROPERTY IsOpen : BOOL   // GET

PROPERTY HasFault : BOOL   // GET
