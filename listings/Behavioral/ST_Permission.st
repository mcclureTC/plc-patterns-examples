(*
    ABOUT THIS TYPE
    From the page "Chain of Responsibility", section "Structured Text / 1. The
    answer and the interface".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/

    Used here by: FirstRefusalAnswersForTheChainTest, I_Permissive,
    LevelBelowPermissive, NoFaultPermissive, PermissiveChainMain,
    PermissiveLink, PermissiveList, PermissiveSpy and others.
*)
TYPE ST_Permission :
STRUCT
    IsAllowed : BOOL;
    Reason    : STRING(80);    // empty when allowed
END_STRUCT
END_TYPE
