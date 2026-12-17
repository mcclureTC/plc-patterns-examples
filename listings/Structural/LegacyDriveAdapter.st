(*
    ABOUT THIS BLOCK
    From the page "Adapter", section "Structured Text / 4. The vendor block
    adapter".
    https://mccluretc.github.io/DesignPatterns/patterns/adapter/

    Role in the pattern: Adapter. Implements the Target by translating every
    call into its Adaptee's language.

    The vendor's library also defines ST_VDrvIo, the process image it expects.
    To compile the example without that library, use the stand-in on the
    Supporting code page.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK LegacyDriveAdapter IMPLEMENTS I_SpeedDrive
VAR
    _Drive            : FB_VDrvSpeed;          // the adaptee: owned here, invisible everywhere else
    _DriveIo          : REFERENCE TO ST_VDrvIo;
    _MaxSpeedRpm      : INT;
    _Name             : STRING(32);
    _Speed            : REAL;                  // percent
    _IsRunRequested   : BOOL;
    _IsResetRequested : BOOL;
    _IsConfigured     : BOOL;
END_VAR
(*
    LegacyDriveAdapter

    Makes the vendor's FB_VDrvSpeed block look like an I_SpeedDrive. Owns the
    vendor block and calls it once per cycle; nothing else in the program
    sees it.

    Call CyclicLogic() once per cycle, after the code that uses the drive.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING(32);
    MaxSpeedRpm  : INT;
    DriveIo      : REFERENCE TO ST_VDrvIo;
END_VAR
_Name := Name;
_MaxSpeedRpm := MaxSpeedRpm;
_DriveIo REF= DriveIo;
_IsConfigured := MaxSpeedRpm > 0 AND __ISVALIDREF(DriveIo);

METHOD PUBLIC Start
IF NOT HasFault THEN
    _IsRunRequested := TRUE;
END_IF

METHOD PUBLIC Stop
_IsRunRequested := FALSE;

METHOD PUBLIC SetSpeed
VAR_INPUT
    Speed : REAL;                              // percent
END_VAR
_Speed := LIMIT(0.0, Speed, 100.0);

METHOD PUBLIC Reset
_IsResetRequested := TRUE;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF

IF _Drive.bError THEN
    _IsRunRequested := FALSE;                  // a fault cancels the run request
END_IF

_Drive(bEnable   := TRUE,
       bRun      := _IsRunRequested,
       nSetRpm   := REAL_TO_INT(_Speed / 100.0 * INT_TO_REAL(_MaxSpeedRpm)),
       bAckError := _IsResetRequested,         // one-cycle pulse: a rising edge per Reset()
       stDrive   := _DriveIo);

_IsResetRequested := FALSE;

PROPERTY PUBLIC IsRunning : BOOL
GET: IsRunning := _IsConfigured AND_THEN _Drive.bRunning;

PROPERTY PUBLIC ActualSpeed : REAL             // percent
GET:
IF _IsConfigured THEN
    ActualSpeed := INT_TO_REAL(_Drive.nActRpm) / INT_TO_REAL(_MaxSpeedRpm) * 100.0;
ELSE
    ActualSpeed := 0.0;
END_IF

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsConfigured OR_ELSE _Drive.bError;

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsConfigured THEN
    FaultText := 'Drive I/O not wired';
ELSIF _Drive.bError THEN
    FaultText := CONCAT('Drive error ', UDINT_TO_STRING(_Drive.nErrorId));
ELSE
    FaultText := '';
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;
