(*
    ABOUT THIS BLOCK
    From the page "Execute / Busy / Done / Error", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/

    The two layers test separately. The adapter wraps a library block that
    needs a real EtherCAT master, so it's tested on a rig, as an integration
    test. Everything above it depends only on I_SdoAccess, so a fake makes it
    testable at a desk, and the fake can do what a real terminal rarely does
    on demand: fail.

    Used here by: CoeVerificationReportsMismatchTest.
*)
FUNCTION_BLOCK SdoAccessFake IMPLEMENTS I_SdoAccess
VAR
    _Values     : ARRAY[0..7] OF UDINT;   // answers, in the order reads are started
    _FailAt     : INT := -1;              // the read that fails; -1 for none
    _ReadCount  : INT;
    _ScansLeft  : INT;
    _Value      : UDINT;
    _State      : E_OperationState;
    _StartCalls : UDINT;
END_VAR
(*
    SdoAccessFake

    Answers each read with the next value the test supplied, two scans
    after it's started, or fails the read the test chose.
*)

METHOD PUBLIC SetAnswer
VAR_INPUT
    ReadNumber : INT;
    Value      : UDINT;
END_VAR
_Values[ReadNumber] := Value;

METHOD PUBLIC FailRead
VAR_INPUT
    ReadNumber : INT;
END_VAR
_FailAt := ReadNumber;

METHOD PUBLIC StartRead
VAR_INPUT
    Index    : WORD;
    SubIndex : BYTE;
END_VAR
_StartCalls := _StartCalls + 1;
IF _State = E_OperationState.Busy THEN
    RETURN;
END_IF
_ScansLeft := 2;
_State := E_OperationState.Busy;

METHOD PUBLIC CyclicLogic
IF _State <> E_OperationState.Busy THEN
    RETURN;
END_IF
_ScansLeft := _ScansLeft - 1;
IF _ScansLeft > 0 THEN
    RETURN;
END_IF
IF _ReadCount = _FailAt THEN
    _State := E_OperationState.Error;
ELSE
    _Value := _Values[_ReadCount];
    _State := E_OperationState.Done;
END_IF
_ReadCount := _ReadCount + 1;

PROPERTY PUBLIC State : E_OperationState
GET: State := _State;

PROPERTY PUBLIC Value : UDINT
GET: Value := _Value;

PROPERTY PUBLIC ErrorId : UDINT
GET: ErrorId := 16#0745;                  // an ADS timeout code, for realism

PROPERTY PUBLIC StartCalls : UDINT
GET: StartCalls := _StartCalls;
