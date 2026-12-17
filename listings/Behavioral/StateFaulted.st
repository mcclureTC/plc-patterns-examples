(*
    ABOUT THIS BLOCK
    From the page "State", section "Structured Text / 4. The states".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Role in the pattern: ConcreteState. The behavior of one state, and the
    decision about which state comes next.

    Each state is short, and everything about it is in one place.

    Used here by: MachineMode.
*)
FUNCTION_BLOCK StateFaulted EXTENDS StateBase
(* Faulted: stops the conveyor on entry; leaves on reset once the fault has cleared. *)

METHOD PUBLIC OnEnter
VAR_INPUT
    Context : I_MachineContext;
END_VAR
Context.Conveyor.Stop();

METHOD PUBLIC Execute
VAR_INPUT
    Context : I_MachineContext;
END_VAR
IF Context.IsResetRequested AND NOT Context.IsFaultActive THEN
    Context.RequestTransition(Context.StoppedState);
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := 'Faulted';
