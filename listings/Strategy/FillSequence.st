(*
    ABOUT THIS BLOCK
    From the page "Strategy", section "Structured Text / 4. The sequence".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    Role in the pattern: Context. Holds one Strategy and uses it to do its own
    work. Never knows which ConcreteStrategy it has.

    The fill sequence from the Dependency Inversion page, with the level
    sensor replaced by a strategy. The valve is still injected through
    FB_init, because it never changes. The strategy arrives through
    SelectStrategy(), because it changes from batch to batch.

    Used here by: FillSequenceStrategyTest, StrategyMain.
*)
FUNCTION_BLOCK FillSequence
VAR
    _FillValve        : I_FillValve;
    _Strategy         : I_FillStrategy;
    _Target           : REAL;
    _CurrentStep      : E_FillStep := E_FillStep.Idle;
    _IsStartRequested : BOOL;
    _IsResetRequested : BOOL;
    _IsConfigured     : BOOL;
END_VAR
(*
    FillSequence

    Opens the fill valve, waits until the selected strategy reports the fill
    complete, closes the valve. Knows only I_FillValve and I_FillStrategy.

    Call SelectStrategy() while idle, then Start(). Call CyclicLogic() once
    per cycle.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    FillValve    : I_FillValve;
END_VAR
_FillValve := FillValve;
_IsConfigured := FillValve <> 0;

METHOD PUBLIC SelectStrategy : BOOL
VAR_INPUT
    Strategy : I_FillStrategy;
    Target   : REAL;             // in the strategy's own unit
END_VAR
// A strategy measures from the moment Start() is called on it, so it can
// only be swapped between fills.
IF IsBusy OR Strategy = 0 THEN
    SelectStrategy := FALSE;
    RETURN;
END_IF
_Strategy := Strategy;
_Target := Target;
SelectStrategy := TRUE;

METHOD PUBLIC Start
_IsStartRequested := TRUE;

METHOD PUBLIC Reset
_IsResetRequested := TRUE;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    _CurrentStep := E_FillStep.Error;
    RETURN;
END_IF

CASE _CurrentStep OF
    E_FillStep.Idle, E_FillStep.Done:
        IF _IsStartRequested AND _Strategy <> 0 THEN
            _Strategy.Start(Target := _Target);
            _CurrentStep := E_FillStep.Opening;
        END_IF

    E_FillStep.Opening:
        _FillValve.Open();
        IF _FillValve.IsOpen THEN
            _CurrentStep := E_FillStep.Filling;
        ELSIF _FillValve.HasFault THEN
            _CurrentStep := E_FillStep.Error;
        END_IF

    E_FillStep.Filling:
        // _Strategy can't be 0 here: a fill only starts with one, and it can't change mid-fill
        IF NOT _Strategy.IsMeasurementValid OR _FillValve.HasFault THEN
            _CurrentStep := E_FillStep.Error;
        ELSIF _Strategy.IsComplete THEN
            _CurrentStep := E_FillStep.Closing;
        END_IF

    E_FillStep.Closing:
        _FillValve.Close();
        IF _FillValve.IsClosed THEN
            _CurrentStep := E_FillStep.Done;
        ELSIF _FillValve.HasFault THEN
            _CurrentStep := E_FillStep.Error;
        END_IF

    E_FillStep.Error:
        _FillValve.Close();
        IF _IsResetRequested AND _FillValve.IsClosed THEN
            _CurrentStep := E_FillStep.Idle;
        END_IF
END_CASE

_IsStartRequested := FALSE;
_IsResetRequested := FALSE;

PROPERTY PUBLIC CurrentStep : E_FillStep
GET: CurrentStep := _CurrentStep;

PROPERTY PUBLIC IsBusy : BOOL
GET:
IsBusy := _CurrentStep = E_FillStep.Opening
            OR _CurrentStep = E_FillStep.Filling
            OR _CurrentStep = E_FillStep.Closing;

PROPERTY PUBLIC IsDone : BOOL
GET: IsDone := _CurrentStep = E_FillStep.Done;

PROPERTY PUBLIC HasError : BOOL
GET: HasError := _CurrentStep = E_FillStep.Error;

PROPERTY PUBLIC Progress : REAL
GET:
IF _Strategy <> 0 THEN
    Progress := _Strategy.Progress;
ELSE
    Progress := 0.0;
END_IF
