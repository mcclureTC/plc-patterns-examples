(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Test doubles / TableStationStub
    and IndexerFake".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    A station and an index table for the Mediator test. The fake table never
    moves on its own; the test sets whether it's in position.

    Used here by: IndexCoordinatorWaitsForEveryStationTest.
*)
FUNCTION_BLOCK TableStationStub IMPLEMENTS I_TableStation
VAR
    _Name      : STRING;
    _DoneCycle : UDINT;
    _HasFault  : BOOL;
    _FaultText : STRING;
END_VAR
(*
    TableStationStub

    A station that reports whatever finished cycle, and whatever fault,
    the test last set.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING;
END_VAR
_Name := Name;

METHOD PUBLIC SetDoneCycle
VAR_INPUT
    Cycle : UDINT;
END_VAR
_DoneCycle := Cycle;

METHOD PUBLIC SetFault
VAR_INPUT
    FaultText : STRING;
END_VAR
_HasFault := TRUE;
_FaultText := FaultText;

PROPERTY PUBLIC DoneCycle : UDINT
GET: DoneCycle := _DoneCycle;

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _HasFault;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := _FaultText;
