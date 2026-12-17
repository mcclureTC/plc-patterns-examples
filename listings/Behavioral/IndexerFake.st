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
FUNCTION_BLOCK IndexerFake IMPLEMENTS I_Indexer
VAR
    _IsInPosition : BOOL;
    _IndexCalls   : DINT;
END_VAR
(*
    IndexerFake

    Counts the index steps it's asked for. It never moves on its own: the
    test sets whether it's in position.
*)

METHOD PUBLIC Index
_IndexCalls := _IndexCalls + 1;

METHOD PUBLIC SetInPosition
VAR_INPUT
    IsInPosition : BOOL;
END_VAR
_IsInPosition := IsInPosition;

PROPERTY PUBLIC IndexCalls : DINT
GET: IndexCalls := _IndexCalls;

PROPERTY PUBLIC IsInPosition : BOOL
GET: IsInPosition := _IsInPosition;

PROPERTY PUBLIC Name : STRING
GET: Name := 'Index table (fake)';

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := FALSE;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := '';
