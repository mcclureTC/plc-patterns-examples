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
FUNCTION_BLOCK ValveClosedPermissive EXTENDS PermissiveLink
VAR
    _Valve        : I_FillValve;
    _IsConfigured : BOOL;
END_VAR
(*
    ValveClosedPermissive

    Allows while a valve reports IsClosed.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Next         : I_Permissive;      // for PermissiveLink
    Valve        : I_FillValve;
END_VAR
_Valve := Valve;
_IsConfigured := Valve <> 0;

METHOD PROTECTED Check : ST_Permission
IF NOT _IsConfigured THEN
    Check := Refuse(Reason := 'Permissive not configured');
ELSIF NOT _Valve.IsClosed THEN
    Check := Refuse(Reason := CONCAT(_Valve.Name, ' is not closed'));
ELSE
    Check := Allow();
END_IF
