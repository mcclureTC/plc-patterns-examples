(*
    ABOUT THIS BLOCK
    From the page "FB_init in detail", section "Inheritance / Example: three
    levels".
    https://mccluretc.github.io/GettingStarted/fb-init/
    This project's pages use it without listing it, so it is copied here from
    that page.

    A base that every device shares, holding the name shown on the HMI:

    Used here by: Valve.
*)
FUNCTION_BLOCK DeviceBase
VAR
    _Name : STRING(32);
END_VAR
(*
    DeviceBase

    Holds the device name shown on the HMI and in fault messages.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING(32);
END_VAR
_Name := Name;

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;
