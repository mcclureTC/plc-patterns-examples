(*
    ABOUT THIS BLOCK
    From the page "O: Open/Closed", section "The usual version".
    https://mccluretc.github.io/SOLID/open-closed/

    The filling station sells well. The next customer uses a level sensor on a
    fieldbus instead of a 4–20 mA signal. The one after that wants a
    simulation mode for commissioning. The usual answer is a type switch:

    Every new sensor type means:

    - editing LevelSensor, which is in your company library and used on every
      machine;
    - adding inputs that most instances never use;
    - re-testing every sensor type, because they all share one body;
    - releasing a new library version, and deciding which machines to update.

    The CASE statement is the tell. Any time you see CASE SomethingType OF,
    that function block will be modified again.

    Nothing else in this project uses it: it is the version the page starts
    from, kept so it can be compared with what replaces it.
*)
FUNCTION_BLOCK LevelSensor
VAR_INPUT
    SensorType        : E_LevelSensorType;
    RawValue          : INT;     // used by Analog
    FieldbusLevel     : DINT;    // used by Fieldbus
    IsCommunicationOk : BOOL;    // used by Fieldbus
    SimulatedLevel    : REAL;    // used by Simulated
    TankHeight        : REAL := 2000.0;
END_VAR
VAR_OUTPUT
    Level   : REAL;
    IsValid : BOOL;
END_VAR

CASE SensorType OF
    E_LevelSensorType.Analog:
        Level := INT_TO_REAL(RawValue) / 27648.0 * 100.0;
        IsValid := RawValue >= 0;
    E_LevelSensorType.Fieldbus:
        Level := DINT_TO_REAL(FieldbusLevel) / 10.0 / TankHeight * 100.0;
        IsValid := IsCommunicationOk;
    E_LevelSensorType.Simulated:
        Level := SimulatedLevel;
        IsValid := TRUE;
END_CASE
