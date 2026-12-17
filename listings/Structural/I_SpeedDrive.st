(*
    ABOUT THIS INTERFACE
    From the page "Adapter", section "Structured Text / 1. The target
    interface".
    https://mccluretc.github.io/DesignPatterns/patterns/adapter/

    Role in the pattern: Target. The interface the Client is written against.

    The pump needs four things from a drive, and the Interface Segregation
    page already defines each as a small interface. A speed drive is all four:

    Used here by: Cia402DriveAdapter, FeedPumpControl, LegacyDriveAdapter.
*)
INTERFACE I_SpeedDrive EXTENDS I_Runnable, I_SpeedControlled, I_Diagnosable, I_Resettable
// No members of its own. Contract:
//   Start()     request to run; may take several cycles before IsRunning is TRUE
//   Stop()      request to stop; the drive ramps down. Always honored.
//   SetSpeed()  in percent of the drive's maximum, 0..100
//   Reset()     clears a drive fault; never restarts the motor by itself
