(*
    ABOUT THIS BLOCK
    From the page "L: Liskov Substitution", section "Three ways to break it /
    2. A valve that claims what it can't know".
    https://mccluretc.github.io/SOLID/liskov-substitution/

    Now IsOpen goes TRUE in the same cycle as Open(). The contract said
    "confirmed fully open", and this valve can't confirm anything. A sequence
    that starts a flow-meter check when IsOpen goes TRUE now starts it while
    the valve is still moving, and raises a false "no flow" alarm on every
    fill.

    The fix: honor the contract as closely as the hardware allows. Without
    feedback, model the travel time:

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK NoFeedbackValve IMPLEMENTS I_FillValve
VAR
    _Output       : REFERENCE TO BOOL;
    _TravelTime   : TIME;
    _Command      : BOOL;
    _OpenedTimer  : TON;
    _ClosedTimer  : TON;
    _IsConfigured : BOOL;
END_VAR
(*
    NoFeedbackValve

    A valve with no position feedback. Infers its position from the travel
    time in the datasheet, and cannot detect faults. Call CyclicLogic()
    once per cycle.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Output       : REFERENCE TO BOOL;
    TravelTime   : TIME;      // from the valve datasheet
END_VAR
_Output REF= Output;
_TravelTime := TravelTime;
_IsConfigured := __ISVALIDREF(Output);

METHOD PUBLIC Open
_Command := TRUE;

METHOD PUBLIC Close
_Command := FALSE;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
_Output := _Command;
_OpenedTimer(IN := _Command,     PT := _TravelTime);
_ClosedTimer(IN := NOT _Command, PT := _TravelTime);

PROPERTY PUBLIC IsOpen : BOOL
GET: IsOpen := _OpenedTimer.Q;

PROPERTY PUBLIC IsClosed : BOOL
GET: IsClosed := _ClosedTimer.Q;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsConfigured;   // cannot detect valve faults: document this on the machine
