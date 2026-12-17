(*
    ABOUT THIS BLOCK
    From the page "Execute / Busy / Done / Error", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/

    The two layers test separately. The adapter wraps a library block that
    needs a real EtherCAT master, so it's tested on a rig, as an integration
    test. Everything above it depends only on I_SdoAccess, so a fake makes it
    testable at a desk, and the fake can do what a real terminal rarely does
    on demand: fail.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK CoeVerificationReportsMismatchTest EXTENDS TestBase
VAR
    _Parameters : ARRAY[0..7] OF ST_CoeParameter := [
        (Index := 16#8000, SubIndex := 16#06, Expected := 1, Description := 'Ch1 filter enabled'),
        (Index := 16#8000, SubIndex := 16#15, Expected := 2, Description := 'Ch1 filter setting')
    ];
    _Sdo        : SdoAccessFake;
    _Verify     : CoeVerification(Name := 'Test slave', Sdo := _Sdo,
                                  Parameters := _Parameters, Count := 2);
    _Scan       : INT;
END_VAR
(*
    CoeVerificationReportsMismatchTest

    A parameter with the wrong value ends the verification in Error, naming
    the parameter. Nothing counts as verified before it has run.
*)

METHOD PUBLIC Run
// Arrange: the first parameter is right, the second is wrong
_Sdo.SetAnswer(ReadNumber := 0, Value := 1);
_Sdo.SetAnswer(ReadNumber := 1, Value := 0);
Check(NOT _Verify.IsVerified, 'not verified before it has run');

// Act
_Verify.StartVerification();
_Verify.StartVerification();                 // a second start while busy is ignored
FOR _Scan := 1 TO 20 DO
    _Verify.CyclicLogic();
END_FOR

// Assert
Check(_Verify.State = E_OperationState.Error, 'ends in Error');
Check(_Verify.FaultText = 'Ch1 filter setting is not as expected', 'names the parameter that is wrong');
Check(NOT _Verify.IsVerified, 'is not verified');
Check(_Sdo.StartCalls = 2, 'read both parameters, once each');
