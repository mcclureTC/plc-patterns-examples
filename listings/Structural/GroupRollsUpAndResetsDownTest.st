(*
    ABOUT THIS BLOCK
    From the page "Composite", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/composite/

    The group is tested with stub devices whose faults the test controls, and
    which count their resets. A real two-level tree in the test shows the
    recursion working.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK GroupRollsUpAndResetsDownTest EXTENDS TestBase
VAR
    _TankValve  : DeviceStub(Name := 'Tank valve');
    _DrainValve : DeviceStub(Name := 'Drain valve');
    _Filling    : EquipmentGroup(Name := 'Filling');
    _Machine    : EquipmentGroup(Name := 'Line 1');
    _Text       : STRING;
END_VAR
(*
    GroupRollsUpAndResetsDownTest

    A device fault shows at every level above it, with a path to the
    device. A reset at the top reaches every device below it.
*)

METHOD PUBLIC Run
// Arrange: a two-level tree
Check(_Filling.AddChild(Child := _TankValve), 'the tank valve is added');
Check(_Filling.AddChild(Child := _DrainValve), 'the drain valve is added');
Check(NOT _Filling.AddChild(Child := _DrainValve), 'the same child is refused a second time');
Check(NOT _Filling.AddChild(Child := _Filling), 'a group is refused as its own child');
Check(_Machine.AddChild(Child := _Filling), 'the station is added to the machine');
Check(NOT _Machine.HasFault, 'no fault while no device has one');

// Act: one device faults
_DrainValve.SetFault(FaultText := 'No feedback');

// Assert: it shows at every level, with the path
Check(_Filling.HasFault AND _Machine.HasFault, 'the fault shows at the station and the machine');
_Text := _Machine.FaultText;
Check(_Text = 'Filling: Drain valve: No feedback', 'the machine$'s text names the path to the device');

// Act and assert: a reset at the top reaches both devices
_Machine.Reset();
Check(_TankValve.ResetCalls = 1 AND _DrainValve.ResetCalls = 1, 'a machine reset reaches every device');
Check(NOT _Machine.HasFault, 'the machine is clear once its devices are');
