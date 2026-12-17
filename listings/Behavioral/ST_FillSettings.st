(*
    ABOUT THIS TYPE
    From the page "Memento", section "Structured Text / 1. The memento".
    https://mccluretc.github.io/DesignPatterns/patterns/memento/

    Role in the pattern: Memento. Holds the saved state.

    Only values: no REFERENCE TO, no POINTER TO and no interfaces. An
    assignment copies a reference or an interface as a link, so a snapshot
    holding one would still point at the live object, and "restoring" it would
    restore nothing. A memento that copies cleanly is one made only of values.

    Version says which layout the snapshot was made with. When a later
    software release adds a field, a snapshot saved by the older one is
    recognized and refused, or converted, rather than read with its fields
    shifted.

    Used here by: FillSettings, FirstDifference, GVL_Hmi, GVL_Persistent,
    MementoMain, SettingsHistory, UndoGoesBackOneEditAtATimeTest.
*)
TYPE ST_FillSettings :
STRUCT
    Version     : UINT;         // layout version: refuse a snapshot from another one
    TargetLevel : REAL;         // percent full
    OpenTimeout : TIME;         // how long the fill valve may take to open
    FilterGain  : REAL;         // level filter, 0 < gain <= 1
    HighLimit   : REAL;         // percent; the fill is refused above it
END_STRUCT
END_TYPE
