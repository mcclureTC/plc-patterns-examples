(*
    ABOUT THIS INTERFACE
    From the page "State", section "Structured Text / 2. The state and context
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Role in the pattern: State. What every state implements: OnEnter, Execute,
    OnExit, Name.

    The two interfaces refer to each other, which is normal and compiles fine.

    Used here by: I_MachineContext, MachineMode, StateBase.
*)
INTERFACE I_MachineState EXTENDS __SYSTEM.IQueryInterface

METHOD OnEnter
VAR_INPUT
    Context : I_MachineContext;
END_VAR

METHOD Execute
VAR_INPUT
    Context : I_MachineContext;
END_VAR

METHOD OnExit
VAR_INPUT
    Context : I_MachineContext;
END_VAR

PROPERTY Name : STRING      // GET only   // GET
