(*
    ABOUT THIS INTERFACE
    From the page "Refactoring: one valve, three kinds", section "Step 2: Put
    an interface in front".
    https://mccluretc.github.io/GettingStarted/refactoring-a-valve/

    Nothing that uses a valve needs to know how it's built. It needs to
    command it and ask about it. That's an interface:

    Used here by: SolenoidValve.
*)
INTERFACE I_Valve EXTENDS I_Cyclic

// Drive the valve open, or closed.
METHOD Open

METHOD Close

// Clear a fault. The position check gets its full delay again.
METHOD Reset

// Commanded open, and the valve has got there.
PROPERTY IsOpen : BOOL   // GET

// Commanded closed, and the valve has got there.
PROPERTY IsClosed : BOOL   // GET

// The valve didn't reach the commanded position within the fault delay.
PROPERTY HasFault : BOOL   // GET
