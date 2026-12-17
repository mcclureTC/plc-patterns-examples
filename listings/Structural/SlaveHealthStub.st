(*
    ABOUT THIS BLOCK
    From the page "Facade", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/

    The facade's whole job is the decision about which layer to report, and
    every part it depends on is an interface. So a test gives it stubs for all
    of them and checks the decision. The tests use the shared TestBase.

    The stubs are small: each one reports whatever the test last set.

    Used here by: SlaveStatusReportsTheCauseTest.
*)
FUNCTION_BLOCK SlaveHealthStub IMPLEMENTS I_SlaveHealth
VAR
    _IsCommunicating : BOOL := TRUE;
END_VAR
(*
    SlaveHealthStub

    Reports communicating or not, as the test last set.
*)

METHOD PUBLIC SetCommunicating
VAR_INPUT
    IsCommunicating : BOOL;
END_VAR
_IsCommunicating := IsCommunicating;

PROPERTY PUBLIC IsCommunicating : BOOL
GET: IsCommunicating := _IsCommunicating;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsCommunicating;

PROPERTY PUBLIC FaultText : STRING
GET:
IF _IsCommunicating THEN
    FaultText := '';
ELSE
    FaultText := 'Not in OP';
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := 'Health stub';
