(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Test doubles / DiagnosableStub".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Any device with a name that can report a fault. Used by the Facade,
    Observer and Chain of Responsibility tests.

    Used here by: AlarmWatcherReportsChangesOnlyTest.
*)
FUNCTION_BLOCK DiagnosableStub IMPLEMENTS I_Diagnosable
VAR
    _Name      : STRING;
    _HasFault  : BOOL;
    _FaultText : STRING;
END_VAR
(*
    DiagnosableStub

    Any device with a name that can report a fault. Reports the fault the
    test last set, until the test clears it.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING;
END_VAR
_Name := Name;

METHOD PUBLIC SetFault
VAR_INPUT
    FaultText : STRING;
END_VAR
_HasFault := TRUE;
_FaultText := FaultText;

METHOD PUBLIC ClearFault
_HasFault := FALSE;
_FaultText := '';

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := _HasFault;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := _FaultText;
