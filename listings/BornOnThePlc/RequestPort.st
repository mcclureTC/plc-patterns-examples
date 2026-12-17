(*
    ABOUT THIS BLOCK
    From the page "Command / status handshake", section "Structured Text / 2.
    The port".
    https://mccluretc.github.io/DesignPatterns/patterns/command-status-handshake/

    Role in the pattern: Replier. Writes only the response, and answers each
    request number once.

    RequestPort owns one request and one response, given to it as references,
    and does the handshake. It doesn't decide anything: whoever owns it says
    whether to accept, and what to do.

    Used here by: HandshakeMain, RequestPortAnswersEachRequestOnceTest.
*)
FUNCTION_BLOCK RequestPort
VAR
    _Request      : REFERENCE TO ST_Request;     // read only
    _Response     : REFERENCE TO ST_Response;    // written only here
    _LastId       : UDINT;
    _Pending      : ST_Request;
    _HasNew       : BOOL;
    _Tracked      : I_Command;
    _IsSynced     : BOOL;
    _IsConfigured : BOOL;
END_VAR
(*
    RequestPort

    One requester's channel into the PLC. CyclicLogic() spots a new
    request number, copies the whole request once, and reports HasNew for
    that one scan. The owner then calls Accept(), AcceptDone() or
    Refuse(). An accepted command is followed until it ends, and its state
    is reported in the response.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Request      : REFERENCE TO ST_Request;
    Response     : REFERENCE TO ST_Response;
END_VAR
_Request REF= Request;
_Response REF= Response;
_IsConfigured := __ISVALIDREF(Request) AND __ISVALIDREF(Response);

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
_HasNew := FALSE;

IF NOT _IsSynced THEN                          // first scan after a PLC start
    _IsSynced := TRUE;
    _LastId := _Request.Id;                    // whatever is there now is not new
    IF _Request.Id <> 0 THEN
        _Response.AnsweringId := _Request.Id;
        _Response.State := E_RequestState.Refused;
        _Response.Reason := 'PLC restarted; request not carried out';
    END_IF
    RETURN;
END_IF

IF _Request.Id <> _LastId AND _Request.Id <> 0 THEN
    _LastId := _Request.Id;
    _Pending := _Request;                      // one copy: command, parameter and number together
    _HasNew := TRUE;
END_IF

IF _Tracked <> 0 THEN                          // report how the accepted command is going
    CASE _Tracked.State OF
        E_OperationState.Busy:
            _Response.State := E_RequestState.Busy;
        E_OperationState.Done:
            _Response.State := E_RequestState.Done;
            _Tracked := 0;
        E_OperationState.Error:
            _Response.State := E_RequestState.Error;
            _Response.Reason := _Tracked.FaultText;
            _Tracked := 0;
    END_CASE
END_IF

METHOD PUBLIC Accept
VAR_INPUT
    Command : I_Command;                       // followed until it ends
END_VAR
Answer(State := E_RequestState.Accepted, Reason := '');
_Tracked := Command;

METHOD PUBLIC AcceptDone                        // for requests carried out at once
Answer(State := E_RequestState.Done, Reason := '');

METHOD PUBLIC Refuse
VAR_INPUT
    Reason : STRING(80);
END_VAR
Answer(State := E_RequestState.Refused, Reason := Reason);

METHOD PRIVATE Answer
VAR_INPUT
    State  : E_RequestState;
    Reason : STRING(80);
END_VAR
_Response.AnsweringId := _Pending.Id;
_Response.State := State;
_Response.Reason := Reason;

PROPERTY PUBLIC HasNew : BOOL
GET: HasNew := _HasNew;

PROPERTY PUBLIC Pending : ST_Request
GET: Pending := _Pending;

PROPERTY PUBLIC IsTracking : BOOL
GET: IsTracking := _Tracked <> 0;
