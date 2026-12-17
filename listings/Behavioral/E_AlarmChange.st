(*
    ABOUT THIS TYPE
    From the page "Observer", section "Structured Text / 1. The event and the
    listener interface".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/

    Used here by: AlarmWatcher, AlarmWatcherReportsChangesOnlyTest,
    ST_AlarmEvent, StackLight.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_AlarmChange :
(
    Undefined := 0,
    Raised    := 1,
    Cleared   := 2
);
END_TYPE
