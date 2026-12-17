(*
    ABOUT THIS INTERFACE
    From the page "Singleton", section "Structured Text / 1. The data and the
    interfaces".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    Three roles, three interfaces:

    Used here by: FakeReporter, FillStation, MesReporter.
*)
INTERFACE I_ProductionReporter EXTENDS __SYSTEM.IQueryInterface

// Queue a result for the MES. Returns FALSE if it couldn't be queued;
// the caller must then raise an alarm, not drop the result.
METHOD ReportResult : BOOL
VAR_INPUT
    Result : ST_FillResult;
END_VAR

PROPERTY IsConnected : BOOL   // GET
