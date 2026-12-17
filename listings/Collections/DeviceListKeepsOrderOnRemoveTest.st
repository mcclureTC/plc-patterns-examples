(*
    ABOUT THIS BLOCK
    From the page "Lists with a count", section "Testing it".
    https://mccluretc.github.io/Collections/lists/

    Companion tests: the seventeenth AddDevice() is refused; Item() outside 0
    to Count - 1 returns 0; and removing the only entry leaves an empty list
    whose loops run zero times.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK DeviceListKeepsOrderOnRemoveTest EXTENDS TestBase
VAR
    _A    : DeviceStub(Name := 'A');      // the Composite page's stub
    _B    : DeviceStub(Name := 'B');
    _C    : DeviceStub(Name := 'C');
    _List : DeviceList;
END_VAR
(*
    DeviceListKeepsOrderOnRemoveTest

    Adding refuses duplicates; removing from the middle keeps the order of
    the rest, and the count follows.
*)

METHOD PUBLIC Run
Check(_List.Count = 0 AND _List.PositionOf(Device := _A) = -1, 'an empty list has nothing in it');
Check(_List.AddDevice(Device := _A) AND _List.AddDevice(Device := _B) AND _List.AddDevice(Device := _C), 'three devices are added');
Check(NOT _List.AddDevice(Device := _B), 'a device already in the list is refused');

Check(_List.Remove(Device := _B), 'the middle device is removed');
Check(_List.Count = 2 AND _List.PositionOf(Device := _C) = 1, 'the last device moved down; the order is kept');
Check(NOT _List.Remove(Device := _B), 'removing it again is refused');
