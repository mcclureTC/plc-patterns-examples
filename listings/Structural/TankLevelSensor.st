(*
    ABOUT THIS BLOCK
    From the page "Bridge", section "Structured Text / 2. The devices: what a
    signal means".
    https://mccluretc.github.io/DesignPatterns/patterns/bridge/

    Role in the pattern: RefinedAbstraction. What the device is: it knows the
    tank's geometry, or the sensor's range.

    Used here by: BridgeMain, TankLevelSensorScalesItsSignalTest.
*)
FUNCTION_BLOCK TankLevelSensor IMPLEMENTS I_LevelSensor
VAR
    _Input        : I_AnalogInput;
    _EmptyAt      : REAL;
    _FullAt       : REAL;
    _IsConfigured : BOOL;
END_VAR
(*
    TankLevelSensor

    A tank's level in percent, from any analog signal. EmptyAt and FullAt
    are the signal fractions at which this tank, with this sensor mounted
    where it is, is empty and full. Knows nothing about terminals.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Input        : I_AnalogInput;
    EmptyAt      : REAL;       // signal fraction at 0 % full
    FullAt       : REAL;       // signal fraction at 100 % full
END_VAR
_Input := Input;
_EmptyAt := EmptyAt;
_FullAt := FullAt;
_IsConfigured := Input <> 0 AND FullAt > EmptyAt;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsConfigured AND_THEN _Input.IsValid;

PROPERTY PUBLIC Level : REAL
GET:
IF IsValid THEN
    Level := LIMIT(0.0, (_Input.Fraction - _EmptyAt) / (_FullAt - _EmptyAt) * 100.0, 100.0);
ELSE
    Level := 0.0;
END_IF
