(*
    ABOUT THIS TYPE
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

    Used here by: LevelSensor.
*)
{attribute 'qualified_only'}
TYPE E_LevelSensorType :
(
    Analog,
    Fieldbus,
    Simulated
);
END_TYPE
