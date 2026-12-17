(*
    ABOUT THIS BLOCK
    From the page "FB_init in detail", section "Inheritance / Example: three
    levels".
    https://mccluretc.github.io/GettingStarted/fb-init/
    This project's pages use it without listing it, so it is copied here from
    that page.

    A valve extends it. Its FB_init repeats Name, which it never uses, because
    the base needs it, and adds its own Output:

    Used here by: NoFeedbackValveRig, SolenoidValveRig.
*)
FUNCTION_BLOCK Valve EXTENDS DeviceBase
VAR
    _Output       : REFERENCE TO BOOL;
    _IsConfigured : BOOL;
END_VAR
(*
    Valve

    One output-driven valve. Name is handled by DeviceBase.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING(32);         // required by DeviceBase.FB_init; not used here
    Output       : REFERENCE TO BOOL;  // Valve's own parameter
END_VAR
// No SUPER^.FB_init(): DeviceBase.FB_init has already run, with the same Name.
_Output REF= Output;
_IsConfigured := __ISVALIDREF(Output);
