(*
    ABOUT THIS TYPE
    From the page "Queues and ring buffers", section "Structured Text".
    https://mccluretc.github.io/Collections/queues/

    Used here by: PartQueue, PartQueueIsFirstInFirstOutTest.
*)
TYPE ST_PartRecord :
STRUCT
    Serial     : DINT;
    IsFillOk   : BOOL;
    FillWeight : REAL;      // grams
END_STRUCT
END_TYPE
