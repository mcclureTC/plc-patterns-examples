(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Commands and sequences /
    FlushLineCommand and RefillCommand".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The other two commands in the Command page's wiring, with the same shape
    as its DrainTankCommand. The Command / status handshake page uses
    FlushLineCommand too.

    Used here by: HandshakeMain.
*)
FUNCTION_BLOCK FlushLineCommand IMPLEMENTS I_Command
VAR
    _FillValve    : I_FillValve;
    _DrainValve   : I_FillValve;
    _Clock        : I_Clock;
    _Duration     : LTIME;
    _StartedAt    : LTIME;
    _State        : E_OperationState;
    _FaultText    : STRING;
    _IsConfigured : BOOL;
END_VAR
(*
    FlushLineCommand

    Runs water through the line: opens the fill and drain valves together
    for a set time. Ends in Error if either valve faults. Every ending
    closes both valves.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    FillValve    : I_FillValve;
    DrainValve   : I_FillValve;
    Clock        : I_Clock;
    Duration     : LTIME;
END_VAR
_FillValve := FillValve;
_DrainValve := DrainValve;
_Clock := Clock;
_Duration := Duration;
_IsConfigured := FillValve <> 0 AND DrainValve <> 0 AND Clock <> 0;

METHOD PUBLIC Start
IF _State = E_OperationState.Busy THEN
    RETURN;
END_IF
IF NOT _IsConfigured THEN
    _State := E_OperationState.Error;
    _FaultText := 'Flush command not wired';
    RETURN;
END_IF
_StartedAt := _Clock.Now;
_FaultText := '';
_State := E_OperationState.Busy;
_DrainValve.Open();                  // drain first, so the line never fills against a closed drain
_FillValve.Open();

METHOD PUBLIC CyclicLogic
IF _State <> E_OperationState.Busy THEN
    RETURN;
END_IF

IF _FillValve.HasFault THEN
    Finish(Outcome := E_OperationState.Error, Text := _FillValve.FaultText);
ELSIF _DrainValve.HasFault THEN
    Finish(Outcome := E_OperationState.Error, Text := _DrainValve.FaultText);
ELSIF (_Clock.Now - _StartedAt) >= _Duration THEN
    Finish(Outcome := E_OperationState.Done, Text := '');
END_IF

METHOD PUBLIC Abort
IF _State = E_OperationState.Busy THEN
    Finish(Outcome := E_OperationState.Error, Text := 'Aborted');
END_IF

METHOD PRIVATE Finish
VAR_INPUT
    Outcome : E_OperationState;
    Text    : STRING;
END_VAR
_FillValve.Close();                  // every ending closes both valves
_DrainValve.Close();
_State := Outcome;
_FaultText := Text;

PROPERTY PUBLIC Name : STRING
GET: Name := 'Flush line';

PROPERTY PUBLIC State : E_OperationState
GET: State := _State;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := _FaultText;
