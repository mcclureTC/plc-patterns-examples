(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Devices / NoFeedbackValve,
    complete".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The Liskov Substitution page's valve without feedback, with the Name and
    FaultText that the full I_FillValve asks for. The contract tests use this
    version.

    Used here by: NoFeedbackValveRig.
*)
FUNCTION_BLOCK NoFeedbackValve IMPLEMENTS I_FillValve, I_Cyclic
VAR
    _Name         : STRING(32) := 'Valve without feedback';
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
    time in the datasheet, and cannot detect valve faults. Name can be set
    while wiring.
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

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsConfigured THEN
    FaultText := 'I/O not wired';
ELSE
    FaultText := '';
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;
SET: _Name := Name;
