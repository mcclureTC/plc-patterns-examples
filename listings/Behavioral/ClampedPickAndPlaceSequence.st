(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Commands and sequences /
    ClampedPickAndPlaceSequence".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The Null Object and Variant management pages add a clamp that holds the
    part in the fixture while the gripper opens and lifts away. On a machine
    without one, the clamp is a NullActuator, and the same steps run. It's
    PickAndPlaceSequence with a fourth actuator and two more steps, ClampPart
    and ReleaseFixture.

    Used here by: NullObjectMain.
*)
FUNCTION_BLOCK ClampedPickAndPlaceSequence
VAR
    _Lift            : I_Actuator;
    _Slide           : I_Actuator;
    _Gripper         : I_Actuator;
    _Clamp           : I_Actuator;
    _CurrentStep      : E_ClampedPickStep;
    _FaultText        : STRING;
    _IsStartRequested : BOOL;
    _IsResetRequested : BOOL;
    _IsConfigured     : BOOL;
END_VAR
(*
    ClampedPickAndPlaceSequence

    Picks a part, slides across, places it and slides back. A clamp holds
    the part in the fixture while the gripper opens and lifts away. Moves
    four I_Actuator, injected through FB_init, and never knows what kind
    each one is: on a machine without a clamp, it is given a NullActuator.

    Call CyclicLogic() once per cycle. Start() and Reset() are requests,
    seen during the next CyclicLogic() call. After a reset it returns home the way a cycle ends:
    lift up, then slide in.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Lift         : I_Actuator;      // extended = down
    Slide        : I_Actuator;      // extended = over the place position
    Gripper      : I_Actuator;      // extended = closed
    Clamp        : I_Actuator;      // extended = holding the part in the fixture
END_VAR
_Lift := Lift;
_Slide := Slide;
_Gripper := Gripper;
_Clamp := Clamp;
_IsConfigured := Lift <> 0 AND Slide <> 0 AND Gripper <> 0 AND Clamp <> 0;

METHOD PUBLIC Start
_IsStartRequested := TRUE;

METHOD PUBLIC Reset
_IsResetRequested := TRUE;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    _CurrentStep := E_ClampedPickStep.Error;      // not wired: never call through 0
    _FaultText := 'Pick and place not wired';
    RETURN;
END_IF

CASE _CurrentStep OF
    E_ClampedPickStep.Undefined:
        _CurrentStep := E_ClampedPickStep.Idle;

    E_ClampedPickStep.Idle, E_ClampedPickStep.Done:
        IF _IsStartRequested THEN
            _CurrentStep := E_ClampedPickStep.LowerToPick;
        END_IF

    E_ClampedPickStep.LowerToPick:    ExtendThen(Actuator := _Lift, NextStep := E_ClampedPickStep.Grip);
    E_ClampedPickStep.Grip:           ExtendThen(Actuator := _Gripper, NextStep := E_ClampedPickStep.RaiseWithPart);
    E_ClampedPickStep.RaiseWithPart:  RetractThen(Actuator := _Lift, NextStep := E_ClampedPickStep.SlideOut);
    E_ClampedPickStep.SlideOut:       ExtendThen(Actuator := _Slide, NextStep := E_ClampedPickStep.LowerToPlace);
    E_ClampedPickStep.LowerToPlace:   ExtendThen(Actuator := _Lift, NextStep := E_ClampedPickStep.ClampPart);
    E_ClampedPickStep.ClampPart:      ExtendThen(Actuator := _Clamp, NextStep := E_ClampedPickStep.OpenGripper);
    E_ClampedPickStep.OpenGripper:    RetractThen(Actuator := _Gripper, NextStep := E_ClampedPickStep.RaiseEmpty);
    E_ClampedPickStep.RaiseEmpty:     RetractThen(Actuator := _Lift, NextStep := E_ClampedPickStep.ReleaseFixture);
    E_ClampedPickStep.ReleaseFixture: RetractThen(Actuator := _Clamp, NextStep := E_ClampedPickStep.SlideIn);
    E_ClampedPickStep.SlideIn:        RetractThen(Actuator := _Slide, NextStep := E_ClampedPickStep.Done);

    E_ClampedPickStep.Error:
        IF _IsResetRequested THEN
            _Lift.Reset(); _Slide.Reset(); _Gripper.Reset(); _Clamp.Reset();
            _FaultText := '';
            _CurrentStep := E_ClampedPickStep.RaiseEmpty;   // go home the way a cycle ends
        END_IF
END_CASE

_IsStartRequested := FALSE;
_IsResetRequested := FALSE;

METHOD PRIVATE ExtendThen
VAR_INPUT
    Actuator : I_Actuator;
    NextStep : E_ClampedPickStep;
END_VAR
Actuator.Extend();
IF Actuator.IsExtended THEN
    _CurrentStep := NextStep;
ELSIF Actuator.HasFault THEN
    Fail(Actuator := Actuator);
END_IF

METHOD PRIVATE RetractThen
VAR_INPUT
    Actuator : I_Actuator;
    NextStep : E_ClampedPickStep;
END_VAR
Actuator.Retract();
IF Actuator.IsRetracted THEN
    _CurrentStep := NextStep;
ELSIF Actuator.HasFault THEN
    Fail(Actuator := Actuator);
END_IF

METHOD PRIVATE Fail
VAR_INPUT
    Actuator : I_Actuator;
END_VAR
_FaultText := CONCAT(CONCAT(Actuator.Name, ': '), Actuator.FaultText);
_CurrentStep := E_ClampedPickStep.Error;

PROPERTY PUBLIC CurrentStep : E_ClampedPickStep
GET: CurrentStep := _CurrentStep;

PROPERTY PUBLIC IsBusy : BOOL
GET:
IsBusy := _CurrentStep <> E_ClampedPickStep.Undefined AND _CurrentStep <> E_ClampedPickStep.Idle
            AND _CurrentStep <> E_ClampedPickStep.Done AND _CurrentStep <> E_ClampedPickStep.Error;

PROPERTY PUBLIC HasFault : BOOL
GET:
IF _IsConfigured THEN
    HasFault := _Lift.HasFault OR _Slide.HasFault OR _Gripper.HasFault OR _Clamp.HasFault;
END_IF
HasFault := HasFault OR _CurrentStep = E_ClampedPickStep.Error;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := _FaultText;
