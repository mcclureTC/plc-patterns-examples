(*
    ABOUT THIS BLOCK
    From the page "Composite", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/composite/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The group is tested with stub devices whose faults the test controls, and
    which count their resets. A real two-level tree in the test shows the
    recursion working.

    Used here by: FaultCollectorListsEveryFaultTest.
*)
FUNCTION_BLOCK DeviceStub IMPLEMENTS I_Diagnosable, I_Resettable
VAR
    _Name       : STRING(32);
    _HasFault   : BOOL;
    _FaultText  : STRING(80);
    _ResetCalls : UINT;
END_VAR
(*
    DeviceStub

    A device whose fault is set by the test. Reset() clears it and is
    counted.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING(32);
END_VAR
_Name := Name;

METHOD PUBLIC SetFault
VAR_INPUT
    FaultText : STRING(80);
END_VAR
_HasFault := TRUE;
_FaultText := FaultText;

METHOD PUBLIC Reset
_ResetCalls := _ResetCalls + 1;
_HasFault := FALSE;
_FaultText := '';

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _HasFault;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := _FaultText;

PROPERTY PUBLIC ResetCalls : UINT
GET: ResetCalls := _ResetCalls;
