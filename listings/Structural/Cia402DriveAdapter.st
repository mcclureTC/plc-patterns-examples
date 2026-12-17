(*
    ABOUT THIS BLOCK
    From the page "Adapter", section "Structured Text / 3. The CiA 402
    adapter".
    https://mccluretc.github.io/DesignPatterns/patterns/adapter/

    Role in the pattern: Adapter. Implements the Target by translating every
    call into its Adaptee's language.

    A CiA 402 drive is controlled through two process-data words. The drive
    moves through a fixed sequence of states, and it only accepts certain
    commands in each one. The values below are the ones the CiA 402 profile
    defines.

    The masks and commands are protocol values, so they're named constants
    rather than an enum. Every number the adapter uses has a name.

    Used here by: AdapterMain, Cia402DriveAdapterTest.
*)
FUNCTION_BLOCK Cia402DriveAdapter IMPLEMENTS I_SpeedDrive
VAR
    _ControlWord      : REFERENCE TO WORD;     // process data to the drive
    _StatusWord       : REFERENCE TO WORD;     // process data from the drive
    _TargetVelocity   : REFERENCE TO DINT;     // rpm, as configured in the drive
    _ActualVelocity   : REFERENCE TO DINT;     // rpm
    _MaxSpeedRpm      : REAL;
    _Name             : STRING(32);
    _Speed            : REAL;                  // percent
    _IsRunRequested   : BOOL;
    _IsResetRequested : BOOL;
    _IsConfigured     : BOOL;
END_VAR
VAR CONSTANT
    // Status word: drive state = status word AND StateMask (FaultMask for the fault state)
    StateMask          : WORD := 16#006F;
    ReadyToSwitchOn    : WORD := 16#0021;
    SwitchedOn         : WORD := 16#0023;
    OperationEnabled   : WORD := 16#0027;
    FaultMask          : WORD := 16#004F;
    FaultState         : WORD := 16#0008;
    // Control word commands
    CmdShutdown        : WORD := 16#0006;
    CmdSwitchOn        : WORD := 16#0007;
    CmdEnableOperation : WORD := 16#000F;
    CmdDisableVoltage  : WORD := 16#0000;
    CmdFaultReset      : WORD := 16#0080;      // takes effect on the rising edge of bit 7
END_VAR
(*
    Cia402DriveAdapter

    Makes a drive that follows the CiA 402 profile look like an I_SpeedDrive.
    Walks the drive's state machine one step per cycle, converts percent to
    rpm, and turns the status word into IsRunning and HasFault.

    Call CyclicLogic() once per cycle, after the code that uses the drive.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains   : BOOL;
    bInCopyCode    : BOOL;
    Name           : STRING(32);
    MaxSpeedRpm    : REAL;
    ControlWord    : REFERENCE TO WORD;
    StatusWord     : REFERENCE TO WORD;
    TargetVelocity : REFERENCE TO DINT;
    ActualVelocity : REFERENCE TO DINT;
END_VAR
_Name := Name;
_MaxSpeedRpm := MaxSpeedRpm;
_ControlWord REF= ControlWord;
_StatusWord REF= StatusWord;
_TargetVelocity REF= TargetVelocity;
_ActualVelocity REF= ActualVelocity;
_IsConfigured := MaxSpeedRpm > 0.0
             AND __ISVALIDREF(ControlWord) AND __ISVALIDREF(StatusWord)
             AND __ISVALIDREF(TargetVelocity) AND __ISVALIDREF(ActualVelocity);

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

IF HasFault THEN
    _IsRunRequested := FALSE;                  // a fault cancels the run request: no restart after Reset
    IF _IsResetRequested THEN
        _ControlWord := CmdFaultReset;         // rising edge on bit 7: the previous cycle wrote 16#0000
    ELSE
        _ControlWord := CmdDisableVoltage;
    END_IF

ELSIF _IsRunRequested THEN
    // Walk the state machine toward Operation enabled, one step per cycle
    CASE _StatusWord AND StateMask OF
        ReadyToSwitchOn:
            _ControlWord := CmdSwitchOn;
        SwitchedOn, OperationEnabled:
            _ControlWord := CmdEnableOperation;
    ELSE
        _ControlWord := CmdShutdown;           // from Switch on disabled: go to Ready to switch on
    END_CASE

ELSIF (_StatusWord AND StateMask) = OperationEnabled AND _ActualVelocity <> 0 THEN
    _ControlWord := CmdEnableOperation;        // stopping: stay enabled while the drive ramps to zero

ELSE
    _ControlWord := CmdShutdown;               // stopped: power stage off
END_IF

_TargetVelocity := SEL(_IsRunRequested, 0, REAL_TO_DINT(_Speed / 100.0 * _MaxSpeedRpm));
_IsResetRequested := FALSE;

PROPERTY PUBLIC IsRunning : BOOL
GET: IsRunning := _IsConfigured AND_THEN (_IsRunRequested AND (_StatusWord AND StateMask) = OperationEnabled);

PROPERTY PUBLIC ActualSpeed : REAL             // percent
GET:
IF _IsConfigured THEN
    ActualSpeed := DINT_TO_REAL(_ActualVelocity) / _MaxSpeedRpm * 100.0;
ELSE
    ActualSpeed := 0.0;
END_IF

PROPERTY PUBLIC HasFault : BOOL
GET: HasFault := NOT _IsConfigured OR_ELSE (_StatusWord AND FaultMask) = FaultState;

PROPERTY PUBLIC FaultText : STRING
GET:
IF NOT _IsConfigured THEN
    FaultText := 'Drive I/O not wired';
ELSIF HasFault THEN
    FaultText := 'Drive reports a fault';
ELSE
    FaultText := '';
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;
