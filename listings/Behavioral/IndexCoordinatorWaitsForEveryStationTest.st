(*
    ABOUT THIS BLOCK
    From the page "Mediator", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    The mediator is tested with stub stations that report whatever cycle the
    test sets, and a fake indexer whose position the test controls:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK IndexCoordinatorWaitsForEveryStationTest EXTENDS TestBase
VAR
    _Table       : IndexerFake;
    _Coordinator : IndexCoordinator(Indexer := _Table);
    _Capper      : TableStationStub(Name := 'Capper');
    _Stamp       : TableStationStub(Name := 'Date stamp');
    _Waiting     : STRING;
END_VAR
(*
    IndexCoordinatorWaitsForEveryStationTest

    The table turns only once every station has finished the current
    cycle, and a new cycle starts only after the table has moved and
    stopped again.
*)

METHOD PUBLIC Run
// Arrange: two stations, the table in position
Check(_Coordinator.AddStation(Station := _Capper), 'the capper is added');
Check(_Coordinator.AddStation(Station := _Stamp), 'the stamp is added');
_Table.SetInPosition(IsInPosition := TRUE);
_Coordinator.CyclicLogic();
Check(_Coordinator.Cycle = 1 AND _Coordinator.MayWork, 'cycle 1 starts, and the stations may work');

// One station finished: no index, and the other is named
_Stamp.SetDoneCycle(Cycle := 1);
_Coordinator.CyclicLogic();
_Waiting := _Coordinator.WaitingFor;
Check(_Table.IndexCalls = 0, 'the table waits while the capper works');
Check(_Waiting = 'Capper', 'it says it is waiting for the capper');

// Both finished: index
_Capper.SetDoneCycle(Cycle := 1);
_Coordinator.CyclicLogic();
Check(_Table.IndexCalls = 1 AND NOT _Coordinator.MayWork, 'it indexes, and the stations may not work');

// Still in the old position: not a new cycle yet
_Coordinator.CyclicLogic();
Check(_Coordinator.Cycle = 1, 'no new cycle before the table has moved');

// Moves, then stops: cycle 2
_Table.SetInPosition(IsInPosition := FALSE);
_Coordinator.CyclicLogic();
_Table.SetInPosition(IsInPosition := TRUE);
_Coordinator.CyclicLogic();
Check(_Coordinator.Cycle = 2 AND _Coordinator.MayWork, 'cycle 2 starts when the table stops again');
