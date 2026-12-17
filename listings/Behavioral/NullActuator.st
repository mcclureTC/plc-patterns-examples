(*
    ABOUT THIS BLOCK
    From the page "Null Object", section "Structured Text / 1. The null
    object".
    https://mccluretc.github.io/DesignPatterns/patterns/null-object/

    Role in the pattern: NullObject. Implements the same interface, and does
    nothing, successfully.

    It has no CyclicLogic(), because it has nothing to do each cycle.
    IsRetracted is TRUE from power-up, so a sequence that checks "clamp
    released" before its first move gets the answer it expects.

    "Doing nothing" still has to keep the contract. IsExtended becomes TRUE
    only after Extend(), and never at the same time as IsRetracted. A null
    object that answered TRUE to both would satisfy the compiler and confuse
    every caller.

    Used here by: NullActuatorTest, NullObjectMain.
*)
FUNCTION_BLOCK NullActuator IMPLEMENTS I_Actuator
VAR
    _Name       : STRING(32);
    _IsExtended : BOOL;          // the last request: TRUE after Extend(), FALSE after Retract()
END_VAR
(*
    NullActuator

    Stands in for an actuator that isn't fitted on this machine. Every move
    completes at once, nothing is driven, and it never faults.

    Use it only where "the move happened" is a safe answer when the actuator
    is absent. Never for safety devices or for sensing.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING(32);   // shown on the HMI, e.g. 'Clamp (not fitted)'
END_VAR
_Name := Name;

METHOD PUBLIC Extend
_IsExtended := TRUE;

METHOD PUBLIC Retract
_IsExtended := FALSE;

METHOD PUBLIC Reset
// nothing to reset: a null actuator never faults

PROPERTY PUBLIC IsExtended : BOOL
GET: IsExtended := _IsExtended;

PROPERTY PUBLIC IsRetracted : BOOL
GET: IsRetracted := NOT _IsExtended;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := FALSE;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := '';

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;
