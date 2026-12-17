(*
    ABOUT THIS INTERFACE
    From the page "Chain of Responsibility", section "Structured Text / 1. The
    answer and the interface".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: Handler. Defines the request, Evaluate(), and holds
    the successor: the next handler in the chain.

    The answer is one struct, so Evaluate() returns one value and a caller
    can't take the decision without its reason.

    Used here by: LevelBelowPermissive, NoFaultPermissive, PermissiveLink,
    SignalPermissive, ValveClosedPermissive.
*)
INTERFACE I_Permissive EXTENDS __SYSTEM.IQueryInterface

// Is the action allowed right now? If not, why not. Only reads: no side
// effects, so it's safe to ask every scan.
METHOD Evaluate : ST_Permission
