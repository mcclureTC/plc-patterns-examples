(*
    ABOUT THIS BLOCK
    From the page "State", section "Structured Text / 6. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/state/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The real conveyor binds to its I/O through references passed to FB_init.
    It has no cyclic work, so it has no CyclicLogic().

    Used here by: BeltConveyorStartTest.
*)
FUNCTION_BLOCK BeltConveyor IMPLEMENTS I_Conveyor
VAR
    _RunOutput       : REFERENCE TO BOOL;
    _RunningFeedback : REFERENCE TO BOOL;
    _IsConfigured    : BOOL;
END_VAR
(*
    BeltConveyor

    Drives one conveyor motor through a run output and reads its running
    feedback. Both are bound through FB_init.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains    : BOOL;
    bInCopyCode     : BOOL;
    RunOutput       : REFERENCE TO BOOL;
    RunningFeedback : REFERENCE TO BOOL;
END_VAR
_RunOutput REF= RunOutput;
_RunningFeedback REF= RunningFeedback;
_IsConfigured := __ISVALIDREF(RunOutput) AND __ISVALIDREF(RunningFeedback);

METHOD PUBLIC Start
IF _IsConfigured THEN
    _RunOutput := TRUE;
END_IF

METHOD PUBLIC Stop
IF _IsConfigured THEN
    _RunOutput := FALSE;
END_IF

PROPERTY PUBLIC IsRunning : BOOL
GET: IsRunning := _IsConfigured AND_THEN (_RunOutput AND _RunningFeedback);

PROPERTY PUBLIC IsStopped : BOOL
GET: IsStopped := _IsConfigured AND_THEN NOT _RunningFeedback;
