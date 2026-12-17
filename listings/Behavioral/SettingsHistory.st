(*
    ABOUT THIS BLOCK
    From the page "Memento", section "Structured Text / 3. The caretaker".
    https://mccluretc.github.io/DesignPatterns/patterns/memento/

    Role in the pattern: Caretaker. Keeps mementos, and never looks inside or
    changes them.

    The history is a stack with a fixed depth: undo goes back through the
    edits in reverse order, and the eleventh edit pushes the oldest snapshot
    out. Popping from an empty history returns an all-zero set, which Apply()
    refuses because its Version is 0. Check Count first anyway.

    Used here by: MementoMain, UndoGoesBackOneEditAtATimeTest.
*)
FUNCTION_BLOCK SettingsHistory
VAR CONSTANT
    Capacity : DINT := 10;
END_VAR
VAR
    _Items : ARRAY[0..Capacity - 1] OF ST_FillSettings;
    _Next  : DINT;
    _Count : DINT;
END_VAR
(*
    SettingsHistory

    The last Capacity snapshots, newest on top. Push() adds one; when full,
    the oldest is overwritten. Pop() removes and returns the newest. Never
    reads or changes what's inside a snapshot.
*)

METHOD PUBLIC Push
VAR_INPUT
    Memento : ST_FillSettings;
END_VAR
_Items[_Next] := Memento;
_Next := (_Next + 1) MOD Capacity;
_Count := MIN(_Count + 1, Capacity);

METHOD PUBLIC Pop : ST_FillSettings
IF _Count = 0 THEN
    RETURN;                                   // an empty set: Version 0, which Apply() refuses
END_IF
_Next := (_Next + Capacity - 1) MOD Capacity;
Pop := _Items[_Next];
_Count := _Count - 1;

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;
