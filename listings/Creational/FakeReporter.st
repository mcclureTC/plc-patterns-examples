(*
    ABOUT THIS BLOCK
    From the page "Singleton", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    Because each station receives its dependencies, a test can hand it fakes
    and check what it reported, without an MES anywhere:

    Used here by: FillStationTest.
*)
FUNCTION_BLOCK FakeReporter IMPLEMENTS I_ProductionReporter
VAR
    _LastResult  : ST_FillResult;
    _ReportCount : INT;
    _IsFull      : BOOL;
END_VAR
(*
    FakeReporter

    Test double for I_ProductionReporter. Keeps the last result; the test
    can make it refuse, as a full queue would.
*)

METHOD PUBLIC ReportResult : BOOL
VAR_INPUT
    Result : ST_FillResult;
END_VAR
IF _IsFull THEN
    ReportResult := FALSE;
    RETURN;
END_IF
_LastResult := Result;
_ReportCount := _ReportCount + 1;
ReportResult := TRUE;

METHOD PUBLIC SimulateFull
VAR_INPUT
    Value : BOOL;
END_VAR
_IsFull := Value;

PROPERTY PUBLIC IsConnected : BOOL
GET: IsConnected := TRUE;

PROPERTY PUBLIC LastResult : ST_FillResult
GET: LastResult := _LastResult;

PROPERTY PUBLIC ReportCount : INT
GET: ReportCount := _ReportCount;
