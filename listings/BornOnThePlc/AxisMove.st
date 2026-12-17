(*
    ABOUT THIS BLOCK
    From the page "Execute / Busy / Done / Error", section "A second example:
    moving an axis / The code".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/

    The simple axis facade holds one AxisMove and turns its own MoveTo() and
    Stop() into StartMove() and Stop(). Enabling (MC_Power), homing (MC_Home)
    and resetting (MC_Reset) are operations of the same shape, each its own
    small block. The facade adds them up into IsReady and IsBusy.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK AxisMove
VAR
    _Axis             : REFERENCE TO AXIS_REF;
    _Move             : MC_MoveAbsolute;
    _Halt             : MC_Halt;
    _Position         : LREAL;
    _Velocity         : LREAL;
    _IsMoveRequested  : BOOL;
    _IsHaltRequested  : BOOL;
    _State            : E_OperationState;
    _FaultText        : STRING;
    _IsConfigured     : BOOL;
END_VAR
(*
    AxisMove

    One absolute move of one axis, as an Execute / Busy / Done / Error
    operation over MC_MoveAbsolute and MC_Halt (Tc2_MC2). StartMove() is
    ignored while Busy. Stop() brakes the axis; the move then ends in Error
    ('Stopped') once the axis is standing. Any other abort, or an axis
    error, also ends in Error. Call CyclicLogic() once per scan.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Axis         : REFERENCE TO AXIS_REF;
END_VAR
_Axis REF= Axis;
_IsConfigured := __ISVALIDREF(Axis);

METHOD PUBLIC StartMove : BOOL
VAR_INPUT
    Position : LREAL;
    Velocity : LREAL;
END_VAR
IF NOT _IsConfigured OR _State = E_OperationState.Busy THEN
    StartMove := FALSE;
    RETURN;
END_IF
_Move(Axis := _Axis, Execute := FALSE);    // the falling edge the next start needs
_Position := Position;
_Velocity := Velocity;
_IsMoveRequested := TRUE;
_IsHaltRequested := FALSE;
_FaultText := '';
_State := E_OperationState.Busy;
StartMove := TRUE;

METHOD PUBLIC Stop
IF _State = E_OperationState.Busy AND NOT _IsHaltRequested THEN
    _Halt(Axis := _Axis, Execute := FALSE);
    _IsHaltRequested := TRUE;
END_IF

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF

// Every scan, busy or not: motion blocks make progress, and reset, only when called
_Move(Axis         := _Axis,
      Execute      := _IsMoveRequested,
      Position     := _Position,
      Velocity     := _Velocity,
      Acceleration := 0,                   // 0: the axis configuration's standard values
      Deceleration := 0,
      Jerk         := 0);
_Halt(Axis         := _Axis,
      Execute      := _IsHaltRequested,
      Deceleration := 0,
      Jerk         := 0);

IF _State <> E_OperationState.Busy THEN
    RETURN;
END_IF

IF _IsHaltRequested THEN
    // Stopping: the move has been aborted by the halt; wait until the axis stands
    IF _Halt.Done THEN
        Finish(Outcome := E_OperationState.Error, Text := 'Stopped');
    ELSIF _Halt.Error THEN
        Finish(Outcome := E_OperationState.Error,
               Text := CONCAT('Stop failed, error ', UDINT_TO_STRING(_Halt.ErrorID)));
    END_IF
ELSIF _Move.Error THEN
    Finish(Outcome := E_OperationState.Error,
           Text := CONCAT('Move failed, error ', UDINT_TO_STRING(_Move.ErrorID)));
ELSIF _Move.CommandAborted THEN
    Finish(Outcome := E_OperationState.Error, Text := 'Move aborted by another command');
ELSIF _Move.Done THEN
    Finish(Outcome := E_OperationState.Done, Text := '');
END_IF

METHOD PRIVATE Finish
VAR_INPUT
    Outcome : E_OperationState;
    Text    : STRING;
END_VAR
_IsMoveRequested := FALSE;                 // Execute falls on the next scan; the outputs reset
_IsHaltRequested := FALSE;
_State := Outcome;
_FaultText := Text;

PROPERTY PUBLIC State : E_OperationState
GET: State := _State;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := _FaultText;
