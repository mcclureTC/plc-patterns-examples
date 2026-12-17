(*
    ABOUT THIS TYPE
    From the page "Observer", section "Structured Text / 1. The event and the
    listener interface".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Used here by: AlarmHistory, AlarmWatcher, I_AlarmListener, StackLight.
*)
TYPE ST_AlarmEvent :
STRUCT
    Source   : STRING(32);       // the device's Name
    Text     : STRING(80);       // its FaultText when raised
    Severity : E_Severity;
    Change   : E_AlarmChange;
    OccurredAt : LTIME;            // from the injected clock
END_STRUCT
END_TYPE
