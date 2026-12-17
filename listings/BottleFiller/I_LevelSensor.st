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
