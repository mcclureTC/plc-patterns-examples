(*
    ABOUT THIS BLOCK
    From the page "State", section "Structured Text / 4. The states".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Role in the pattern: ConcreteState. The behavior of one state, and the
    decision about which state comes next.

    Each state is short, and everything about it is in one place.

    Used here by: MachineMode.
*)
FUNCTION_BLOCK StateStopping EXTENDS StateBase
VAR
    _TimeoutTimer : TON;
    _Timeout      : TIME := T#5S;
END_VAR
(*
    Stopping: stops the conveyor on entry, then waits for it to confirm
    it has stopped. Faults if that takes longer than _Timeout.
*)

METHOD PUBLIC OnEnter
VAR_INPUT
    Context : I_MachineContext;
END_VAR
_TimeoutTimer(IN := FALSE);
Context.Conveyor.Stop();

METHOD PUBLIC Execute
VAR_INPUT
    Context : I_MachineContext;
END_VAR
_TimeoutTimer(IN := TRUE, PT := _Timeout);

IF Context.Conveyor.IsStopped THEN
    Context.RequestTransition(Context.StoppedState);
ELSIF _TimeoutTimer.Q THEN
    Context.RequestTransition(Context.FaultedState);
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := 'Stopping';
