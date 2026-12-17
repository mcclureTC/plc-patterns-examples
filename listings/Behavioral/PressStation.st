(*
    ABOUT THIS BLOCK
    From the page "Mediator", section "Structured Text / 3. A colleague".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    Role in the pattern: ConcreteColleague. Does its own work, and talks only
    to the mediator.

    Any station whose work is one press and lift fits one block, given its own
    actuator and the mediator:

    Used here by: IndexTableMain.
*)
FUNCTION_BLOCK PressStation IMPLEMENTS I_TableStation, I_Cyclic
VAR
    _Name         : STRING(32);
    _Coordinator  : I_IndexCoordinator;
    _Head         : I_Actuator;
    _Step         : E_PressStep;
    _WorkCycle    : UDINT;
    _DoneCycle    : UDINT;
    _IsConfigured : BOOL;
END_VAR
(*
    PressStation

    A station whose work is one press and lift: a capper, a date stamp, a
    press-fit. Works once per table cycle, while the coordinator allows
    it, and reports the cycle as done when the head is back up.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING(32);
    Coordinator  : I_IndexCoordinator;
    Head         : I_Actuator;
END_VAR
_Name := Name;
_Coordinator := Coordinator;
_Head := Head;
_IsConfigured := Coordinator <> 0 AND Head <> 0;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
CASE _Step OF
    E_PressStep.Idle:
        IF _Coordinator.MayWork AND _Coordinator.Cycle <> _DoneCycle THEN
            _WorkCycle := _Coordinator.Cycle;  // the bottle in front of it now
            _Head.Extend();
            _Step := E_PressStep.Pressing;
        END_IF

    E_PressStep.Pressing:
        IF _Head.IsExtended THEN
            _Head.Retract();
            _Step := E_PressStep.Lifting;
        END_IF

    E_PressStep.Lifting:
        IF _Head.IsRetracted THEN
            _DoneCycle := _WorkCycle;           // finished, and clear of the table
            _Step := E_PressStep.Idle;
        END_IF
END_CASE

PROPERTY PUBLIC DoneCycle : UDINT
GET: DoneCycle := _DoneCycle;

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsConfigured OR_ELSE _Head.HasFault;

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsConfigured THEN
    FaultText := 'Station not configured';
ELSE
    FaultText := _Head.FaultText;
END_IF
