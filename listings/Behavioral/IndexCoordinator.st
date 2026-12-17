(*
    ABOUT THIS BLOCK
    From the page "Mediator", section "Structured Text / 2. The mediator".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    Role in the pattern: ConcreteMediator. Knows every colleague, and holds
    the rule that coordinates them.

    - The rule is in one place. "Work while stopped, turn when all are done"
      is the whole of CyclicLogic(). No station and no drive contains any part
      of it.
    - It knows its colleagues only by interface. It holds I_TableStations and
      an I_Indexer. It never asks how a station does its work.
    - It doesn't do the colleagues' work. It doesn't press caps or stamp
      dates. The moment it does, it starts to become the one block that knows
      everything, which is the failure this pattern was meant to prevent.
    - It says what it's waiting for. WaitingFor names the first station that
      hasn't finished, which is exactly what the operator wants to see when
      the table doesn't turn.

    Used here by: IndexCoordinatorWaitsForEveryStationTest, IndexTableMain.
*)
FUNCTION_BLOCK IndexCoordinator IMPLEMENTS I_IndexCoordinator, I_Cyclic
VAR CONSTANT
    MaxStations : DINT := 12;
END_VAR
VAR
    _Indexer       : I_Indexer;
    _Stations      : ARRAY[0..MaxStations - 1] OF I_TableStation;
    _Count         : DINT;
    _Phase         : E_IndexPhase;
    _Cycle         : UDINT;
    _HasLeftPlace  : BOOL;
    _IsConfigured  : BOOL;
END_VAR
(*
    IndexCoordinator

    Mediator for a rotary index table. Lets the stations work while the
    table is stopped, and turns the table once every station has finished
    the current cycle. Holds no station logic: each station decides how to
    do its own work. Call CyclicLogic() before the stations.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Indexer      : I_Indexer;
END_VAR
_Indexer := Indexer;
_IsConfigured := Indexer <> 0;

METHOD PUBLIC AddStation : BOOL
VAR_INPUT
    Station : I_TableStation;
END_VAR
VAR
    i : DINT;
END_VAR
IF Station = 0 OR _Count >= MaxStations THEN
    AddStation := FALSE;
    RETURN;
END_IF
FOR i := 0 TO _Count - 1 DO
    IF _Stations[i] = Station THEN
        AddStation := FALSE;
        RETURN;
    END_IF
END_FOR
_Stations[_Count] := Station;
_Count := _Count + 1;
AddStation := TRUE;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured OR _Count = 0 THEN
    RETURN;
END_IF
CASE _Phase OF
    E_IndexPhase.Undefined:                   // start-up: begin with the table where it is
        IF _Indexer.IsInPosition THEN
            _Cycle := _Cycle + 1;
            _Phase := E_IndexPhase.Working;
        END_IF

    E_IndexPhase.Working:
        IF FirstNotDone() = _Count AND FirstFaulted() = _Count AND NOT _Indexer.HasFault THEN
            _Indexer.Index();
            _HasLeftPlace := FALSE;
            _Phase := E_IndexPhase.Indexing;
        END_IF

    E_IndexPhase.Indexing:
        IF NOT _Indexer.IsInPosition THEN
            _HasLeftPlace := TRUE;            // it has started to move
        ELSIF _HasLeftPlace THEN
            _Cycle := _Cycle + 1;             // stopped in the next position: a new cycle
            _Phase := E_IndexPhase.Working;
        END_IF
END_CASE

METHOD PRIVATE FirstNotDone : DINT
VAR
    i : DINT;
END_VAR
FOR i := 0 TO _Count - 1 DO
    IF _Stations[i].DoneCycle <> _Cycle THEN
        FirstNotDone := i;
        RETURN;
    END_IF
END_FOR
FirstNotDone := _Count;                       // every station has finished this cycle

METHOD PRIVATE FirstFaulted : DINT
VAR
    i : DINT;
END_VAR
FOR i := 0 TO _Count - 1 DO
    IF _Stations[i].HasFault THEN
        FirstFaulted := i;
        RETURN;
    END_IF
END_FOR
FirstFaulted := _Count;

METHOD PRIVATE StationName : STRING
VAR_INPUT
    Index : DINT;
END_VAR
IF Index < _Count THEN
    StationName := _Stations[Index].Name;
END_IF

PROPERTY PUBLIC Cycle : UDINT
GET: Cycle := _Cycle;

PROPERTY PUBLIC MayWork : BOOL
GET: MayWork := _Phase = E_IndexPhase.Working AND_THEN _Indexer.IsInPosition;

PROPERTY PUBLIC Phase : E_IndexPhase
GET: Phase := _Phase;

PROPERTY PUBLIC WaitingFor : STRING
GET: WaitingFor := StationName(Index := FirstNotDone());
