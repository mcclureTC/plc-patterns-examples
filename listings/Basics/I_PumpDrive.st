(*
    ABOUT THIS INTERFACE
    From the page "Interfaces on a PLC", section "What an interface is".
    https://mccluretc.github.io/Interfaces/basics/

    An interface lists what a caller can do with a block, and nothing about
    how the block does it. It has two kinds of member:

    - Methods: what a caller can tell the block to do. A method can take
      inputs and return a value, like any other method.
    - Properties: what a caller can ask the block, or set on it. Each property
      has a GET, a SET, or both.

    Nothing else in this project uses it.
*)
INTERFACE I_PumpDrive EXTENDS __SYSTEM.IQueryInterface

// Start running at the last speed set. Ignored while already running.
METHOD Start

// Stop, and stay stopped until the next Start.
METHOD Stop

// Run at this speed from now on: 0 to 100 percent of the drive's maximum.
// Returns FALSE, and changes nothing, when Speed is out of range.
METHOD SetSpeed : BOOL
VAR_INPUT
    Speed : REAL;
END_VAR

// TRUE once the drive confirms it's running. FALSE from the scan Stop() is called.
PROPERTY IsRunning : BOOL   // GET

// TRUE while the drive has an active fault.
PROPERTY HasFault : BOOL   // GET
