(*
    ABOUT THIS BLOCK
    From the page "Observer", section "Structured Text / 3. Two listeners".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: ConcreteObserver. Reacts to a notification in its own
    way.

    Used here by: CompositionRootMain.
*)
FUNCTION_BLOCK StackLight IMPLEMENTS I_AlarmListener
VAR
    _Red           : REFERENCE TO BOOL;
    _Amber         : REFERENCE TO BOOL;
    _ErrorCount    : INT;
    _WarningCount  : INT;
    _IsConfigured  : BOOL;
END_VAR
(*
    StackLight

    Red while any Error or Critical alarm is active, amber while any
    Warning is. Counts raises and clears; must be subscribed before the
    watcher's first scan.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Red          : REFERENCE TO BOOL;
    Amber        : REFERENCE TO BOOL;
END_VAR
_Red REF= Red;
_Amber REF= Amber;
_IsConfigured := __ISVALIDREF(Red) AND __ISVALIDREF(Amber);

METHOD PUBLIC OnAlarm
VAR_INPUT
    Event : ST_AlarmEvent;
END_VAR
VAR
    Step : INT;
END_VAR
Step := SEL(Event.Change = E_AlarmChange.Raised, -1, 1);
CASE Event.Severity OF
    E_Severity.Error, E_Severity.Critical:
        _ErrorCount := MAX(0, _ErrorCount + Step);
    E_Severity.Warning:
        _WarningCount := MAX(0, _WarningCount + Step);
END_CASE
IF _IsConfigured THEN
    _Red := _ErrorCount > 0;
    _Amber := _WarningCount > 0;
END_IF

PROPERTY PUBLIC IsRed : BOOL
GET: IsRed := _ErrorCount > 0;

PROPERTY PUBLIC IsAmber : BOOL
GET: IsAmber := _WarningCount > 0;
