(*
    ABOUT THIS INTERFACE
    From the page "Observer", section "Structured Text / 1. The event and the
    listener interface".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Observer. The interface a subject notifies through:
    OnAlarm().

    The severity levels match TcEventSeverity, so mapping an event to the
    TwinCAT EventLogger later is one-to-one.

    Used here by: AlarmHistory, AlarmWatcher, StackLight.
*)
INTERFACE I_AlarmListener EXTENDS __SYSTEM.IQueryInterface

// Called once for every alarm that is raised or cleared. Must return quickly
// and must not call back into the watcher.
METHOD OnAlarm
VAR_INPUT
    Event : ST_AlarmEvent;
END_VAR
