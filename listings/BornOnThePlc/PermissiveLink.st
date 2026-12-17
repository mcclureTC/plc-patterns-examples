(*
    ABOUT THIS BLOCK
    From the page "Chain of Responsibility", section "Structured Text / 2. The
    link".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Handler. Defines the request, Evaluate(), and holds
    the successor: the next handler in the chain.

    Every link passes the question on in the same way, so that part is written
    once, in an abstract base. Each link only supplies its own check.

    Used here by: LevelBelowPermissive, NoFaultPermissive, SignalPermissive,
    ValveClosedPermissive.
*)
FUNCTION_BLOCK ABSTRACT PermissiveLink IMPLEMENTS I_Permissive
VAR
    _Next : I_Permissive;
END_VAR
(*
    PermissiveLink

    One link in a chain of permissives. Evaluate() asks this link's Check():
    a refusal answers for the whole chain, otherwise the question goes to
    the next link. The end of the chain allows.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Next         : I_Permissive;      // 0 at the end of the chain
END_VAR
_Next := Next;

METHOD PUBLIC FINAL Evaluate : ST_Permission
VAR
    Own : ST_Permission;
END_VAR
Own := Check();
IF NOT Own.IsAllowed THEN
    Evaluate := Own;                  // this link answers for the chain
ELSIF _Next <> 0 THEN
    Evaluate := _Next.Evaluate();     // pass the question on
ELSE
    Evaluate := Own;                  // the end of the chain: allowed
END_IF

METHOD PROTECTED ABSTRACT Check : ST_Permission

METHOD PROTECTED Allow : ST_Permission
Allow.IsAllowed := TRUE;

METHOD PROTECTED Refuse : ST_Permission
VAR_INPUT
    Reason : STRING(80);
END_VAR
Refuse.IsAllowed := FALSE;
Refuse.Reason := Reason;
