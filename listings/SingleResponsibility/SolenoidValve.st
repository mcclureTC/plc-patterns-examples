(*
    ABOUT THIS BLOCK
    From the page "S: Single Responsibility", section "Applying it".
    https://mccluretc.github.io/SOLID/single-responsibility/

    Split along the lines of who asks for changes. Each piece gets a name that
    describes its job without the word "and". Each follows the best practices:
    I/O arrives as references through FB_init, commands are methods, results
    are properties, and cyclic work happens in CyclicLogic().

    Used here by: FillStationMain.
*)
FUNCTION_BLOCK SolenoidValve
VAR
    _Output        : REFERENCE TO BOOL;
    _OpenFeedback  : REFERENCE TO BOOL;
    _FaultDelay    : TIME;
    _Command       : BOOL;
    _MismatchTimer : TON;
    _IsConfigured  : BOOL;
END_VAR
(*
    SolenoidValve (maintenance)

    Drives one solenoid valve and checks its open-feedback switch.
    Nothing else.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Output       : REFERENCE TO BOOL;
    OpenFeedback : REFERENCE TO BOOL;
    FaultDelay   : TIME;
END_VAR
_Output REF= Output;
_OpenFeedback REF= OpenFeedback;
_FaultDelay := FaultDelay;
_IsConfigured := __ISVALIDREF(Output) AND __ISVALIDREF(OpenFeedback);

METHOD PUBLIC Open
_Command := TRUE;

METHOD PUBLIC Close
_Command := FALSE;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
_Output := _Command;
_MismatchTimer(IN := _Command XOR _OpenFeedback, PT := _FaultDelay);

PROPERTY PUBLIC IsOpen : BOOL
GET: IsOpen := _IsConfigured AND_THEN (_Command AND _OpenFeedback);

PROPERTY PUBLIC IsClosed : BOOL
GET: IsClosed := _IsConfigured AND_THEN NOT (_Command OR _OpenFeedback);

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsConfigured OR _MismatchTimer.Q;
