(*
    ABOUT THIS BLOCK
    From the page "Refactoring: one valve, three kinds", section "Step 4: Give
    the valve its position".
    https://mccluretc.github.io/GettingStarted/refactoring-a-valve/

    Role in the pattern: Code that uses a valve. Has to know which copy it has
    | Uses I_Valve

    Now the valve stops asking itself and asks the block it's given. FB_init
    loses both switches and both flags, and gains one I_ValvePosition.
    IsInPosition() becomes one line. Everything else in the block is exactly
    as it was at the start of the page.

    Used here by: MAIN.
*)
FUNCTION_BLOCK SolenoidValve IMPLEMENTS I_Valve
VAR
    _Output        : REFERENCE TO BOOL;
    _Position      : I_ValvePosition;
    _Clock         : I_Clock;
    _IsConfigured  : BOOL;
    _CommandedOpen : BOOL;
    _CommandedAt   : LTIME;
    _HasFault      : BOOL;
    _FaultDelay    : LTIME := LTIME#2S;
END_VAR
(*
    SolenoidValve

    One coil. How it knows it has reached the commanded position is the
    I_ValvePosition it's given. Faults when the position isn't reached
    within the fault delay.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Output       : REFERENCE TO BOOL;
    Position     : I_ValvePosition;
    Clock        : I_Clock;
END_VAR
_Output REF= Output;
_Position := Position;
_Clock := Clock;
_IsConfigured := __ISVALIDREF(Output) AND Position <> 0 AND Clock <> 0;

METHOD PUBLIC Open
SetCommand(ShouldOpen := TRUE);

METHOD PUBLIC Close
SetCommand(ShouldOpen := FALSE);

METHOD PUBLIC Reset
IF _IsConfigured THEN
    _HasFault := FALSE;
    _CommandedAt := _Clock.Now;    // the position check gets the full delay again
END_IF

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
_Output := _CommandedOpen;
IF NOT IsInPosition() AND (_Clock.Now - _CommandedAt) >= _FaultDelay THEN
    _HasFault := TRUE;
END_IF

METHOD PRIVATE SetCommand
VAR_INPUT
    ShouldOpen : BOOL;
END_VAR
IF _IsConfigured AND ShouldOpen <> _CommandedOpen THEN
    _CommandedOpen := ShouldOpen;
    _CommandedAt := _Clock.Now;
END_IF

METHOD PRIVATE IsInPosition : BOOL
IsInPosition := _Position.IsReached(CommandedOpen := _CommandedOpen, CommandedFor := _Clock.Now - _CommandedAt);

PROPERTY PUBLIC IsOpen : BOOL
GET: IsOpen := _IsConfigured AND_THEN _CommandedOpen AND_THEN IsInPosition();

PROPERTY PUBLIC IsClosed : BOOL
GET: IsClosed := _IsConfigured AND_THEN NOT _CommandedOpen AND_THEN IsInPosition();

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _HasFault;
