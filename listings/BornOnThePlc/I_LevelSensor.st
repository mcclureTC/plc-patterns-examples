(*
    ABOUT THIS INTERFACE
    From the page "Decorator", section "Structured Text / 1. The component
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/decorator/
    This copy is the complete version, from the BottleFiller machine example.

    Role in the pattern: Component. What the Client uses, decorated or not.

    I_LevelSensor from the Open/Closed page, unchanged:

    Used here by: DrainTankCommand, DropoutHold, FieldbusLevelSensor,
    FillSequence, FilteredLevel, LevelBelowPermissive, LevelSensorRouter,
    TankModel.
*)
INTERFACE I_LevelSensor EXTENDS __SYSTEM.IQueryInterface
(*
    I_LevelSensor

    What a sequence needs from a level sensor: the level in percent of the
    tank, and whether that value can be trusted. Check IsValid before using
    Level. Implemented by FieldbusLevelSensor (real), TankModel (simulated),
    and LevelSensorRouter, which forwards to one of them.
*)

PROPERTY Level : REAL   // GET

PROPERTY IsValid : BOOL   // GET
