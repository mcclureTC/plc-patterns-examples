(*
    ABOUT THIS TYPE
    From the page "Command / status handshake", section "Structured Text / 1.
    The request and the response".
    https://mccluretc.github.io/DesignPatterns/patterns/command-status-handshake/

    Used here by: HandshakeMain, RequestPortAnswersEachRequestOnceTest,
    ST_Request.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_ServiceRequest :
(
    None       := 0,
    DrainTank  := 1,
    FlushLine  := 2
);
END_TYPE
