(*
    ABOUT THIS INTERFACE
    From the page "Strategy", section "Structured Text / 2. The sensors the
    strategies need".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    Two new sensor interfaces join I_LevelSensor from the Open/Closed page.
    Their implementations follow the same shape as the level sensors there, so
    they aren't repeated here.

    Used here by: FillByWeight, LoadCellScale, SimulatedScale.
*)
INTERFACE I_WeightSensor EXTENDS __SYSTEM.IQueryInterface

PROPERTY Weight : REAL       // GET: kg   // GET

PROPERTY IsValid : BOOL   // GET
