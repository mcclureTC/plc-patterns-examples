(*
    ABOUT THIS PROGRAM
    From the page "Memento", section "Structured Text / 5. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/memento/

    What this example shows: Capture a block's state as a value, so it can be
    put back later, without anyone else needing to know what's inside. The
    block makes the snapshot and restores from it; whoever keeps the snapshots
    only stores them.

    Changes are only applied while the fill is idle or done. A new target
    level halfway through a fill would make the sequence stop at a level
    nobody asked for when it started. The HMI keeps its edit screen and grays
    out Apply and Undo while a fill runs.

    GVL_Persistent.ApprovedFill is declared VAR_GLOBAL PERSISTENT, so the
    approved set survives a restart. The history doesn't: after a restart
    there's nothing to undo, which is what an operator expects.
*)
PROGRAM MementoMain
VAR
    Settings     : FillSettings;
    History      : SettingsHistory;
    Before       : ST_FillSettings;
    EditEdge     : R_TRIG;
    UndoEdge     : R_TRIG;
    ApproveEdge  : R_TRIG;
    RevertEdge   : R_TRIG;
    IsIdle       : BOOL;
    // ... TankFill and its devices, as on the other pages ...
END_VAR

IsIdle := TankFill.CurrentStep = E_FillStep.Idle OR TankFill.CurrentStep = E_FillStep.Done;

// An edit from the HMI: snapshot first, then apply the whole edited set
EditEdge(CLK := GVL_Hmi.ApplyEdit);
IF EditEdge.Q AND IsIdle THEN
    Before := Settings.Snapshot();
    IF Settings.Apply(Settings := GVL_Hmi.EditedSettings) THEN
        History.Push(Memento := Before);
    END_IF
END_IF

// Undo: back one edit
UndoEdge(CLK := GVL_Hmi.Undo);
IF UndoEdge.Q AND IsIdle AND History.Count > 0 THEN
    Settings.Apply(Settings := History.Pop());
END_IF

// The approved set: keep it, compare with it, go back to it
ApproveEdge(CLK := GVL_Hmi.Approve);
IF ApproveEdge.Q THEN
    GVL_Persistent.ApprovedFill := Settings.Snapshot();
END_IF
RevertEdge(CLK := GVL_Hmi.RevertToApproved);
IF RevertEdge.Q AND IsIdle THEN
    Before := Settings.Snapshot();
    IF Settings.Apply(Settings := GVL_Persistent.ApprovedFill) THEN
        History.Push(Memento := Before);      // going back to the approved set can be undone too
    END_IF
END_IF
GVL_Hmi.ChangedSinceApproval := FirstDifference(A := Settings.Snapshot(), B := GVL_Persistent.ApprovedFill);
