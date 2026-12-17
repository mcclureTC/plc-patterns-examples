(*
    ABOUT THIS BLOCK
    From the page "Null Object", section "Structured Text / 4. One program for
    both variants".
    https://mccluretc.github.io/DesignPatterns/patterns/null-object/

    If one program must run on both variants, chosen by a setting on site, the
    choice can't go in a declaration, because a declaration can't contain an
    IF. A small selector makes the choice injectable: it implements
    I_Actuator, chooses once in FB_init, and forwards every call to the one it
    chose.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK ActuatorSelector IMPLEMENTS I_Actuator
VAR
    _Chosen   : I_Actuator;
    _IsFitted : BOOL;
END_VAR
(*
    ActuatorSelector

    Chooses, once at start-up, between a fitted actuator and its stand-in,
    and forwards every call to the one chosen. Fails toward safe: with
    nothing chosen, it reports a fault and is never extended or retracted.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Fitted       : I_Actuator;
    NotFitted    : I_Actuator;
    IsFitted     : BOOL;
END_VAR
_IsFitted := IsFitted;
IF IsFitted THEN
    _Chosen := Fitted;
ELSE
    _Chosen := NotFitted;
END_IF

METHOD PUBLIC Extend
IF _Chosen <> 0 THEN
    _Chosen.Extend();
END_IF

METHOD PUBLIC Retract
IF _Chosen <> 0 THEN
    _Chosen.Retract();
END_IF

METHOD PUBLIC Reset
IF _Chosen <> 0 THEN
    _Chosen.Reset();
END_IF

PROPERTY PUBLIC IsExtended : BOOL
GET: IsExtended := _Chosen <> 0 AND_THEN _Chosen.IsExtended;

PROPERTY PUBLIC IsRetracted : BOOL
GET: IsRetracted := _Chosen <> 0 AND_THEN _Chosen.IsRetracted;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _Chosen = 0 OR_ELSE _Chosen.HasFault;

PROPERTY PUBLIC FaultText : STRING
GET:
IF _Chosen = 0 THEN
    FaultText := 'No actuator selected';
ELSE
    FaultText := _Chosen.FaultText;
END_IF

PROPERTY PUBLIC Name : STRING
GET:
IF _Chosen = 0 THEN
    Name := 'Unselected actuator';
ELSE
    Name := _Chosen.Name;
END_IF

PROPERTY PUBLIC IsFitted : BOOL
GET: IsFitted := _IsFitted;
