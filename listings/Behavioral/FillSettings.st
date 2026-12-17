(*
    ABOUT THIS BLOCK
    From the page "Memento", section "Structured Text / 2. The originator".
    https://mccluretc.github.io/DesignPatterns/patterns/memento/

    Role in the pattern: Originator. Creates a memento of its state, and
    restores its state from one.

    - Only it knows what's inside. Snapshot() and Apply() are the only ways in
      and out of the whole set. The blocks that use the settings read them
      through the properties.
    - A set is applied whole, or not at all. A snapshot that fails one check
      changes nothing. There's no moment where half the new values and half
      the old ones are in use.
    - Restoring is applying. A snapshot from the history, from the approved
      set, or from the HMI's edit screen goes through the same checks. A
      snapshot can't be trusted just because the PLC made it: the limits may
      have changed since.

    Used here by: MementoMain, UndoGoesBackOneEditAtATimeTest.
*)
FUNCTION_BLOCK FillSettings
VAR CONSTANT
    CurrentVersion : UINT := 1;
END_VAR
VAR
    _Current : ST_FillSettings := (Version := 1, TargetLevel := 80.0, OpenTimeout := T#5S,
                                   FilterGain := 0.1, HighLimit := 95.0);
    _Refused : UDINT;
END_VAR
(*
    FillSettings

    Owns the fill's tunable settings. Snapshot() returns a copy; Apply()
    takes a whole set, checks it, and either uses all of it or none of it.
    Edits from the HMI and restores from a snapshot go through the same
    Apply(), so both are checked the same way.
*)

METHOD PUBLIC Snapshot : ST_FillSettings
Snapshot := _Current;

METHOD PUBLIC Apply : BOOL
VAR_INPUT
    Settings : ST_FillSettings;
END_VAR
IF Settings.Version <> CurrentVersion
   OR Settings.HighLimit > 100.0
   OR Settings.TargetLevel <= 0.0
   OR Settings.TargetLevel >= Settings.HighLimit
   OR Settings.FilterGain <= 0.0
   OR Settings.FilterGain > 1.0
   OR Settings.OpenTimeout < T#500MS THEN
    _Refused := _Refused + 1;
    Apply := FALSE;
    RETURN;                                   // nothing is changed
END_IF
_Current := Settings;
Apply := TRUE;

PROPERTY PUBLIC TargetLevel : REAL
GET: TargetLevel := _Current.TargetLevel;

PROPERTY PUBLIC OpenTimeout : TIME
GET: OpenTimeout := _Current.OpenTimeout;

PROPERTY PUBLIC FilterGain : REAL
GET: FilterGain := _Current.FilterGain;

PROPERTY PUBLIC HighLimit : REAL
GET: HighLimit := _Current.HighLimit;

PROPERTY PUBLIC RefusedCount : UDINT
GET: RefusedCount := _Refused;
