(*
    ABOUT THIS BLOCK
    From the page "Proxy", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/

    The proxy has two dependencies, and both are interfaces, so a test gives
    it two doubles: the FakeValve from the Dependency Inversion page, which
    records whether Open() and Close() were called, and a stub authority the
    test controls.

    Used here by: GuardedValveRefusesOpenButNeverCloseTest.
*)
FUNCTION_BLOCK AuthorityStub IMPLEMENTS I_CommandAuthority
VAR
    _IsGranted : BOOL;
END_VAR
(*
    AuthorityStub

    Grants or refuses every requester, as the test last set.
*)

METHOD PUBLIC HasAuthority : BOOL
VAR_INPUT
    Requester : E_CommandSource;
END_VAR
HasAuthority := _IsGranted;

METHOD PUBLIC SetGranted
VAR_INPUT
    IsGranted : BOOL;
END_VAR
_IsGranted := IsGranted;
