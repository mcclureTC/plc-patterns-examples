(*
    ABOUT THIS PROGRAM
    From the page "Command / status handshake", section "Structured Text / 3.
    Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/command-status-handshake/

    What this example shows: Let another system ask the PLC to do something,
    and know for certain that the request was seen, accepted or refused, and
    how it ended. The requester numbers each request; the PLC answers with the
    number it's answering, and a state.

    This port takes one request at a time: a request that arrives while the
    last accepted one is still running is refused with a reason, which the HMI
    shows. A requester that needs to queue several at once gets a response per
    request, or simply waits for each one's answer before sending the next.

    To see the handshake at work, step through request 7, a tank drain, from
    the scan the port sees its number to the scan it reports Done. Watch the
    response: every answer carries the request's number.
*)
PROGRAM HandshakeMain
VAR
    Clock       : TaskClock(CycleTime := LTIME#10MS);
    // TankLevel, TankValve and DrainValve as on the Command page
    DrainTank   : DrainTankCommand(DrainValve := DrainValve, Level := TankLevel,
                                   Clock := Clock, Timeout := LTIME#5M);
    FlushLine   : FlushLineCommand(FillValve := TankValve, DrainValve := DrainValve,
                                   Clock := Clock, Duration := LTIME#30S);
    Service     : CommandRunner;
    ServicePort : RequestPort(Request := GVL_Hmi.ServiceRequest,
                              Response := GVL_Hmi.ServiceResponse);
    Request     : ST_Request;
END_VAR

ServicePort.CyclicLogic();
IF ServicePort.HasNew THEN
    Request := ServicePort.Pending;
    IF ServicePort.IsTracking THEN
        ServicePort.Refuse(Reason := 'A service operation is still running');
    ELSE
        CASE Request.Command OF
            E_ServiceRequest.DrainTank:
                IF Service.Enqueue(Command := DrainTank) THEN
                    ServicePort.Accept(Command := DrainTank);
                ELSE
                    ServicePort.Refuse(Reason := 'Drain already queued, or the queue is full');
                END_IF
            E_ServiceRequest.FlushLine:
                IF Service.Enqueue(Command := FlushLine) THEN
                    ServicePort.Accept(Command := FlushLine);
                ELSE
                    ServicePort.Refuse(Reason := 'Flush already queued, or the queue is full');
                END_IF
        ELSE
            ServicePort.Refuse(Reason := 'Unknown request');
        END_CASE
    END_IF
END_IF
Service.CyclicLogic();
