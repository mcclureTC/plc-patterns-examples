(*
    ABOUT THIS BLOCK
    From the page "Queues and ring buffers", section "Testing it".
    https://mccluretc.github.io/Collections/queues/

    Companion tests: Dequeue() on an empty queue returns serial 0 and leaves
    the count at 0; Peek() matches the order Dequeue() would give; and the
    overwriting version keeps the newest sixteen.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK PartQueueIsFirstInFirstOutTest EXTENDS TestBase
VAR
    _Queue : PartQueue;
    _Part  : ST_PartRecord;
    _Out   : ST_PartRecord;
    i      : DINT;
END_VAR
(*
    PartQueueIsFirstInFirstOutTest

    Records come out in the order they went in, also after the indexes
    have wrapped past the end of the array, and a full queue refuses.
*)

METHOD PUBLIC Run
// Fill it, and one more
FOR i := 1 TO 16 DO
    _Part.Serial := i;
    Check(_Queue.Enqueue(Part := _Part), 'a record fits while there is room');
END_FOR
_Part.Serial := 17;
Check(NOT _Queue.Enqueue(Part := _Part) AND _Queue.RefusedCount = 1, 'the seventeenth is refused and counted');

// Take ten out, put ten more in: the indexes wrap
FOR i := 1 TO 10 DO
    _Out := _Queue.Dequeue();
    Check(_Out.Serial = i, 'records come out oldest first');
END_FOR
FOR i := 17 TO 26 DO
    _Part.Serial := i;
    Check(_Queue.Enqueue(Part := _Part), 'room again after taking ten out');
END_FOR

// The rest come out in order, across the wrap
FOR i := 11 TO 26 DO
    _Out := _Queue.Dequeue();
    Check(_Out.Serial = i, 'order is kept across the end of the array');
END_FOR
Check(_Queue.Count = 0, 'the queue is empty again');
