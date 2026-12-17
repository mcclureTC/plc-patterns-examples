(*
    ABOUT THIS TYPE
    From the page "Command / status handshake", section "Structured Text / 1.
    The request and the response".
    https://mccluretc.github.io/DesignPatterns/patterns/command-status-handshake/

    Used here by: RequestPort, RequestPortAnswersEachRequestOnceTest,
    ST_Response.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_RequestState :
(
    Idle     := 0,      // nothing answered yet
    Accepted := 1,      // seen and accepted; waiting to start
    Busy     := 2,
    Done     := 3,
    Refused  := 4,      // seen and not accepted; Reason says why
    Error    := 5       // accepted, and ended badly; Reason says why
);
END_TYPE
