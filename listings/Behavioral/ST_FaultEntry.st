(*
    ABOUT THIS TYPE
    From the page "Visitor", section "Structured Text / 3. A visitor: every
    active fault".
    https://mccluretc.github.io/DesignPatterns/patterns/visitor/

    Used here by: FaultCollector, FaultCollectorListsEveryFaultTest.
*)
TYPE ST_FaultEntry :
STRUCT
    Path : STRING(255);
    Name : STRING(32);
    Text : STRING(80);
END_STRUCT
END_TYPE
