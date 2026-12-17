(*
    ABOUT THIS BLOCK
    From the page "State", section "Structured Text / 4. The states".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Role in the pattern: ConcreteState. The behavior of one state, and the
    decision about which state comes next.

    Each state is short, and everything about it is in one place.

    Used here by: MachineMode.
*)
FUNCTION_BLOCK StateStarting EXTENDS StateBase
VAR
    _TimeoutTimer : TON;              // belongs to this state only
    _Timeout      : TIME := T#5S;
END_VAR
(*
    Starting: starts the conveyor on entry, then waits for it to confirm
    it is running. Faults if that takes longer than _Timeout.
*)

METHOD PUBLIC OnEnter
VAR_INPUT
    Context : I_MachineContext;
END_VAR
_TimeoutTimer(IN := FALSE);          // instances live forever: reset on every entry
Context.Conveyor.Start();

METHOD PUBLIC Execute
VAR_INPUT
    Context : I_MachineContext;
END_VAR
_TimeoutTimer(IN := TRUE, PT := _Timeout);

IF Context.IsStopRequested THEN
    Context.RequestTransition(Context.StoppingState);
ELSIF Context.Conveyor.IsRunning THEN
    Context.RequestTransition(Context.RunningState);
ELSIF _TimeoutTimer.Q THEN
    Context.RequestTransition(Context.FaultedState);
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := 'Starting';
