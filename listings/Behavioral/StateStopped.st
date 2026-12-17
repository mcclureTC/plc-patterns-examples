(*
    ABOUT THIS BLOCK
    From the page "State", section "Structured Text / 4. The states".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Role in the pattern: ConcreteState. The behavior of one state, and the
    decision about which state comes next.

    Each state is short, and everything about it is in one place.

    Used here by: MachineMode.
*)
FUNCTION_BLOCK StateStopped EXTENDS StateBase
(* Stopped: waits for a start request while no fault is active. *)

METHOD PUBLIC Execute
VAR_INPUT
    Context : I_MachineContext;
END_VAR
IF Context.IsStartRequested AND NOT Context.IsFaultActive THEN
    Context.RequestTransition(Context.StartingState);
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := 'Stopped';
