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

    Used here by: CommandMain.
*)
FUNCTION_BLOCK RefillCommand IMPLEMENTS I_Command
VAR
    _FillValve    : I_FillValve;
    _Level        : I_LevelSensor;
    _Clock        : I_Clock;
    _Target       : REAL;
    _Timeout      : LTIME;
    _StartedAt    : LTIME;
    _State        : E_OperationState;
    _FaultText    : STRING;
    _IsConfigured : BOOL;
END_VAR
(*
    RefillCommand

    Opens the fill valve until the tank reaches the target level. Ends in
    Error if the level sensor is invalid, the valve faults, or the target
    isn't reached within the timeout. Every ending closes the fill valve.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    FillValve    : I_FillValve;
    Level        : I_LevelSensor;
    Clock        : I_Clock;
    Target       : REAL;             // percent
    Timeout      : LTIME;
END_VAR
_FillValve := FillValve;
_Level := Level;
_Clock := Clock;
_Target := Target;
_Timeout := Timeout;
_IsConfigured := FillValve <> 0 AND Level <> 0 AND Clock <> 0;

METHOD PUBLIC Start
IF _State = E_OperationState.Busy THEN
    RETURN;
END_IF
IF NOT _IsConfigured THEN
    _State := E_OperationState.Error;
    _FaultText := 'Refill command not wired';
    RETURN;
END_IF
_StartedAt := _Clock.Now;
_FaultText := '';
_State := E_OperationState.Busy;
_FillValve.Open();

METHOD PUBLIC CyclicLogic
IF _State <> E_OperationState.Busy THEN
    RETURN;
END_IF

IF NOT _Level.IsValid THEN
    Finish(Outcome := E_OperationState.Error, Text := 'Level sensor invalid');
ELSIF _FillValve.HasFault THEN
    Finish(Outcome := E_OperationState.Error, Text := _FillValve.FaultText);
ELSIF _Level.Level >= _Target THEN
    Finish(Outcome := E_OperationState.Done, Text := '');
ELSIF (_Clock.Now - _StartedAt) >= _Timeout THEN
    Finish(Outcome := E_OperationState.Error, Text := 'Tank did not fill in time');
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
_FillValve.Close();                  // every ending, good or bad, leaves the fill valve closed
_State := Outcome;
_FaultText := Text;

PROPERTY PUBLIC Name : STRING
GET: Name := 'Refill';

PROPERTY PUBLIC State : E_OperationState
GET: State := _State;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := _FaultText;
