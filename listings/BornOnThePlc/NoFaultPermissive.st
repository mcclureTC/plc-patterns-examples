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
FUNCTION_BLOCK NoFaultPermissive EXTENDS PermissiveLink
VAR
    _Device       : I_Diagnosable;
    _IsConfigured : BOOL;
END_VAR
(*
    NoFaultPermissive

    Allows while a device reports no fault. The refusal carries the
    device's own fault text.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Next         : I_Permissive;      // for PermissiveLink
    Device       : I_Diagnosable;
END_VAR
_Device := Device;
_IsConfigured := Device <> 0;

METHOD PROTECTED Check : ST_Permission
IF NOT _IsConfigured THEN
    Check := Refuse(Reason := 'Permissive not configured');
ELSIF _Device.HasFault THEN
    Check := Refuse(Reason := CONCAT(CONCAT(_Device.Name, ': '), _Device.FaultText));
ELSE
    Check := Allow();
END_IF
