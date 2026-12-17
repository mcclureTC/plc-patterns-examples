(*
    ABOUT THIS BLOCK
    From the page "Memento", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/memento/

    The originator and the caretaker need no doubles at all: they're tested
    with real snapshots.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK UndoGoesBackOneEditAtATimeTest EXTENDS TestBase
VAR
    _Settings : FillSettings;
    _History  : SettingsHistory;
    _Edit     : ST_FillSettings;
END_VAR
(*
    UndoGoesBackOneEditAtATimeTest

    Two edits, each recorded before it's applied, are undone in reverse
    order, and a refused edit records nothing.
*)

METHOD PUBLIC Run
// Two edits: 80 % -> 70 % -> 60 %
_Edit := _Settings.Snapshot();
_Edit.TargetLevel := 70.0;
_History.Push(Memento := _Settings.Snapshot());
Check(_Settings.Apply(Settings := _Edit), 'the first edit is applied');
_Edit.TargetLevel := 60.0;
_History.Push(Memento := _Settings.Snapshot());
Check(_Settings.Apply(Settings := _Edit), 'the second edit is applied');

// A refused edit changes nothing
_Edit.TargetLevel := 99.0;                    // above the high limit
Check(NOT _Settings.Apply(Settings := _Edit), 'a target above the high limit is refused');
Check(_Settings.TargetLevel = 60.0, 'the refused edit left the settings as they were');

// Undo twice
Check(_Settings.Apply(Settings := _History.Pop()), 'the first undo applies');
Check(_Settings.TargetLevel = 70.0, 'the first undo goes back to 70 %');
Check(_Settings.Apply(Settings := _History.Pop()), 'the second undo applies');
Check(_Settings.TargetLevel = 80.0 AND _History.Count = 0, 'the second undo goes back to 80 %, and the history is empty');

// Nothing left to undo
Check(NOT _Settings.Apply(Settings := _History.Pop()), 'an empty history gives a set that is refused');
