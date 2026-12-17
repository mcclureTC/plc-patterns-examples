(*
    ABOUT THIS BLOCK
    From the page "Template Method", section "The usual version".
    https://mccluretc.github.io/DesignPatterns/patterns/template-method/

    The first cylinder gets a function block. The second kind is a copy of the
    first with the output logic changed, and the gripper is a copy with a
    settle timer added:

    Copying is fast, and the first version of each works. Then the copies
    drift:

    - A fix reaches some copies and not others. Someone discovers that
      reversing a cylinder mid-move kept the old timer running and caused
      false timeouts. They fix it by restarting the timer on every new move,
      in SingleCylinder and Gripper. DoubleCylinder still has the bug, and
      nobody notices until a slide reverses on site.
    - The identical part is the biggest part. Supervision, fault handling,
      reset and reporting are the same in all three, and they make up most of
      each block.
    - Nothing keeps the order consistent. One copy checks the sensor before
      driving the output, another after. Both work, until a timing problem
      shows up in only one of them.

    Nothing else in this project uses it: it is the version the page starts
    from, kept so it can be compared with what replaces it.
*)
FUNCTION_BLOCK DoubleCylinder                 // copied from SingleCylinder
VAR_INPUT
    Extend, Retract   : BOOL;
    ExtendedSensor    : BOOL;
    RetractedSensor   : BOOL;
END_VAR
VAR_OUTPUT
    ExtendCoil, RetractCoil : BOOL;
    HasFault                : BOOL;
END_VAR
VAR
    _Target    : INT;
    _MoveTimer : TON;
END_VAR

IF Extend THEN
    _Target := 1;                             // SingleCylinder also restarts the timer here
ELSIF Retract THEN
    _Target := 2;
END_IF

ExtendCoil  := _Target = 1 AND NOT HasFault;  // the part that really differs
RetractCoil := _Target = 2 AND NOT HasFault;

_MoveTimer(IN := (_Target = 1 AND NOT ExtendedSensor) OR (_Target = 2 AND NOT RetractedSensor),
           PT := T#2S);                       // the part that's identical everywhere
IF _MoveTimer.Q THEN
    HasFault := TRUE;
END_IF
