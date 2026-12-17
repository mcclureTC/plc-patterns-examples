(*
    ABOUT THIS BLOCK
    From the page "Execute / Busy / Done / Error", section "Structured Text /
    2. The adapter over the library block".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The adapter is the only place that knows FB_EcCoeSdoRead exists, and the
    only place that has to get its rising edge right.

    Used here by: FacadeMain.
*)
FUNCTION_BLOCK EcCoeSdoAccess IMPLEMENTS I_SdoAccess
VAR
    _NetId     : T_AmsNetId;
    _SlaveAddr : UINT;
    _Index     : WORD;
    _SubIndex  : BYTE;
    _Buffer    : UDINT;
    _ErrorId   : UDINT;
    _State     : E_OperationState;
    _HasSeenBusy : BOOL;
    _Read      : FB_EcCoeSdoRead;
END_VAR
(*
    EcCoeSdoAccess

    Adapts FB_EcCoeSdoRead (Tc2_EtherCAT) to the Execute / Busy / Done /
    Error contract of I_SdoAccess. Reads objects of up to four bytes.
    StartRead() is ignored while Busy. Call CyclicLogic() once per scan.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    NetId        : T_AmsNetId;    // the EtherCAT master's AMS Net ID
    SlaveAddr    : UINT;          // the slave's EtherCAT address
END_VAR
_NetId := NetId;
_SlaveAddr := SlaveAddr;

METHOD PUBLIC StartRead
VAR_INPUT
    Index    : WORD;
    SubIndex : BYTE;
END_VAR
IF _State = E_OperationState.Busy THEN
    RETURN;
END_IF
_Read(bExecute := FALSE);         // guarantee the falling edge the block needs before the next rising one
_Index := Index;
_SubIndex := SubIndex;
_Buffer := 0;                      // objects shorter than four bytes fill only the low bytes
_HasSeenBusy := FALSE;
_State := E_OperationState.Busy;

METHOD PUBLIC CyclicLogic
_Read(sNetId     := _NetId,
      nSlaveAddr := _SlaveAddr,
      nSubIndex  := _SubIndex,
      nIndex     := _Index,
      pDstBuf    := ADR(_Buffer),
      cbBufLen   := SIZEOF(_Buffer),
      bExecute   := _State = E_OperationState.Busy,
      tTimeout   := T#2S);

IF _State <> E_OperationState.Busy THEN
    RETURN;
END_IF

IF _Read.bBusy THEN
    _HasSeenBusy := TRUE;
ELSIF _HasSeenBusy OR _Read.bError THEN   // bBusy has reset, or the read was refused at once
    IF _Read.bError THEN
        _ErrorId := _Read.nErrId;
        _State := E_OperationState.Error;
    ELSE
        _State := E_OperationState.Done;
    END_IF
END_IF

PROPERTY PUBLIC State : E_OperationState
GET: State := _State;

PROPERTY PUBLIC Value : UDINT
GET: Value := _Buffer;

PROPERTY PUBLIC ErrorId : UDINT
GET: ErrorId := _ErrorId;
