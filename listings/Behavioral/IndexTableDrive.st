(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Devices / IndexTableDrive".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The real I_Indexer in the Mediator page's wiring: a motor contactor and an
    in-position sensor.

    Used here by: IndexTableMain.
*)
FUNCTION_BLOCK IndexTableDrive IMPLEMENTS I_Indexer
VAR
    _Motor         : REFERENCE TO BOOL;
    _InPosition    : REFERENCE TO BOOL;
    _MoveTimer     : TON;
    _IsRequested   : BOOL;
    _IsTurning     : BOOL;
    _HasLeft       : BOOL;
    _HasFault      : BOOL;
    _FaultText     : STRING;
    _IsConfigured  : BOOL;
END_VAR
(*
    IndexTableDrive

    A rotary table turned by a motor contactor and stopped by an
    in-position sensor. Index() starts one step: the motor runs until the
    table has left its position and reached the next one. A step that
    takes longer than MoveTimeout stops the motor and faults.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Motor        : REFERENCE TO BOOL;
    InPosition   : REFERENCE TO BOOL;
END_VAR
_Motor REF= Motor;
_InPosition REF= InPosition;
_IsConfigured := __ISVALIDREF(Motor) AND __ISVALIDREF(InPosition);

METHOD PUBLIC Index
_IsRequested := TRUE;

METHOD PUBLIC Reset
_HasFault := FALSE;
_FaultText := '';

METHOD PUBLIC CyclicLogic
VAR CONSTANT
    MoveTimeout : TIME := T#3S;
END_VAR
IF NOT _IsConfigured THEN
    RETURN;
END_IF

IF _IsRequested AND NOT _IsTurning AND NOT _HasFault THEN
    _IsTurning := TRUE;
    _HasLeft := FALSE;
END_IF
_IsRequested := FALSE;

IF _IsTurning THEN
    _HasLeft := _HasLeft OR NOT _InPosition;
    IF _HasLeft AND _InPosition THEN
        _IsTurning := FALSE;             // arrived in the next position
    END_IF
END_IF

_MoveTimer(IN := _IsTurning, PT := MoveTimeout);
IF _MoveTimer.Q THEN
    _IsTurning := FALSE;
    _HasFault := TRUE;
    _FaultText := 'Table did not reach the next position';
END_IF

_Motor := _IsTurning;

PROPERTY PUBLIC IsInPosition : BOOL
GET: IsInPosition := _IsConfigured AND_THEN (_InPosition AND NOT _IsTurning);

PROPERTY PUBLIC Name : STRING
GET: Name := 'Index table';

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _HasFault OR NOT _IsConfigured;

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsConfigured THEN
    FaultText := 'Index table not wired';
ELSE
    FaultText := _FaultText;
END_IF
