(*
    ABOUT THIS BLOCK
    From the page "Visitor", section "Structured Text / 4. A visitor that asks
    what a device can do".
    https://mccluretc.github.io/DesignPatterns/patterns/visitor/

    Role in the pattern: ConcreteVisitor. One operation over the whole
    structure, with its own results.

    Only some devices count run hours. MaintenanceDue asks each one, with
    __QUERYINTERFACE, whether it implements the Interface Segregation page's
    I_RunHoursCounter, and skips the ones that don't:

    Used here by: VisitorMain.
*)
FUNCTION_BLOCK MaintenanceDue IMPLEMENTS I_EquipmentVisitor
VAR CONSTANT
    Capacity : DINT := 16;
END_VAR
VAR
    _LimitHours : LREAL;
    _Names      : ARRAY[0..Capacity - 1] OF STRING(32);
    _Hours      : ARRAY[0..Capacity - 1] OF LREAL;
    _Count      : DINT;
    _Dropped    : DINT;
END_VAR
(*
    MaintenanceDue

    Lists every device that counts run hours and has reached LimitHours.
    Devices that don't implement I_RunHoursCounter are skipped.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    LimitHours   : LREAL;
END_VAR
_LimitHours := LimitHours;

METHOD PUBLIC Clear
_Count := 0;
_Dropped := 0;

METHOD PUBLIC Visit
VAR_INPUT
    Device : I_Diagnosable;
    Path   : STRING(255);
END_VAR
VAR
    RunHours : I_RunHoursCounter;
END_VAR
IF Device = 0 OR_ELSE NOT __QUERYINTERFACE(Device, RunHours) THEN
    RETURN;                                   // this device doesn't count run hours
END_IF
IF RunHours.OperatingHours < _LimitHours THEN
    RETURN;
END_IF
IF _Count >= Capacity THEN
    _Dropped := _Dropped + 1;
    RETURN;
END_IF
_Names[_Count] := Device.Name;
_Hours[_Count] := RunHours.OperatingHours;
_Count := _Count + 1;

PROPERTY PUBLIC Count : DINT
GET: Count := _Count;
