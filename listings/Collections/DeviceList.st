(*
    ABOUT THIS BLOCK
    From the page "Lists with a count", section "A list of devices".
    https://mccluretc.github.io/Collections/lists/

    The example holds I_Diagnosables: a list of devices a service screen
    shows, which the operator can add to and remove from.

    Used here by: DeviceListKeepsOrderOnRemoveTest.
*)
FUNCTION_BLOCK DeviceList
VAR CONSTANT
    Capacity : DINT := 16;
END_VAR
VAR
    _Items : ARRAY[0..Capacity - 1] OF I_Diagnosable;
    _Count : DINT;
END_VAR
(*
    DeviceList

    Up to Capacity devices, each at most once. AddDevice() refuses 0, a device
    already in the list, and a full list. Remove() keeps the order of the
    others.
*)

METHOD PUBLIC AddDevice : BOOL
VAR_INPUT
    Device : I_Diagnosable;
END_VAR
IF Device = 0 OR _Count >= Capacity THEN
    AddDevice := FALSE;
    RETURN;
END_IF
IF PositionOf(Device := Device) >= 0 THEN        // a set: each device once
    AddDevice := FALSE;
    RETURN;
END_IF
_Items[_Count] := Device;
_Count := _Count + 1;
AddDevice := TRUE;

METHOD PUBLIC Remove : BOOL
VAR_INPUT
    Device : I_Diagnosable;
END_VAR
VAR
    Found : DINT;
    i     : DINT;
END_VAR
Found := PositionOf(Device := Device);
IF Found < 0 THEN
    Remove := FALSE;
    RETURN;
END_IF
FOR i := Found TO _Count - 2 DO               // close the gap: everything after moves down one
    _Items[i] := _Items[i + 1];
END_FOR
_Count := _Count - 1;
_Items[_Count] := 0;                          // don't leave a stale link in the unused slot
Remove := TRUE;

METHOD PUBLIC PositionOf : DINT
VAR_INPUT
    Device : I_Diagnosable;
END_VAR
VAR
    i : DINT;
END_VAR
FOR i := 0 TO _Count - 1 DO
    IF _Items[i] = Device THEN
        PositionOf := i;
        RETURN;
    END_IF
END_FOR
PositionOf := -1;                                // not in the list

METHOD PUBLIC Item : I_Diagnosable
VAR_INPUT
    Index : DINT;
END_VAR
IF Index >= 0 AND Index < _Count THEN
    Item := _Items[Index];
END_IF                                         // out of range: 0, which the caller must check

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;
