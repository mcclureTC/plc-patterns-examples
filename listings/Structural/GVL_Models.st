(*
    ABOUT THIS VARIABLE LIST
    From the page "Flyweight", section "What survives: shared, unchanging
    data".
    https://mccluretc.github.io/DesignPatterns/patterns/flyweight/

    The idea is still useful in its plain form. Forty valves of the same model
    share the model's data: its travel time, its feedback delay, its name in
    the parts list. Declare it once, and give every valve a reference to it:

    Nothing else in this project uses it.
*)
VAR_GLOBAL CONSTANT                          // GVL_Models: one entry per model used on the machine
    SmallSolenoidValve : ST_ValveModel := (PartNumber := 'SV-10', TravelTime := T#150MS, FaultDelay := T#1S);
    LargeAngleValve    : ST_ValveModel := (PartNumber := 'AV-50', TravelTime := T#900MS, FaultDelay := T#3S);
END_VAR
