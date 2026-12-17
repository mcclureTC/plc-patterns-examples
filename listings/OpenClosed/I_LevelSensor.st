(*
    ABOUT THIS INTERFACE
    From the page "O: Open/Closed", section "Applying it".
    https://mccluretc.github.io/SOLID/open-closed/

    Describe what the rest of the program needs from a level sensor, as an
    interface:

    Used here by: AnalogLevelSensor, FieldbusLevelSensor,
    SimulatedLevelSensor.
*)
INTERFACE I_LevelSensor EXTENDS __SYSTEM.IQueryInterface

PROPERTY Level : REAL      // GET: percent full, 0..100   // GET

PROPERTY IsValid : BOOL    // GET: FALSE on wire break, comms loss or out of range   // GET
