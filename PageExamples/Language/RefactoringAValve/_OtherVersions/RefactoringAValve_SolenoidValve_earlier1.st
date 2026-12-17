(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of SolenoidValve, from the page "Refactoring: one valve,
    three kinds", section "The valve that works". The project compiles a
    different version of the same name, and a PLC project can hold only one.

    A solenoid valve: one coil to open it, and one switch that closes when the
    valve is open. The block drives the coil, reports whether the valve has
    reached the commanded position, and faults if the switch doesn't agree
    with the command within two seconds.
*)

FUNCTION_BLOCK SolenoidValve
VAR
    _Output        : REFERENCE TO BOOL;
    _OpenSwitch    : REFERENCE TO BOOL;
    _Clock         : I_Clock;
    _IsConfigured  : BOOL;
    _CommandedOpen : BOOL;
    _CommandedAt   : LTIME;
    _HasFault      : BOOL;
    _FaultDelay    : LTIME := LTIME#2S;
END_VAR
(*
    SolenoidValve

    One coil, and one switch that closes when the valve is open. Faults when
    the switch doesn't agree with the command within the fault delay.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Output       : REFERENCE TO BOOL;
    OpenSwitch   : REFERENCE TO BOOL;
    Clock        : I_Clock;
END_VAR
_Output REF= Output;
_OpenSwitch REF= OpenSwitch;
_Clock := Clock;
_IsConfigured := __ISVALIDREF(Output) AND __ISVALIDREF(OpenSwitch) AND Clock <> 0;

METHOD PUBLIC Open
SetCommand(ShouldOpen := TRUE);

METHOD PUBLIC Close
SetCommand(ShouldOpen := FALSE);

METHOD PUBLIC Reset
IF _IsConfigured THEN
    _HasFault := FALSE;
    _CommandedAt := _Clock.Now;    // the switch gets the full delay again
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
IsInPosition := _OpenSwitch = _CommandedOpen;

PROPERTY PUBLIC IsOpen : BOOL
GET: IsOpen := _IsConfigured AND_THEN _CommandedOpen AND_THEN IsInPosition();

PROPERTY PUBLIC IsClosed : BOOL
GET: IsClosed := _IsConfigured AND_THEN NOT _CommandedOpen AND_THEN IsInPosition();

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _HasFault;
