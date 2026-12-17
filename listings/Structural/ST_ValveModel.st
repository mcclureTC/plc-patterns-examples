(*
    ABOUT THIS TYPE
    From the page "Flyweight", section "What survives: shared, unchanging
    data".
    https://mccluretc.github.io/DesignPatterns/patterns/flyweight/

    The idea is still useful in its plain form. Forty valves of the same model
    share the model's data: its travel time, its feedback delay, its name in
    the parts list. Declare it once, and give every valve a reference to it:

    Used here by: GVL_Models.
*)
TYPE ST_ValveModel :
STRUCT
    PartNumber : STRING(32);
    TravelTime : TIME;
    FaultDelay : TIME;
END_STRUCT
END_TYPE
