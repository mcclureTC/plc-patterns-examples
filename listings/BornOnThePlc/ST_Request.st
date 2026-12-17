(*
    ABOUT THIS TYPE
    From the page "Command / status handshake", section "Structured Text / 1.
    The request and the response".
    https://mccluretc.github.io/DesignPatterns/patterns/command-status-handshake/

    Role in the pattern: Request and Reply. Each has one writer.

    Id is the request number. The requester writes the command and its
    parameter, and the Id last, so that by the time the PLC sees a new number,
    the rest of the request is already there. Zero means "no request yet".

    Used here by: GVL_Hmi, HandshakeMain, RequestPort,
    RequestPortAnswersEachRequestOnceTest.
*)
TYPE ST_Request :                 // written only by the requester
STRUCT
    Command   : E_ServiceRequest;
    Parameter : DINT;
    Id        : UDINT;            // changes for every new request; write it last
END_STRUCT
END_TYPE
