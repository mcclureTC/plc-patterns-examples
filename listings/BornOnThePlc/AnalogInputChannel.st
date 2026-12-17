(*
    ABOUT THIS BLOCK
    From the page "Bridge", section "Structured Text / 3. The sources: where a
    signal comes from".
    https://mccluretc.github.io/DesignPatterns/patterns/bridge/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: ConcreteImplementor. Where the signal comes from.

    The status bits are linked to the terminal's status variables in the I/O
    configuration, one BOOL each, so the block never decodes a status word by
    bit position. The health comes from the Facade page's EtherCatSlaveHealth,
    shared by every channel of the same slave. Without it, a slave that drops
    out leaves its last value frozen in the process image, and the channel
    would report it as valid.

    Used here by: GVL_Devices.
*)
FUNCTION_BLOCK AnalogInputChannel IMPLEMENTS I_AnalogInput, I_Diagnosable
VAR
    _Name         : STRING(32);
    _Value        : REFERENCE TO INT;
    _Underrange   : REFERENCE TO BOOL;
    _Overrange    : REFERENCE TO BOOL;
    _Error        : REFERENCE TO BOOL;
    _FullScale    : INT;
    _Health       : I_SlaveHealth;
    _IsConfigured : BOOL;
END_VAR
(*
    AnalogInputChannel

    One channel of an analog input terminal: its value and its status
    bits, linked in the I/O configuration, and the health of the slave
    it belongs to. FullScale is the raw value at the top of the signal
    range, from the terminal's documentation.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING(32);
    Value        : REFERENCE TO INT;
    Underrange   : REFERENCE TO BOOL;
    Overrange    : REFERENCE TO BOOL;
    Error        : REFERENCE TO BOOL;
    FullScale    : INT;
    Health       : I_SlaveHealth;
END_VAR
_Name := Name;
_Value REF= Value;
_Underrange REF= Underrange;
_Overrange REF= Overrange;
_Error REF= Error;
_FullScale := FullScale;
_Health := Health;
_IsConfigured := __ISVALIDREF(Value) AND __ISVALIDREF(Underrange) AND __ISVALIDREF(Overrange)
                 AND __ISVALIDREF(Error) AND FullScale > 0 AND Health <> 0;

PROPERTY PUBLIC Fraction : REAL
GET:
IF _IsConfigured THEN
    Fraction := LIMIT(0.0, INT_TO_REAL(_Value) / INT_TO_REAL(_FullScale), 1.0);
ELSE
    Fraction := 0.0;
END_IF

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := NOT HasFault;

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsConfigured OR_ELSE (NOT _Health.IsCommunicating OR _Error OR _Underrange OR _Overrange);

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsConfigured THEN
    FaultText := 'Channel not configured';
ELSIF NOT _Health.IsCommunicating THEN
    FaultText := 'No communication';    // the cause, not the frozen value it leaves behind
ELSIF _Error THEN
    FaultText := 'Channel error';
ELSIF _Underrange THEN
    FaultText := 'Underrange';
ELSIF _Overrange THEN
    FaultText := 'Overrange';
ELSE
    FaultText := '';
END_IF
