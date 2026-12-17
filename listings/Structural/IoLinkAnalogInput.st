(*
    ABOUT THIS BLOCK
    From the page "Bridge", section "Structured Text / 3. The sources: where a
    signal comes from".
    https://mccluretc.github.io/DesignPatterns/patterns/bridge/

    Role in the pattern: ConcreteImplementor. Where the signal comes from.

    The status bits are linked to the terminal's status variables in the I/O
    configuration, one BOOL each, so the block never decodes a status word by
    bit position. The health comes from the Facade page's EtherCatSlaveHealth,
    shared by every channel of the same slave. Without it, a slave that drops
    out leaves its last value frozen in the process image, and the channel
    would report it as valid.

    Used here by: BridgeMain.
*)
FUNCTION_BLOCK IoLinkAnalogInput IMPLEMENTS I_AnalogInput
VAR
    _Value        : REFERENCE TO DINT;
    _IsDeviceOk   : REFERENCE TO BOOL;
    _RangeLow     : DINT;
    _RangeHigh    : DINT;
    _IsConfigured : BOOL;
END_VAR
(*
    IoLinkAnalogInput

    The measured value from an IO-Link device's process data. RangeLow
    and RangeHigh are the process data values at the bottom and top of
    the device's measuring range, from its documentation.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Value        : REFERENCE TO DINT;
    IsDeviceOk   : REFERENCE TO BOOL;   // process data valid, device communicating
    RangeLow     : DINT;
    RangeHigh    : DINT;
END_VAR
_Value REF= Value;
_IsDeviceOk REF= IsDeviceOk;
_RangeLow := RangeLow;
_RangeHigh := RangeHigh;
_IsConfigured := __ISVALIDREF(Value) AND __ISVALIDREF(IsDeviceOk) AND RangeHigh > RangeLow;

PROPERTY PUBLIC Fraction : REAL
GET:
IF _IsConfigured THEN
    Fraction := LIMIT(0.0, DINT_TO_REAL(_Value - _RangeLow) / DINT_TO_REAL(_RangeHigh - _RangeLow), 1.0);
ELSE
    Fraction := 0.0;
END_IF

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsConfigured AND_THEN _IsDeviceOk;
