(*
    ABOUT THIS TYPE
    From the page "Observer", section "Structured Text / 1. The event and the
    listener interface".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Used here by: AlarmWatcher, CompositionRootMain, ST_AlarmEvent,
    StackLight.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_Severity :
(
    Verbose  := 0,
    Info     := 1,
    Warning  := 2,
    Error    := 3,
    Critical := 4
);
END_TYPE
