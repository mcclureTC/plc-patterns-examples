(*
    ABOUT THIS BLOCK
    From the page "Queues and ring buffers", section "Structured Text".
    https://mccluretc.github.io/Collections/queues/

    Peek(Position) lets the HMI show every bottle on the conveyor, oldest
    first, with an ordinary loop, without knowing where the head is. It's the
    same idea as the Observer page's AlarmHistory.Entry(Age), counted from the
    other end.

    The filler calls Enqueue() when a bottle leaves it; the capper calls
    Dequeue() when a bottle arrives. Both happen inside the scan, so there's
    no question of one interrupting the other, as long as both stations run in
    the same task.

    Used here by: PartQueueIsFirstInFirstOutTest.
*)
FUNCTION_BLOCK PartQueue
VAR CONSTANT
    Capacity : DINT := 16;
END_VAR
VAR
    _Items    : ARRAY[0..Capacity - 1] OF ST_PartRecord;
    _Head     : DINT;               // the oldest record
    _Count    : DINT;
    _Refused  : DINT;
END_VAR
(*
    PartQueue

    The records of the parts between two stations, oldest first. Refuses
    a record when full: a tracked part must never be dropped silently.
    Dequeue() on an empty queue returns an empty record; check Count.
*)

METHOD PUBLIC Enqueue : BOOL
VAR_INPUT
    Part : ST_PartRecord;
END_VAR
IF _Count >= Capacity THEN
    _Refused := _Refused + 1;
    Enqueue := FALSE;
    RETURN;
END_IF
_Items[(_Head + _Count) MOD Capacity] := Part;
_Count := _Count + 1;
Enqueue := TRUE;

METHOD PUBLIC Dequeue : ST_PartRecord
IF _Count = 0 THEN
    RETURN;                                   // an empty record: Serial 0
END_IF
Dequeue := _Items[_Head];
_Head := (_Head + 1) MOD Capacity;
_Count := _Count - 1;

METHOD PUBLIC Peek : ST_PartRecord
VAR_INPUT
    Position : DINT;                          // 0 = the oldest, the next to come out
END_VAR
IF Position >= 0 AND Position < _Count THEN
    Peek := _Items[(_Head + Position) MOD Capacity];
END_IF

METHOD PUBLIC Clear
_Head := 0;
_Count := 0;

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;

PROPERTY PUBLIC IsFull : BOOL
GET: IsFull := _Count >= Capacity;

PROPERTY PUBLIC RefusedCount : DINT
GET: RefusedCount := _Refused;
