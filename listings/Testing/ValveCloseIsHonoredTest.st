(*
    ABOUT THIS BLOCK
    From the page "Contract tests", section "The contract, as tests / Close()
    is always honored".
    https://mccluretc.github.io/Testing/contract-tests/

    The manual-mode valve fails it as soon as its rig puts it in manual mode.
    That's a good reason for the rig to try every mode the valve has, not only
    the default.

    Used here by: ValveContractTests.
*)
FUNCTION_BLOCK ValveCloseIsHonoredTest EXTENDS TestBase
VAR
    _Rig   : I_ValveRig;
    _Valve : I_FillValve;
    _Scan  : INT;
END_VAR
(*
    ValveCloseIsHonoredTest

    Contract of I_FillValve: Close() is always honored. An open valve
    reports IsClosed within 20 scans of Close().
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Rig          : I_ValveRig;
END_VAR
_Rig := Rig;

METHOD PUBLIC Run
IF _Rig = 0 THEN
    RETURN;
END_IF
_Valve := _Rig.Valve;

// Arrange: an open valve
_Valve.Open();
FOR _Scan := 1 TO 20 DO
    _Rig.CyclicLogic();
END_FOR
Check(_Valve.IsOpen, 'the valve opens');

// Act
_Valve.Close();
FOR _Scan := 1 TO 20 DO
    _Rig.CyclicLogic();
END_FOR

// Assert
Check(_Valve.IsClosed, 'Close() is honored');
Check(NOT _Valve.IsOpen, 'a closed valve does not also report open');
