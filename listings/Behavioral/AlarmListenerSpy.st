(*
    ABOUT THIS BLOCK
    From the page "Observer", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/

    The subject is tested with stub devices it can watch and a spy listener
    that records what it was told. The listeners are tested on their own, by
    calling OnAlarm() directly: they need no watcher at all.

    Used here by: AlarmWatcherReportsChangesOnlyTest.
*)
FUNCTION_BLOCK AlarmListenerSpy IMPLEMENTS I_AlarmListener
VAR
    _Calls : UINT;
    _Last  : ST_AlarmEvent;
END_VAR
(*
    AlarmListenerSpy

    Counts OnAlarm() calls and keeps the last event.
*)

METHOD PUBLIC OnAlarm
VAR_INPUT
    Event : ST_AlarmEvent;
END_VAR
_Calls := _Calls + 1;
_Last := Event;

PROPERTY PUBLIC Calls : UINT
GET: Calls := _Calls;

PROPERTY PUBLIC Last : ST_AlarmEvent
GET: Last := _Last;
