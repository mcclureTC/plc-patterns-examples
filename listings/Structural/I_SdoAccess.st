(*
    ABOUT THIS INTERFACE
    From the page "Execute / Busy / Done / Error", section "Structured Text /
    1. The contract for one SDO read".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Used here by: CoeVerification, EcCoeSdoAccess.
*)
INTERFACE I_SdoAccess EXTENDS __SYSTEM.IQueryInterface

// Start reading one CoE object. Ignored while a read is Busy.
METHOD StartRead
VAR_INPUT
    Index    : WORD;
    SubIndex : BYTE;
END_VAR

METHOD CyclicLogic                  // call once per scan, by the block that owns this access

PROPERTY State : E_OperationState   // GET

PROPERTY Value : UDINT              // GET: the value read; valid in Done only   // GET

PROPERTY ErrorId : UDINT            // GET: the ADS error code; valid in Error only   // GET
