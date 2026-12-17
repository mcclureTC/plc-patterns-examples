(*
    ABOUT THIS BLOCK
    From the page "Why 100 lines to turn on a light?", section "The object
    version".
    https://mccluretc.github.io/GettingStarted/why-100-lines/

    A lamp on a digital output, with the terminal's open-load diagnostic:

    Used here by: MAIN, Test_LampBlinks.
*)
FUNCTION_BLOCK DigitalLamp IMPLEMENTS I_Lamp
VAR CONSTANT
    BlinkHalfPeriod : LTIME := LTIME#500MS;
END_VAR
VAR
    _Output       : REFERENCE TO BOOL;
    _OpenLoad     : REFERENCE TO BOOL;     // diagnostic bit from the output terminal
    _Clock        : I_Clock;
    _Pattern      : E_LampPattern;
    _PatternSince : LTIME;
    _IsConfigured : BOOL;
END_VAR
(*
    DigitalLamp

    A lamp on a digital output: steady, off, or blinking at one second per
    cycle. Reports a broken lamp from the output terminal's open-load bit.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Output       : REFERENCE TO BOOL;
    OpenLoad     : REFERENCE TO BOOL;
    Clock        : I_Clock;
END_VAR
_Output REF= Output;
_OpenLoad REF= OpenLoad;
_Clock := Clock;
_IsConfigured := __ISVALIDREF(Output) AND __ISVALIDREF(OpenLoad) AND Clock <> 0;

METHOD PUBLIC Show
VAR_INPUT
    Pattern : E_LampPattern;
END_VAR
IF NOT _IsConfigured THEN
    RETURN;
END_IF
IF Pattern <> _Pattern THEN
    _Pattern := Pattern;
    _PatternSince := _Clock.Now;
END_IF

METHOD PUBLIC CyclicLogic
VAR
    HalfPeriods : ULINT;
END_VAR
IF NOT _IsConfigured THEN
    RETURN;
END_IF
CASE _Pattern OF
    E_LampPattern.On:
        _Output := TRUE;
    E_LampPattern.Blink:
        HalfPeriods := LTIME_TO_ULINT(_Clock.Now - _PatternSince) / LTIME_TO_ULINT(BlinkHalfPeriod);
        _Output := (HalfPeriods MOD 2) = 0;
ELSE
    _Output := FALSE;
END_CASE

PROPERTY PUBLIC IsBroken : BOOL
GET: IsBroken := _IsConfigured AND_THEN (_Output AND _OpenLoad);
