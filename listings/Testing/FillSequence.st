(*
    ABOUT THIS BLOCK
    From the page "S: Single Responsibility", section "Applying it".
    https://mccluretc.github.io/SOLID/single-responsibility/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Split along the lines of who asks for changes. Each piece gets a name that
    describes its job without the word "and". Each follows the best practices:
    I/O arrives as references through FB_init, commands are methods, results
    are properties, and cyclic work happens in CyclicLogic().

    Used here by: FillCompletedPulsesOnceTest, FillStopsAtTargetTest.
*)
FUNCTION_BLOCK FillSequence
VAR
    _CurrentStep      : E_FillStep := E_FillStep.Idle;
    _Level            : REAL;
    _TargetLevel      : REAL := 80.0;
    _IsStartRequested : BOOL;
    _IsFillCompleted  : BOOL;
END_VAR
(*
    FillSequence (process)

    Decides when the tank should fill. Knows nothing about I/O, scaling
    or logging. Set Level every cycle, then call CyclicLogic().
*)

METHOD PUBLIC Start
_IsStartRequested := TRUE;

METHOD PUBLIC CyclicLogic
_IsFillCompleted := FALSE;

CASE _CurrentStep OF
    E_FillStep.Idle, E_FillStep.Done:
        IF _IsStartRequested THEN
            _CurrentStep := E_FillStep.Filling;
        END_IF
    E_FillStep.Filling:
        IF _Level >= _TargetLevel THEN
            _CurrentStep := E_FillStep.Done;
            _IsFillCompleted := TRUE;
        END_IF
END_CASE

_IsStartRequested := FALSE;

PROPERTY PUBLIC Level : REAL             // SET only: the latest measured level
SET: _Level := Level;

PROPERTY PUBLIC TargetLevel : REAL
GET: TargetLevel := _TargetLevel;
SET: _TargetLevel := LIMIT(0.0, TargetLevel, 100.0);

PROPERTY PUBLIC ShouldOpenValve : BOOL
GET: ShouldOpenValve := _CurrentStep = E_FillStep.Filling;

PROPERTY PUBLIC IsFillCompleted : BOOL   // TRUE for the one cycle a fill completes
GET: IsFillCompleted := _IsFillCompleted;

PROPERTY PUBLIC CurrentStep : E_FillStep
GET: CurrentStep := _CurrentStep;
