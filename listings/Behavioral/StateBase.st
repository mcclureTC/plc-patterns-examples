(*
    ABOUT THIS BLOCK
    From the page "State", section "Structured Text / 3. A base for the
    states".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Most states do nothing on entry or exit. A base FB with empty methods
    saves writing them five times. Derived states override only what they
    need.

    Used here by: StateFaulted, StateRunning, StateStarting, StateStopped,
    StateStopping.
*)
FUNCTION_BLOCK StateBase IMPLEMENTS I_MachineState
(*
    StateBase

    Common base for machine states. OnEnter and OnExit do nothing by default,
    so a state overrides only the methods it needs.
*)

METHOD PUBLIC OnEnter
VAR_INPUT
    Context : I_MachineContext;
END_VAR
// nothing by default

METHOD PUBLIC Execute
VAR_INPUT
    Context : I_MachineContext;
END_VAR
// nothing by default

METHOD PUBLIC OnExit
VAR_INPUT
    Context : I_MachineContext;
END_VAR
// nothing by default

PROPERTY PUBLIC Name : STRING
GET: Name := 'Unnamed';
