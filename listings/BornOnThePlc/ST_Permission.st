(*
    ABOUT THIS TYPE
    From the page "Chain of Responsibility", section "Structured Text / 1. The
    answer and the interface".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Used here by: CompositionRootMain, I_Permissive, LevelBelowPermissive,
    NoFaultPermissive, PermissiveLink, SignalPermissive,
    ValveClosedPermissive.
*)
TYPE ST_Permission :
STRUCT
    IsAllowed : BOOL;
    Reason    : STRING(80);    // empty when allowed
END_STRUCT
END_TYPE
