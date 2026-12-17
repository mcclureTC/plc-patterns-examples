(*
    ABOUT THIS BLOCK
    From the page "Execute / Busy / Done / Error", section "Structured Text /
    3. The verification".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The verification is an operation too: it starts, it runs for many scans,
    it ends in Done or Error. It's built from a list of expected parameters
    and one I_SdoAccess.

    Used here by: FacadeMain.
*)
FUNCTION_BLOCK CoeVerification IMPLEMENTS I_SlaveConfiguration
VAR CONSTANT
    MaxParameters : UINT := 8;
END_VAR
VAR
    _Name         : STRING;
    _Sdo          : I_SdoAccess;
    _Parameters   : REFERENCE TO ARRAY[0..MaxParameters - 1] OF ST_CoeParameter;
    _Count        : UINT;
    _Next         : UINT;
    _State        : E_OperationState;
    _FaultText    : STRING;
    _IsConfigured : BOOL;
END_VAR
(*
    CoeVerification

    Reads each expected CoE parameter back from one slave and compares it.
    Ends Done if all match, Error at the first mismatch or failed read.
    StartVerification() is ignored while Busy. Call CyclicLogic() once per
    scan; it drives the SDO access it owns.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING;
    Sdo          : I_SdoAccess;
    Parameters   : REFERENCE TO ARRAY[0..MaxParameters - 1] OF ST_CoeParameter;
    Count        : UINT;          // how many entries of Parameters are used
END_VAR
_Name := Name;
_Sdo := Sdo;
_Parameters REF= Parameters;
_Count := MIN(Count, MaxParameters);
_IsConfigured := Sdo <> 0 AND __ISVALIDREF(Parameters) AND Count > 0;

METHOD PUBLIC StartVerification
IF NOT _IsConfigured OR _State = E_OperationState.Busy THEN
    RETURN;
END_IF
_Next := 0;
_FaultText := '';
_State := E_OperationState.Busy;
_Sdo.StartRead(Index := _Parameters[0].Index, SubIndex := _Parameters[0].SubIndex);

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
_Sdo.CyclicLogic();

IF _State <> E_OperationState.Busy THEN
    RETURN;
END_IF

CASE _Sdo.State OF
    E_OperationState.Error:
        _FaultText := CONCAT('Could not read ', _Parameters[_Next].Description);
        _State := E_OperationState.Error;

    E_OperationState.Done:
        IF _Sdo.Value <> _Parameters[_Next].Expected THEN
            _FaultText := CONCAT(_Parameters[_Next].Description, ' is not as expected');
            _State := E_OperationState.Error;
        ELSIF _Next + 1 >= _Count THEN
            _State := E_OperationState.Done;
        ELSE
            _Next := _Next + 1;
            _Sdo.StartRead(Index := _Parameters[_Next].Index, SubIndex := _Parameters[_Next].SubIndex);
        END_IF
ELSE
    ;                              // Busy: wait. Idle: can't happen while we are Busy.
END_CASE

PROPERTY PUBLIC State : E_OperationState
GET: State := _State;

PROPERTY PUBLIC IsBusy : BOOL
GET: IsBusy := _State = E_OperationState.Busy;

PROPERTY PUBLIC IsVerified : BOOL
GET: IsVerified := _State = E_OperationState.Done;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsConfigured OR _State = E_OperationState.Error;

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsConfigured THEN
    FaultText := 'SDO access or parameter list missing';
ELSE
    FaultText := _FaultText;
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;
