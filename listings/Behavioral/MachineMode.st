(*
    ABOUT THIS BLOCK
    From the page "State", section "Structured Text / 5. The context".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    Role in the pattern: Context. Holds the current state, runs it, and
    applies transitions.

    The context is the only code that changes _CurrentState. Commands arrive
    through methods and are held until the next CyclicLogic() call, which runs
    the same three steps in the same order every cycle.

    Used here by: MachineModeTest, StateMain.
*)
FUNCTION_BLOCK MachineMode IMPLEMENTS I_MachineContext
VAR
    // One instance per state, declared up front: no dynamic allocation
    _Stopped          : StateStopped;
    _Starting         : StateStarting;
    _Running          : StateRunning;
    _Stopping         : StateStopping;
    _Faulted          : StateFaulted;

    _CurrentState     : I_MachineState;
    _PendingState     : I_MachineState;
    _Conveyor         : I_Conveyor;

    _IsStartRequested : BOOL;
    _IsStopRequested  : BOOL;
    _IsResetRequested : BOOL;
    _IsFaultActive    : BOOL;
    _IsConfigured     : BOOL;
    _IsInitialized    : BOOL;
END_VAR
(*
    MachineMode

    Runs the machine's mode states: Stopped, Starting, Running, Stopping and
    Faulted. The conveyor is injected through FB_init.

    Call CyclicLogic() once per cycle. Start(), Stop() and Reset() are
    requests; each is seen by the states during the next CyclicLogic() call
    only. Call SetFaultActive() before CyclicLogic() with the machine's
    fault status.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Conveyor     : I_Conveyor;       // injected: real or fake
END_VAR
_Conveyor := Conveyor;
_IsConfigured := Conveyor <> 0;      // stored: FB_init's return value is ignored

METHOD PUBLIC Start
_IsStartRequested := TRUE;

METHOD PUBLIC Stop
_IsStopRequested := TRUE;

METHOD PUBLIC Reset
_IsResetRequested := TRUE;

METHOD PUBLIC SetFaultActive
VAR_INPUT
    IsActive : BOOL;
END_VAR
_IsFaultActive := IsActive;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;                          // StateName reports 'Not configured'
END_IF

IF NOT _IsInitialized THEN
    _CurrentState := _Stopped;
    _CurrentState.OnEnter(Context := THIS^);
    _IsInitialized := TRUE;
END_IF

// 1. The current state does its work and may request a transition
_CurrentState.Execute(Context := THIS^);

// 2. Global rules come last, so they win
IF _IsFaultActive THEN
    RequestTransition(NextState := _Faulted);
END_IF

// 3. At most one transition per cycle, always exit -> switch -> enter
IF _PendingState <> 0 THEN
    _CurrentState.OnExit(Context := THIS^);
    _CurrentState := _PendingState;
    _PendingState := 0;
    _CurrentState.OnEnter(Context := THIS^);
END_IF

// Requests last exactly one cycle
_IsStartRequested := FALSE;
_IsStopRequested  := FALSE;
_IsResetRequested := FALSE;

METHOD PUBLIC RequestTransition
VAR_INPUT
    NextState : I_MachineState;
END_VAR
IF NextState <> 0 AND_THEN NextState <> _CurrentState THEN
    _PendingState := NextState;           // last request in the cycle wins
END_IF

PROPERTY PUBLIC IsStartRequested : BOOL
GET: IsStartRequested := _IsStartRequested;

PROPERTY PUBLIC IsStopRequested : BOOL
GET: IsStopRequested := _IsStopRequested;

PROPERTY PUBLIC IsResetRequested : BOOL
GET: IsResetRequested := _IsResetRequested;

PROPERTY PUBLIC IsFaultActive : BOOL
GET: IsFaultActive := _IsFaultActive;

PROPERTY PUBLIC Conveyor : I_Conveyor
GET: Conveyor := _Conveyor;

PROPERTY PUBLIC StoppedState : I_MachineState
GET: StoppedState := _Stopped;

PROPERTY PUBLIC StartingState : I_MachineState
GET: StartingState := _Starting;

PROPERTY PUBLIC RunningState : I_MachineState
GET: RunningState := _Running;

PROPERTY PUBLIC StoppingState : I_MachineState
GET: StoppingState := _Stopping;

PROPERTY PUBLIC FaultedState : I_MachineState
GET: FaultedState := _Faulted;

PROPERTY PUBLIC StateName : STRING
GET:
IF _CurrentState = 0 THEN
    StateName := 'Not configured';
ELSE
    StateName := _CurrentState.Name;
END_IF
