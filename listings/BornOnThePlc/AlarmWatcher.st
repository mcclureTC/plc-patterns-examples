(*
    ABOUT THIS BLOCK
    From the page "Observer", section "Structured Text / 2. The subject".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Subject. Keeps a list of observers, and notifies them
    when something changes.

    - It reports changes, not states. A listener is told once when an alarm is
      raised, and once when it clears. Nothing is sent on the scans in
      between.
    - It doesn't know its listeners' types. It holds I_AlarmListeners and
      calls one method. A stack light, a logger and an MES connection look the
      same to it.
    - Subscriptions are refused, not lost. A full list or a second
      subscription of the same listener returns FALSE, so the composition root
      can report it.

    Used here by: CompositionRootMain.
*)
FUNCTION_BLOCK AlarmWatcher
VAR CONSTANT
    MaxDevices   : DINT := 16;
    MaxListeners : DINT := 8;
END_VAR
VAR
    _Clock         : I_Clock;
    _Devices       : ARRAY[0..MaxDevices - 1] OF I_Diagnosable;
    _Severities    : ARRAY[0..MaxDevices - 1] OF E_Severity;
    _WasFaulted    : ARRAY[0..MaxDevices - 1] OF BOOL;
    _DeviceCount   : DINT;
    _Listeners     : ARRAY[0..MaxListeners - 1] OF I_AlarmListener;
    _ListenerCount : DINT;
    _ActiveCount   : UINT;
    _IsConfigured  : BOOL;
END_VAR
(*
    AlarmWatcher

    Subject of the Observer pattern. Watches I_Diagnosable devices and tells
    every subscribed I_AlarmListener when a device's fault is raised or
    cleared: once per change, never every scan. Watch() and Subscribe()
    are called while wiring, before the first CyclicLogic().
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Clock        : I_Clock;
END_VAR
_Clock := Clock;
_IsConfigured := Clock <> 0;

METHOD PUBLIC Watch : BOOL
VAR_INPUT
    Device   : I_Diagnosable;
    Severity : E_Severity;
END_VAR
IF Device = 0 OR _DeviceCount >= MaxDevices THEN
    Watch := FALSE;
    RETURN;
END_IF
_Devices[_DeviceCount] := Device;
_Severities[_DeviceCount] := Severity;
_DeviceCount := _DeviceCount + 1;
Watch := TRUE;

METHOD PUBLIC Subscribe : BOOL
VAR_INPUT
    Listener : I_AlarmListener;
END_VAR
VAR
    i : DINT;
END_VAR
IF Listener = 0 OR _ListenerCount >= MaxListeners THEN
    Subscribe := FALSE;
    RETURN;
END_IF
FOR i := 0 TO _ListenerCount - 1 DO   // the same listener only once
    IF _Listeners[i] = Listener THEN
        Subscribe := FALSE;
        RETURN;
    END_IF
END_FOR
_Listeners[_ListenerCount] := Listener;
_ListenerCount := _ListenerCount + 1;
Subscribe := TRUE;

METHOD PUBLIC CyclicLogic
VAR
    i         : DINT;
    IsFaulted : BOOL;
END_VAR
IF NOT _IsConfigured THEN
    RETURN;
END_IF
FOR i := 0 TO _DeviceCount - 1 DO
    IsFaulted := _Devices[i].HasFault;
    IF IsFaulted <> _WasFaulted[i] THEN
        _WasFaulted[i] := IsFaulted;
        IF IsFaulted THEN
            _ActiveCount := _ActiveCount + 1;
        ELSE
            _ActiveCount := _ActiveCount - 1;
        END_IF
        Notify(Device := i, IsRaised := IsFaulted);
    END_IF
END_FOR

METHOD PRIVATE Notify
VAR_INPUT
    Device   : DINT;
    IsRaised : BOOL;
END_VAR
VAR
    Event : ST_AlarmEvent;
    i     : DINT;
END_VAR
Event.Source := _Devices[Device].Name;
Event.Severity := _Severities[Device];
Event.OccurredAt := _Clock.Now;
IF IsRaised THEN
    Event.Change := E_AlarmChange.Raised;
    Event.Text := _Devices[Device].FaultText;
ELSE
    Event.Change := E_AlarmChange.Cleared;
END_IF
FOR i := 0 TO _ListenerCount - 1 DO
    _Listeners[i].OnAlarm(Event := Event);
END_FOR

PROPERTY PUBLIC ActiveCount : UINT
GET: ActiveCount := _ActiveCount;
