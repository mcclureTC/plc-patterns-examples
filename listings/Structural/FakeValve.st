(*
    ABOUT THIS BLOCK
    From the page "D: Dependency Inversion", section "Testing it".
    https://mccluretc.github.io/SOLID/dependency-inversion/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Because the sequence only knows interfaces, a test can wire it to fakes
    and run a whole fill at once:

    Used here by: GuardedValveRefusesOpenButNeverCloseTest.
*)
FUNCTION_BLOCK FakeValve IMPLEMENTS I_FillValve
VAR
    _WasOpenCalled  : BOOL;
    _WasCloseCalled : BOOL;
    _IsAtOpen       : BOOL;
    _HasFault       : BOOL;
END_VAR
(*
    FakeValve

    Test double for I_FillValve. Records calls; the test decides where the
    valve is and whether it has a fault.
*)

METHOD PUBLIC Open
_WasOpenCalled := TRUE;

METHOD PUBLIC Close
_WasCloseCalled := TRUE;

METHOD PUBLIC SimulatePosition
VAR_INPUT
    IsAtOpen : BOOL;
END_VAR
_IsAtOpen := IsAtOpen;

METHOD PUBLIC SimulateFault
VAR_INPUT
    HasFault : BOOL;
END_VAR
_HasFault := HasFault;

PROPERTY PUBLIC IsOpen : BOOL
GET: IsOpen := _IsAtOpen;

PROPERTY PUBLIC IsClosed : BOOL
GET: IsClosed := NOT _IsAtOpen;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _HasFault;

PROPERTY PUBLIC Name : STRING
GET: Name := 'FakeValve';

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := '';

PROPERTY PUBLIC WasOpenCalled : BOOL
GET: WasOpenCalled := _WasOpenCalled;

PROPERTY PUBLIC WasCloseCalled : BOOL
GET: WasCloseCalled := _WasCloseCalled;
