(*
    ABOUT THIS BLOCK
    From the page "Chain of Responsibility", section "Structured Text / 3.
    Four links".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: ConcreteHandler. Handles the request if it can (here,
    by refusing), and otherwise passes it to its successor.

    Each link's FB_init repeats the base's Next parameter and adds its own,
    because a derived block's FB_init must declare the same parameters as its
    base. The FB_init page explains why.

    Used here by: CompositionRootMain.
*)
FUNCTION_BLOCK SignalPermissive EXTENDS PermissiveLink
VAR
    _Signal       : REFERENCE TO BOOL;
    _Reason       : STRING(80);
    _IsConfigured : BOOL;
END_VAR
(*
    SignalPermissive

    Allows while a digital signal is TRUE: air pressure, a cooling water
    flow switch, a ready signal from the next station.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Next         : I_Permissive;      // for PermissiveLink
    Signal       : REFERENCE TO BOOL;
    Reason       : STRING(80);
END_VAR
_Signal REF= Signal;
_Reason := Reason;
_IsConfigured := __ISVALIDREF(Signal);

METHOD PROTECTED Check : ST_Permission
IF NOT _IsConfigured THEN
    Check := Refuse(Reason := 'Permissive not configured');
ELSIF NOT _Signal THEN
    Check := Refuse(Reason := _Reason);
ELSE
    Check := Allow();
END_IF
