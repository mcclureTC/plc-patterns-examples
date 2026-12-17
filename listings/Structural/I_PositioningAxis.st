(*
    ABOUT THIS INTERFACE
    From the page "Facade", section "A second facade: a simple axis".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/

    The catalog describes Facade as "a simple front for a complicated motion
    library", and that's the other place it earns its keep. A PLCopen motion
    library such as Tc2_MC2 gives you a block per operation (MC_Power,
    MC_Home, MC_MoveAbsolute, MC_Halt, MC_Reset) and an axis reference that
    all of them share. Each block has its own execute input, busy, done and
    error outputs, and its own rules about what may run while another is
    active.

    Most of a machine's axes need five things: enable, home, move to a
    position, stop, and reset a fault. A facade gives exactly that:

    Nothing else in this project uses it.
*)
INTERFACE I_PositioningAxis EXTENDS I_Diagnosable

METHOD Enable

METHOD Home

METHOD MoveTo
VAR_INPUT
    Position : LREAL;     // mm
    Velocity : LREAL;     // mm/s
END_VAR

METHOD Stop

METHOD Reset

PROPERTY IsReady : BOOL         // GET: enabled, homed, no fault, not moving   // GET

PROPERTY IsBusy : BOOL          // GET: homing or moving   // GET

PROPERTY Position : LREAL       // GET: actual position, mm   // GET
