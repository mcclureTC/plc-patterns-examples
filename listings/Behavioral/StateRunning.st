(*
    ABOUT THIS BLOCK
    From the page "State", section "Structured Text / 4. The states".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Role in the pattern: ConcreteState. The behavior of one state, and the
    decision about which state comes next.

    Each state is short, and everything about it is in one place.

    Used here by: MachineMode.
*)
FUNCTION_BLOCK StateRunning EXTENDS StateBase
(* Running: keeps running until a stop request. *)

METHOD PUBLIC Execute
VAR_INPUT
    Context : I_MachineContext;
END_VAR
IF Context.IsStopRequested THEN
    Context.RequestTransition(Context.StoppingState);
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := 'Running';
