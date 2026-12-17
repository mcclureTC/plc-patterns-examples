(*
    ABOUT THIS INTERFACE
    From the page "Bridge", section "Structured Text / 1. The bridge: what
    crosses it".
    https://mccluretc.github.io/DesignPatterns/patterns/bridge/

    Role in the pattern: Abstraction. What the machine logic uses.

    IsValid crosses too, already combined. A device never has to ask whether
    the terminal is communicating, or what its status bits say. The source
    folds all of that into one answer.

    The device interfaces are the ones the machine logic already uses.
    I_LevelSensor is the Open/Closed page's interface; I_PressureSensor is the
    same shape, in bar:

    Used here by: LinePressureSensor.
*)
INTERFACE I_PressureSensor EXTENDS __SYSTEM.IQueryInterface

PROPERTY Pressure : REAL    // GET: bar   // GET

PROPERTY IsValid : BOOL   // GET
