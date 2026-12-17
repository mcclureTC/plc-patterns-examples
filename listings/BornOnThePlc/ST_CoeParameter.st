(*
    ABOUT THIS TYPE
    From the page "Execute / Busy / Done / Error", section "Structured Text /
    3. The verification".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/

    The verification is an operation too: it starts, it runs for many scans,
    it ends in Done or Error. It's built from a list of expected parameters
    and one I_SdoAccess.

    Used here by: CoeVerification, CoeVerificationReportsMismatchTest,
    GVL_Coe.
*)
TYPE ST_CoeParameter :
STRUCT
    Index       : WORD;
    SubIndex    : BYTE;
    Expected    : UDINT;
    Description : STRING(40);
END_STRUCT
END_TYPE
