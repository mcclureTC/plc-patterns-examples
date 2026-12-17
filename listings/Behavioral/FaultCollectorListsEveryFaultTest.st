(*
    ABOUT THIS BLOCK
    From the page "Visitor", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/visitor/

    A small real tree of the Composite page's DeviceStubs is the best fixture:
    the test controls the faults, and the walk is the real one.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK FaultCollectorListsEveryFaultTest EXTENDS TestBase
VAR
    _TankValve  : DeviceStub(Name := 'Tank valve');
    _DrainValve : DeviceStub(Name := 'Drain valve');
    _Gripper    : DeviceStub(Name := 'Gripper');
    _Filling    : EquipmentGroup(Name := 'Filling');
    _PickPlace  : EquipmentGroup(Name := 'Pick and place');
    _Machine    : EquipmentGroup(Name := 'Line 1');
    _Faults     : FaultCollector;
    _First      : ST_FaultEntry;
    _Second     : ST_FaultEntry;
END_VAR
(*
    FaultCollectorListsEveryFaultTest

    Every faulted device in the tree is listed once, in tree order, with
    the path to it. Devices without a fault are not listed.
*)

METHOD PUBLIC Run
// Arrange: a two-level tree, two faults in different stations
Check(_Filling.AddChild(Child := _TankValve) AND _Filling.AddChild(Child := _DrainValve), 'the filling station is built');
Check(_PickPlace.AddChild(Child := _Gripper), 'the pick-and-place is built');
Check(_Machine.AddChild(Child := _Filling) AND _Machine.AddChild(Child := _PickPlace), 'the machine is built');
_DrainValve.SetFault(FaultText := 'No feedback');
_Gripper.SetFault(FaultText := 'Not closed in time');

// Act
_Faults.Clear();
_Machine.Accept(Visitor := _Faults, Path := '');

// Assert
_First := _Faults.Entry(Index := 0);
_Second := _Faults.Entry(Index := 1);
Check(_Faults.Count = 2, 'both faults are listed, and only those');
Check(_First.Name = 'Drain valve' AND _First.Path = 'Line 1 / Filling', 'the first names its device and path');
Check(_Second.Name = 'Gripper' AND _Second.Path = 'Line 1 / Pick and place', 'the second is from the other station');
