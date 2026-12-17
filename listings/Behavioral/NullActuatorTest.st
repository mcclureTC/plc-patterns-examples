(*
    ABOUT THIS BLOCK
    From the page "Null Object", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/null-object/

    The null object is tested like any other implementation of I_Actuator. If
    you have a contract test for the interface, it must pass that too.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK NullActuatorTest EXTENDS TestBase
VAR
    _Clamp       : NullActuator(Name := 'Test clamp');
END_VAR
(*
    NullActuatorTest

    Checks that NullActuator keeps the I_Actuator contract: consistent
    positions, moves that complete at once, and no faults.
*)

METHOD PUBLIC Run
Check(_Clamp.IsRetracted AND NOT _Clamp.IsExtended, 'retracted at power-up');

_Clamp.Extend();
Check(_Clamp.IsExtended AND NOT _Clamp.IsRetracted, 'extended at once');

_Clamp.Retract();
Check(_Clamp.IsRetracted AND NOT _Clamp.IsExtended, 'retracted at once');

_Clamp.Reset();
Check(NOT _Clamp.HasFault, 'never faults');
Check(_Clamp.Name = 'Test clamp', 'name shown on the HMI');
