(*
    ABOUT THIS FUNCTION
    From the page "Memento", section "Structured Text / 4. Comparing two
    snapshots".
    https://mccluretc.github.io/DesignPatterns/patterns/memento/

    Comparing REALs with <> is right here: both values are copies of the same
    kind of number, not results of two calculations, so "changed" means
    changed. The function lives next to the struct, because it's the one other
    place that has to know the fields.

    Used here by: MementoMain.
*)
FUNCTION FirstDifference : STRING(32)
VAR_INPUT
    A : ST_FillSettings;
    B : ST_FillSettings;
END_VAR

IF A.TargetLevel <> B.TargetLevel THEN
    FirstDifference := 'Target level';
ELSIF A.OpenTimeout <> B.OpenTimeout THEN
    FirstDifference := 'Open timeout';
ELSIF A.FilterGain <> B.FilterGain THEN
    FirstDifference := 'Filter gain';
ELSIF A.HighLimit <> B.HighLimit THEN
    FirstDifference := 'High limit';
ELSE
    FirstDifference := '';                    // the same settings
END_IF
