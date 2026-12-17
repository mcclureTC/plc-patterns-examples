(*
    ABOUT THIS BLOCK
    From the page "Command / status handshake", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/command-status-handshake/

    The port takes references to a request and a response, so a test gives it
    two plain struct variables and plays the requester itself. The Command
    page's CommandSpy, which finishes after a set number of scans, stands in
    for the command.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK RequestPortAnswersEachRequestOnceTest EXTENDS TestBase
VAR
    _Request  : ST_Request;
    _Response : ST_Response;
    _Port     : RequestPort(Request := _Request, Response := _Response);
    _Drain    : CommandSpy(Name := 'Drain', Scans := 2);
END_VAR
(*
    RequestPortAnswersEachRequestOnceTest

    A new number is reported once, answered with that number, followed
    to Done, and a repeated write of the same number is ignored.
*)

METHOD PUBLIC Run
// First scan after start-up: nothing waiting, nothing new
_Port.CyclicLogic();
Check(NOT _Port.HasNew AND _Response.AnsweringId = 0, 'nothing is new at start-up');

// The requester sends request 1
_Request.Command := E_ServiceRequest.DrainTank;
_Request.Id := 1;
_Port.CyclicLogic();
Check(_Port.HasNew, 'a new number is reported');
_Port.Accept(Command := _Drain);
_Drain.Start();
Check(_Response.AnsweringId = 1 AND _Response.State = E_RequestState.Accepted, 'it is answered with its number');

// The same number again: not new
_Port.CyclicLogic();
Check(NOT _Port.HasNew, 'a repeated number is not new');

// The command runs to the end; the response follows it
_Drain.CyclicLogic();
_Port.CyclicLogic();
Check(_Response.State = E_RequestState.Busy, 'busy while the command runs');
_Drain.CyclicLogic();
_Port.CyclicLogic();
Check(_Response.State = E_RequestState.Done AND NOT _Port.IsTracking, 'done when the command is done');
