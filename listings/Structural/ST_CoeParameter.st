(*
    ABOUT THIS TYPE
    From the page "Execute / Busy / Done / Error", section "Structured Text /
    3. The verification".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The verification is an operation too: it starts, it runs for many scans,
    it ends in Done or Error. It's built from a list of expected parameters
    and one I_SdoAccess.

    Used here by: CoeVerification, GVL_Coe.
*)
TYPE ST_CoeParameter :
STRUCT
    Index       : WORD;
    SubIndex    : BYTE;
    Expected    : UDINT;
    Description : STRING(40);
END_STRUCT
END_TYPE
