(*
    ABOUT THIS INTERFACE
    From the page "Decorator", section "Structured Text / 1. The component
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/decorator/

    Role in the pattern: Component. What the Client uses, decorated or not.

    I_LevelSensor from the Open/Closed page, unchanged:

    Used here by: DropoutHold, FieldbusLevelSensor, FillSequence,
    FilteredLevel, OffsetLevel, SimulatedLevelSensor, TankLevelSensor.
*)
INTERFACE I_LevelSensor EXTENDS __SYSTEM.IQueryInterface

PROPERTY Level : REAL      // GET: percent full, 0..100   // GET

PROPERTY IsValid : BOOL    // GET: FALSE on wire break, comms loss or out of range   // GET
