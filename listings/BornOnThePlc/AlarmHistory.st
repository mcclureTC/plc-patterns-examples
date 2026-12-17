(*
    ABOUT THIS BLOCK
    From the page "Observer", section "Structured Text / 3. Two listeners".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: ConcreteObserver. Reacts to a notification in its own
    way.

    Neither listener knows the other exists, or which devices are watched.
    StackLight doesn't know there's an HMI; AlarmHistory doesn't know there's
    a lamp.

    Used here by: CompositionRootMain.
*)
FUNCTION_BLOCK AlarmHistory IMPLEMENTS I_AlarmListener
VAR CONSTANT
    Capacity : DINT := 20;
END_VAR
VAR
    _Entries : ARRAY[0..Capacity - 1] OF ST_AlarmEvent;
    _Next    : DINT;
    _Count   : DINT;
END_VAR
(*
    AlarmHistory

    The last Capacity alarm events, newest last, for the HMI's alarm list.
    Older events are overwritten.
*)

METHOD PUBLIC OnAlarm
VAR_INPUT
    Event : ST_AlarmEvent;
END_VAR
_Entries[_Next] := Event;
_Next := (_Next + 1) MOD Capacity;
_Count := MIN(_Count + 1, Capacity);

METHOD PUBLIC Entry : ST_AlarmEvent
VAR_INPUT
    Age : DINT;                       // 0 = newest
END_VAR
IF Age >= 0 AND Age < _Count THEN
    Entry := _Entries[(_Next + Capacity - 1 - Age) MOD Capacity];
END_IF

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;
