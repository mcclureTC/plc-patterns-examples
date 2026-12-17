(*
    ABOUT THIS BLOCK
    From the page "Adapter", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/adapter/

    The adapters are where the vendor details live, so that's where the
    detailed tests go. A CiA 402 adapter can be tested completely with plain
    variables standing in for the process image: the test plays the drive,
    setting the status word and checking the control word the adapter writes.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK Cia402DriveAdapterTest EXTENDS TestBase
VAR
    _ControlWord    : WORD;
    _StatusWord     : WORD;
    _TargetVelocity : DINT;
    _ActualVelocity : DINT;
    _Drive          : Cia402DriveAdapter(Name := 'Test drive', MaxSpeedRpm := 1500.0,
                                         ControlWord := _ControlWord, StatusWord := _StatusWord,
                                         TargetVelocity := _TargetVelocity,
                                         ActualVelocity := _ActualVelocity);
END_VAR
(*
    Cia402DriveAdapterTest

    Plays the part of a CiA 402 drive: sets the status word, runs one cycle,
    checks what the adapter wrote to the control word.
*)

METHOD PUBLIC Run
// Enable sequence: one state per cycle
_StatusWord := 16#0040;                        // Switch on disabled
_Drive.SetSpeed(Speed := 50.0);
_Drive.Start();
_Drive.CyclicLogic();
Check(_ControlWord = 16#0006, 'Shutdown from Switch on disabled');

_StatusWord := 16#0021;                        // Ready to switch on
_Drive.CyclicLogic();
Check(_ControlWord = 16#0007, 'Switch on from Ready to switch on');

_StatusWord := 16#0023;                        // Switched on
_Drive.CyclicLogic();
Check(_ControlWord = 16#000F, 'Enable operation from Switched on');
Check(NOT _Drive.IsRunning, 'not running until Operation enabled');

_StatusWord := 16#0027;                        // Operation enabled
_Drive.CyclicLogic();
Check(_Drive.IsRunning, 'running in Operation enabled');
Check(_TargetVelocity = 750, '50 % of 1500 rpm');

// Fault: run request dropped, reset is an edge on bit 7
_StatusWord := 16#0008;                        // Fault
_Drive.CyclicLogic();
Check(_Drive.HasFault AND _ControlWord = 16#0000, 'disable voltage on fault');
_Drive.Reset();
_Drive.CyclicLogic();
Check(_ControlWord = 16#0080, 'fault reset');

_StatusWord := 16#0040;                        // fault cleared: Switch on disabled
_Drive.CyclicLogic();
Check(NOT _Drive.IsRunning AND _TargetVelocity = 0, 'no restart after reset');
