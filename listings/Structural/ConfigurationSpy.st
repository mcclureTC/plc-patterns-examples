(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Test doubles /
    ConfigurationSpy".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Stands in for I_SlaveConfiguration in the Facade test, and counts the
    verifications it's asked to start.

    Used here by: SlaveStatusReportsTheCauseTest.
*)
FUNCTION_BLOCK ConfigurationSpy IMPLEMENTS I_SlaveConfiguration
VAR
    _IsVerified : BOOL;
    _IsBusy     : BOOL;
    _StartCalls : DINT;
END_VAR
(*
    ConfigurationSpy

    Reports busy and verified as the test last set, and counts the
    verifications it was asked to start. A verification that has finished
    without passing is its fault.
*)

METHOD PUBLIC StartVerification
_StartCalls := _StartCalls + 1;

METHOD PUBLIC SetVerified
VAR_INPUT
    IsVerified : BOOL;
END_VAR
_IsVerified := IsVerified;

METHOD PUBLIC SetBusy
VAR_INPUT
    IsBusy : BOOL;
END_VAR
_IsBusy := IsBusy;

PROPERTY PUBLIC StartCalls : DINT
GET: StartCalls := _StartCalls;

PROPERTY PUBLIC IsBusy : BOOL
GET: IsBusy := _IsBusy;

PROPERTY PUBLIC IsVerified : BOOL
GET: IsVerified := _IsVerified;

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsBusy AND NOT _IsVerified;

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsBusy AND NOT _IsVerified THEN
    FaultText := 'Parameters differ from the configuration';
ELSE
    FaultText := '';
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := 'Configuration spy';
