(*
    ABOUT THIS BLOCK
    From the page "Proxy", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/

    The proxy has two dependencies, and both are interfaces, so a test gives
    it two doubles: the FakeValve from the Dependency Inversion page, which
    records whether Open() and Close() were called, and a stub authority the
    test controls.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK GuardedValveRefusesOpenButNeverCloseTest EXTENDS TestBase
VAR
    _Valve     : FakeValve;
    _Authority : AuthorityStub;
    _Guarded   : GuardedValve(Valve := _Valve, Authority := _Authority,
                              Source := E_CommandSource.Manual);
END_VAR
(*
    GuardedValveRefusesOpenButNeverCloseTest

    Without authority, Open() doesn't reach the valve but Close() does.
*)

METHOD PUBLIC Run
// Arrange: the caller has no authority
_Authority.SetGranted(IsGranted := FALSE);

// Act
_Guarded.Open();
_Guarded.Close();

// Assert
Check(NOT _Valve.WasOpenCalled, 'Open() without authority does not reach the valve');
Check(_Guarded.RefusedCount = 1, 'the refusal is counted');
Check(_Valve.WasCloseCalled, 'Close() reaches the valve without authority');
