(*
    ABOUT THIS TYPE
    From the page "Singleton", section "Structured Text / 1. The data and the
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    The recipe structure from the Strategy page, with a name added, and a
    result for the MES:

    Used here by: FakeReporter, FillStation, FillStationTest,
    I_ProductionReporter, MesReporter.
*)
TYPE ST_FillResult :
STRUCT
    StationName : STRING(32);
    RecipeName  : STRING(32);
    Target      : REAL;
    FinalValue  : REAL;
    IsOk        : BOOL;
END_STRUCT
END_TYPE
