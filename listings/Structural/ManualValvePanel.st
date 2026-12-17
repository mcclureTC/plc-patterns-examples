(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Devices / ManualValvePanel".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The HMI's open and close buttons for one valve, in the Proxy page's
    wiring. It doesn't check the mode: that's the proxy's job.

    Used here by: ProxyMain.
*)
FUNCTION_BLOCK ManualValvePanel
VAR
    _Valve        : I_FillValve;
    _OpenPressed  : REFERENCE TO BOOL;
    _ClosePressed : REFERENCE TO BOOL;
    _IsConfigured : BOOL;
END_VAR
(*
    ManualValvePanel

    The HMI's open and close buttons for one valve. The HMI sets a button
    variable; the panel acts on it once and clears it. Close wins if both
    are pressed in the same scan.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Valve        : I_FillValve;
    OpenPressed  : REFERENCE TO BOOL;
    ClosePressed : REFERENCE TO BOOL;
END_VAR
_Valve := Valve;
_OpenPressed REF= OpenPressed;
_ClosePressed REF= ClosePressed;
_IsConfigured := Valve <> 0 AND __ISVALIDREF(OpenPressed) AND __ISVALIDREF(ClosePressed);

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
IF _ClosePressed THEN
    _Valve.Close();
ELSIF _OpenPressed THEN
    _Valve.Open();                   // the proxy decides whether it's allowed
END_IF
_OpenPressed := FALSE;
_ClosePressed := FALSE;
