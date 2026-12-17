(*
    ABOUT THIS INTERFACE
    From the page "State", section "Structured Text / 2. The state and context
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    The two interfaces refer to each other, which is normal and compiles fine.

    Used here by: I_MachineState, MachineMode, StateBase, StateFaulted,
    StateRunning, StateStarting, StateStopped, StateStopping.
*)
INTERFACE I_MachineContext EXTENDS __SYSTEM.IQueryInterface

METHOD RequestTransition
VAR_INPUT
    NextState : I_MachineState;
END_VAR

// Requests, each TRUE for exactly one cycle
PROPERTY IsStartRequested : BOOL          // GET only   // GET

PROPERTY IsStopRequested  : BOOL          // GET only   // GET

PROPERTY IsResetRequested : BOOL          // GET only   // GET

PROPERTY IsFaultActive    : BOOL          // GET only   // GET

// Equipment the states may use
PROPERTY Conveyor         : I_Conveyor    // GET only   // GET

// The states, so that one state can name another
PROPERTY StoppedState     : I_MachineState  // GET only   // GET

PROPERTY StartingState    : I_MachineState  // GET only   // GET

PROPERTY RunningState     : I_MachineState  // GET only   // GET

PROPERTY StoppingState    : I_MachineState  // GET only   // GET

PROPERTY FaultedState     : I_MachineState  // GET only   // GET
