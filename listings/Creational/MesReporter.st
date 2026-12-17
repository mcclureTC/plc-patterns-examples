(*
    ABOUT THIS BLOCK
    From the page "Singleton", section "Structured Text / 2. The one MES
    reporter".
    https://mccluretc.github.io/DesignPatterns/patterns/singleton/

    The queue is what makes "one instance" work with several callers. Two
    stations can both report in the same cycle; the MES still sees one message
    at a time.

    Used here by: GVL_Mes, SingletonMain.
*)
FUNCTION_BLOCK MesReporter IMPLEMENTS I_ProductionReporter
VAR CONSTANT
    QueueSize : INT := 16;
END_VAR
VAR
    _Queue       : ARRAY[0..QueueSize - 1] OF ST_FillResult;
    _Head        : INT;                    // the next result to send
    _Count       : INT;
    _IsConnected : BOOL;
END_VAR
(*
    MesReporter

    The machine's one connection to the MES. Results from every station are
    queued and sent one at a time over the single session. Declare exactly
    one, in the composition root, and pass it to the stations that report.

    The transport (TCP, OPC UA, a vendor MES library) lives in SendNext and
    CheckConnection. It's platform-specific and isn't shown here.
*)

METHOD PUBLIC ReportResult : BOOL
VAR_INPUT
    Result : ST_FillResult;
END_VAR
IF _Count >= QueueSize THEN
    ReportResult := FALSE;                 // full: the caller raises an alarm
    RETURN;
END_IF
_Queue[(_Head + _Count) MOD QueueSize] := Result;
_Count := _Count + 1;
ReportResult := TRUE;

METHOD PUBLIC CyclicLogic
_IsConnected := CheckConnection();
IF _IsConnected AND _Count > 0 THEN
    IF SendNext(Result := _Queue[_Head]) THEN   // TRUE once the MES has acknowledged it
        _Head := (_Head + 1) MOD QueueSize;
        _Count := _Count - 1;
    END_IF
END_IF

METHOD PRIVATE SendNext : BOOL
VAR_INPUT
    Result : ST_FillResult;
END_VAR
// Send through your MES or communication library, over several cycles if
// needed. Return TRUE once the MES has acknowledged this result.
SendNext := FALSE;

METHOD PRIVATE CheckConnection : BOOL
// Return TRUE while the MES session is up.
CheckConnection := FALSE;

PROPERTY PUBLIC IsConnected : BOOL
GET: IsConnected := _IsConnected;
